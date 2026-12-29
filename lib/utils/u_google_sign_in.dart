import "package:google_sign_in/google_sign_in.dart";
import "package:u/src/web/u_web_native.dart" if (dart.library.js_interop) "package:u/src/web/u_web_browser.dart";
import "package:u/utilities.dart";

/// Google sign-in on every platform. The app only gets a token; `UServices.auth.login` turns it into a session.
/// Android, iOS and the web use the google_sign_in package; macOS, Windows and Linux, which it does not serve well or at all, sign in with the system browser.
/// Call [configure] in main() with the client ids of the Google Cloud console, and show [UGoogleSignInButton].
abstract final class UGoogleSignIn {
  static String _webClientId = "";
  static String _iosClientId = "";
  static String _desktopClientId = "";
  static String _desktopClientSecret = "";
  static Future<void>? _starting;

  /// The server that waits for the answer of the browser.
  static HttpServer? _waiting;

  /// [webClientId] is for Android and the web. [iosClientId] also needs its reversed form as a URL scheme in ios/Runner/Info.plist:
  /// `dart run u:app deep-link com.googleusercontent.apps.… --platforms ios`. [desktopClientId] is of the type "Desktop app"; Google does not count its [desktopClientSecret] as a secret.
  /// The server must know the same ids (`AuthSettings.GoogleClientIds`).
  static void configure({required String webClientId, required String iosClientId, required String desktopClientId, required String desktopClientSecret}) {
    _webClientId = webClientId;
    _iosClientId = iosClientId;
    _desktopClientId = desktopClientId;
    _desktopClientSecret = desktopClientSecret;
  }

  static bool get _isIos => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  /// True where the user chooses the account in the system browser.
  static bool get usesBrowser => !kIsWeb && (defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux);

  /// False until the client id of this platform is set; the button hides itself then.
  static bool get isAvailable {
    if (_isIos) return _iosClientId.isNotEmpty;
    if (usesBrowser) return _desktopClientId.isNotEmpty;
    return _webClientId.isNotEmpty;
  }

  /// Prepares the package once; after a failure the next call tries again.
  static Future<void> start() async {
    _starting ??= GoogleSignIn.instance.initialize(
      clientId: kIsWeb ? _webClientId : (_isIos ? _iosClientId : null),
      serverClientId: kIsWeb ? null : _webClientId.nullIfEmpty(),
    );
    try {
      await _starting;
    } catch (_) {
      _starting = null;
      rethrow;
    }
  }

  /// Lets the user choose a Google account and returns its ID token, or null when they give up. Not for the web, where Google draws its own button.
  static Future<String?> token() async {
    if (usesBrowser) return _browserToken();
    await start();
    try {
      final GoogleSignInAccount account = await GoogleSignIn.instance.authenticate();
      return account.authentication.idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
  }

  /// Google's way for desktop apps: the browser signs in and comes back to a small server of the app, which only this computer reaches.
  static Future<String?> _browserToken() async {
    // A second tap starts over, for someone who closed the browser.
    await _waiting?.close(force: true);
    final HttpServer server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _waiting = server;
    try {
      final String back = "http://127.0.0.1:${server.port}";
      final String state = UEncryption.randomHex();
      final String verifier = UEncryption.randomHex(bytes: 32);
      final String challenge = base64UrlEncode(UEncryption.sha256Bytes(utf8.encode(verifier))).replaceAll("=", "");
      final Uri page = Uri.https("accounts.google.com", "/o/oauth2/v2/auth", <String, String>{
        "client_id": _desktopClientId,
        "redirect_uri": back,
        "response_type": "code",
        "scope": "openid email profile",
        "state": state,
        "code_challenge": challenge,
        "code_challenge_method": "S256",
        "prompt": "select_account",
      });
      if (!await ULaunch.external(page.toString())) throw StateError("The browser did not open.");

      final String? code = await _codeFrom(server, state).timeout(const Duration(minutes: 5), onTimeout: () => null);
      if (code == null) return null;
      final Response answer = await post(
        Uri.https("oauth2.googleapis.com", "/token"),
        body: <String, String>{
          "client_id": _desktopClientId,
          "client_secret": _desktopClientSecret,
          "code": code,
          "code_verifier": verifier,
          "grant_type": "authorization_code",
          "redirect_uri": back,
        },
      );
      if (answer.statusCode != 200) throw StateError("Google answered ${answer.statusCode}.");
      return jsonDecode(answer.body)["id_token"];
    } finally {
      await server.close(force: true);
    }
  }

  /// Waits until the browser brings the code of this sign-in; null when the user refused or started over.
  static Future<String?> _codeFrom(HttpServer server, String state) async {
    await for (final HttpRequest request in server) {
      final Map<String, String> query = request.uri.queryParameters;
      final HttpResponse response = request.response;
      if (query["state"] != state) {
        response.statusCode = HttpStatus.notFound;
        await response.close();
        continue;
      }

      response.headers.contentType = ContentType.html;
      response.write('<!doctype html><meta charset="utf-8"><p dir="auto" style="font:18px sans-serif;text-align:center;margin-top:20vh">${U.s.youCanCloseThisPageAndGoBackToTheApp}</p>');
      await response.close();
      return query["code"];
    }
    return null;
  }

  /// The tokens of the accounts chosen with the button Google draws on the web.
  static Stream<String?> get webTokens => GoogleSignIn.instance.authenticationEvents.map((GoogleSignInAuthenticationEvent e) {
    if (e is GoogleSignInAuthenticationEventSignIn) return e.user.authentication.idToken;
    return null;
  });
}

/// "Continue with Google", in Google's colors. Takes no space where [UGoogleSignIn.isAvailable] is false.
class UGoogleSignInButton extends StatefulWidget {
  const UGoogleSignInButton({required this.onToken, required this.onError, super.key, this.height = 52, this.radius = 14});

