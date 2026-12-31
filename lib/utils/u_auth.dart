import "dart:developer" as developer;

import "package:u/utilities.dart";

/// Login session on top of ULocalStorage: JWT expiry, one-at-a-time token refresh, sign-out. UHttpClient uses it automatically. `if (UAuth.isSignedIn) …`
abstract class UAuth {
  static const Duration _refreshLeeway = Duration(seconds: 30);

  /// Where the id of this device's session is kept.
  static const String sessionKey = "uSessionId";

  /// The id of this device's session among the signed-in devices of the user, when the server gave one.
  static String? get sessionId => ULocalStorage.getString(sessionKey);

  static int _epoch = 0;
  static bool _authFailureHandled = false;
  static Future<bool>? _refreshInFlight;

  static const List<String> _tokenIssuingEndpoints = <String>[
    "/auth/Login",
    "/auth/RefreshToken",
    "/auth/GetVerificationCodeForLogin",
    "/auth/VerifyCodeForLogin",
    "/auth/LoginOrRegister",
    "/auth/ForgotPassword",
    "/auth/ResetPassword",
  ];

  /// Counter bumped on every login/logout; lets requests started before a logout ignore their result.
  static int get epoch => _epoch;

  /// True after the server rejected the refresh token (user was signed out).
  static bool get isSessionEnded => _authFailureHandled;

  /// True for login/register/refresh endpoints (they never need a token).
  static bool isTokenIssuingEndpoint(String endpoint) => _tokenIssuingEndpoints.any((String e) => endpoint.contains(e));

  /// Call after saving new tokens; resets the session-ended flag.
  static void onTokensIssued() {
    _epoch++;
    _refreshInFlight = null;
    _authFailureHandled = false;
  }

  /// Expiry read from the JWT "exp" claim; null when the token is not a JWT.
  static DateTime? accessTokenExpiresAt() {
    final String? token = ULocalStorage.getToken();
    if (token == null || token.isEmpty) return null;
    final List<String> parts = token.split(".");
    if (parts.length != 3) return null;
    try {
      String payload = parts[1].replaceAll("-", "+").replaceAll("_", "/");
      payload = payload.padRight(payload.length + ((4 - payload.length % 4) % 4), "=");
      final Map<String, dynamic> claims = jsonDecode(utf8.decode(base64.decode(payload)));
      final dynamic exp = claims["exp"];
      if (exp is! int) return null;
      return DateTime.fromMillisecondsSinceEpoch(exp * 1000, isUtc: true);
    } catch (e) {
      return null;
    }
  }

  /// True when the access token expires within 30 seconds.
  static bool isAccessTokenExpired() {
    final DateTime? expiresAt = accessTokenExpiresAt();
    if (expiresAt == null) return false;
    return DateTime.now().toUtc().add(_refreshLeeway).isAfter(expiresAt);
  }

  /// True when a refresh token is saved.
  static bool get hasRefreshToken {
    final String? refreshToken = ULocalStorage.getRefreshToken();
    return refreshToken != null && refreshToken.isNotEmpty;
  }

  /// True when the saved refresh token has expired.
  static bool get isRefreshTokenExpired {
    final DateTime? expiresAt = ULocalStorage.getRefreshTokenExpiresAt();
    if (expiresAt == null) return false;
    return DateTime.now().toUtc().isAfter(expiresAt);
  }

  /// True when a valid refresh token can renew the session.
  static bool get canRefresh => hasRefreshToken && !isRefreshTokenExpired;

  /// True when a token exists and is valid or can be refreshed. `home: UAuth.isSignedIn ? HomePage() : LoginPage()`
  static bool get isSignedIn => ULocalStorage.hasToken() && (!isAccessTokenExpired() || canRefresh);

  static void _log(String message) {
    if (kDebugMode) developer.log("[UAuth] $message");
  }

  /// One-line dump of the session state for logs.
  static String diagnostics() =>
      "hasToken=${ULocalStorage.hasToken()} accessExpiresAt=${accessTokenExpiresAt()} accessExpired=${isAccessTokenExpired()} "
      "hasRefreshToken=$hasRefreshToken refreshExpiresAt=${ULocalStorage.getRefreshTokenExpiresAt()} refreshExpired=$isRefreshTokenExpired "
      "canRefresh=$canRefresh epoch=$_epoch sessionEnded=$_authFailureHandled now=${DateTime.now().toUtc()}";

