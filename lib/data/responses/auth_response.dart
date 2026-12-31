part of "../data.dart";

class ULoginResponse {
  ULoginResponse({
    required this.token,
    required this.refreshToken,
    required this.user,
    this.refreshTokenExpiresAt,
    this.sessionId,
  });

  factory ULoginResponse.fromJson(String str) => ULoginResponse.fromMap(json.decode(str));

  factory ULoginResponse.fromMap(Map<String, dynamic> json) => ULoginResponse(
    token: json["token"],
    refreshToken: json["refreshToken"],
    refreshTokenExpiresAt: json["refreshTokenExpiresAt"] == null ? null : DateTime.tryParse(json["refreshTokenExpiresAt"])?.toUtc(),
    user: UUserResponse.fromMap(json["user"]),
    sessionId: json["sessionId"],
  );
  final String token;
  final String refreshToken;
  final DateTime? refreshTokenExpiresAt;
  final UUserResponse user;
  final String? sessionId;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "token": token,
    "refreshToken": refreshToken,
    "refreshTokenExpiresAt": refreshTokenExpiresAt?.toIso8601String(),
    "user": user.toMap(),
    if (sessionId != null) "sessionId": sessionId,
  };
}

/// A refused sign-in. When the account is already open on as many devices as it may be, [devices] are those, and signing in again with the id of one of them signs that one out.
class ULoginRefusal extends UEmptyResponse {
  ULoginRefusal({required super.status, required super.message, this.devices = const <UUserSessionResponse>[]});

  factory ULoginRefusal.fromJson(String str) {
    final UEmptyResponse base = UEmptyResponse.fromJson(str);
    if (base.status != TagUsc.deviceLimitReached.number) return ULoginRefusal(status: base.status, message: base.message);
    final List<dynamic> devices = json.decode(str)["result"]?["devices"] ?? <dynamic>[];
    return ULoginRefusal(status: base.status, message: base.message, devices: <UUserSessionResponse>[for (final dynamic x in devices) UUserSessionResponse.fromMap(x)]);
  }

  final List<UUserSessionResponse> devices;
}