  /// Gets the ID token of the chosen account.
  final ValueChanged<String> onToken;

  /// Gets a message for the user when Google did not answer.
  final ValueChanged<String> onError;
  final double height;
  final double radius;

  @override
  State<UGoogleSignInButton> createState() => _UGoogleSignInButtonState();
}

class _UGoogleSignInButtonState extends UState<UGoogleSignInButton> {
  StreamSubscription<String?>? _webTokens;
  bool _webReady = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb && UGoogleSignIn.isAvailable) unawaited(_startWeb());
  }

  @override
  void dispose() {
    unawaited(_webTokens?.cancel());
    super.dispose();
  }

  Future<void> _startWeb() async {
    try {
      _webTokens = UGoogleSignIn.webTokens.listen(_use, onError: (Object _) => _failed());
      await UGoogleSignIn.start();
      if (mounted) setState(() => _webReady = true);
    } catch (_) {
      _failed();
    }
  }

  Future<void> _choose() async {
    if (_busy && !UGoogleSignIn.usesBrowser) return;
    _busy = true;
    try {
      _use(await UGoogleSignIn.token());
    } catch (_) {
      _failed();
    }
    _busy = false;
  }

  void _use(String? token) {
    if (mounted && token != null) widget.onToken(token);
  }

  void _failed() {
    if (mounted) widget.onError(U.s.signingInWithGoogleDidNotWorkPleaseTryAgain);
  }

  @override
  Widget build(BuildContext context) {
    if (!UGoogleSignIn.isAvailable) return const SizedBox.shrink();
    if (kIsWeb) return SizedBox(height: 44, child: Center(child: _webReady ? UWebBridge.googleButton(UApp.locale()) : null));
    final BorderRadius corners = BorderRadius.circular(widget.radius);
    return Semantics(
      container: true,
      button: true,
      child: Material(
        color: const Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: corners,
          side: const BorderSide(color: Color(0xFFDADCE0)),
        ),
        child: InkWell(
          borderRadius: corners,
          onTap: _choose,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: widget.height),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: <Widget>[
                SvgPicture.string(_logo, width: 20, height: 20, excludeFromSemantics: true),
                Flexible(child: UTextTitleSmall(U.s.continueWithGoogle, color: const Color(0xFF1F1F1F), maxLines: 2)),
              ],
            ).pSymmetric(horizontal: 14, vertical: 8),
          ),
        ),
      ),
    );
  }

  static const String _logo =
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>'
      '<path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>'
      '<path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>'
      '<path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/></svg>';
}
