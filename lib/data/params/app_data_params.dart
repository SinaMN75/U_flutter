part of "../data.dart";

class UAppDataSaveParams {
  UAppDataSaveParams({required this.app, required this.key, required this.content, this.version = 0, this.encrypted = false, this.device});

  factory UAppDataSaveParams.fromMap(Map<String, dynamic> json) => UAppDataSaveParams(
    app: TagApp.values.fromNumericIdOrThrow(json["app"]),
    key: json["key"],
    content: json["content"],
    version: json["version"] ?? 0,
    encrypted: json["encrypted"] ?? false,
    device: json["device"],
  );

  final TagApp app;
  final String key;
  final String content;

  /// The version this device read last; 0 when it never read one.
  final int version;
  final bool encrypted;
  final String? device;

  Map<String, dynamic> toMap() => <String, dynamic>{"app": app.number, "key": key, "content": content, "version": version, "encrypted": encrypted, "device": device};
}

class UAppDataReadParams {
  UAppDataReadParams({required this.app, this.key, this.pageSize, this.pageNumber});

  factory UAppDataReadParams.fromMap(Map<String, dynamic> json) =>
      UAppDataReadParams(app: TagApp.values.fromNumericIdOrThrow(json["app"]), key: json["key"], pageSize: json["pageSize"], pageNumber: json["pageNumber"]);

  final TagApp app;

  /// Every key of the app when empty.
  final String? key;
  final int? pageSize;
  final int? pageNumber;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "app": app.number,
    "key": key,
    if (pageSize != null) "pageSize": pageSize,
    if (pageNumber != null) "pageNumber": pageNumber,
  };
}