  /// Refreshes the access token first when it is (nearly) expired; UHttpClient calls it before each request.
  static Future<void> ensureFreshToken() async {
    if (!ULocalStorage.hasToken()) {
      _log("ensureFreshToken: skipped, no access token stored. ${diagnostics()}");
      return;
    }
    if (!isAccessTokenExpired()) return;
    if (!canRefresh) {
      _log("ensureFreshToken: access token expired but cannot refresh. ${diagnostics()}");
      return;
    }
    _log("ensureFreshToken: access token expired, refreshing. ${diagnostics()}");
    await refresh();
  }

  /// Refreshes the tokens now; parallel calls share one request. Returns true on success.
  static Future<bool> refresh() {
    final Future<bool>? inFlight = _refreshInFlight;
    if (inFlight != null) return inFlight;
    final Future<bool> request = _refresh();
    _refreshInFlight = request;
    return request.whenComplete(() {
      if (identical(_refreshInFlight, request)) _refreshInFlight = null;
    });
  }

  static Future<bool> _refresh() async {
    final String? refreshToken = ULocalStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return false;
    if (isRefreshTokenExpired) return false;
    final int sessionEpoch = _epoch;
    final (UResponse<ULoginResponse>? response, UEmptyResponse? error, String? exception) = await UAuthService().refreshToken(
      p: URefreshTokenParams(refreshToken: refreshToken),
    );
    if (response?.result != null) {
      _log("refresh: OK, new token stored. ${diagnostics()}");
      return true;
    }
    if (_epoch != sessionEpoch) return false;
    _log("refresh: FAILED status=${error?.status} message=${error?.message} exception=$exception");
    final bool isRejected =
        error != null &&
        (error.status == TagUsc.unAuthorized.number ||
            error.status == TagUsc.expiredRefreshToken.number ||
            error.status == TagUsc.userNotFound.number ||
            error.status == TagUsc.notFound.number ||
            error.status == TagUsc.forbidden.number);
    if (isRejected) await handleAuthFailure();
    return false;
  }

  /// Local storage keys that stay when the user signs out, for choices of the device and not of the account, like the country. `UAuth.keepOnSignOut = <String>{"country"}`
  static Set<String> keepOnSignOut = const <String>{};

  /// Signs out: clears storage and files but keeps the language and theme. `await UAuth.signOut(); UNavigator.offAll(LoginPage())`
  /// An app that gives its [TagApp] also ends the session on the server, so this device no longer counts among those of the account; without the internet that waits for the list of devices.
  static Future<void> signOut() async {
    await _endSession();
    _epoch++;
    _refreshInFlight = null;
    final String? locale = ULocalStorage.getLocale();
    final bool isDarkMode = ULocalStorage.isDarkMode();
    final Map<String, Object> kept = <String, Object>{for (final String key in keepOnSignOut) key: ?UStorage.instance.get<Object>(key)};
    await ULocalStorage.clear();
    await UFileStorage.clear();
    if (locale != null) ULocalStorage.setLocale(locale);
    ULocalStorage.setDarkMode(isDarkMode);
    kept.forEach(ULocalStorage.set);
    _authFailureHandled = false;
  }

  static Future<void> _endSession() async {
    final String? id = sessionId;
    final String? userId = ULocalStorage.getUserId();
    if (U.app == null || id == null || userId == null || !isSignedIn) return;
    try {
      await UServices.user.update(p: UUserUpdateParams(id: userId, endSessionIds: <String>[id])).timeout(const Duration(seconds: 4));
    } on Object catch (e) {
      _log("signOut: the session stays on the server. $e");
    }
  }

  /// Deletes only the tokens and user id.
  static Future<void> clear() async {
    _epoch++;
    _refreshInFlight = null;
    await ULocalStorage.remove(UConstants.token);
    await ULocalStorage.remove(UConstants.refreshToken);
    await ULocalStorage.remove(UConstants.refreshTokenExpiresAt);
    await ULocalStorage.remove(UConstants.userId);
  }

  /// Signs out once and calls UHttpClient.onAuthFailed (e.g. to show the login page).
  static Future<void> handleAuthFailure() async {
    if (_authFailureHandled) return;
    _log("handleAuthFailure: signing the user out. ${diagnostics()}");
    _authFailureHandled = true;
    await clear();
    ULoading.dismiss();
    await UHttpClient.onAuthFailed?.call();
  }
}
