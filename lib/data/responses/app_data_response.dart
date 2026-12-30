part of "../data.dart";

class UAppDataResponse {
  UAppDataResponse({
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.app,
    required this.key,
    required this.version,
    required this.updatedAt,
    required this.jsonData,
    this.creatorId,
  });

  factory UAppDataResponse.fromMap(Map<String, dynamic> json) => UAppDataResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: List<int>.from(json["tags"]),
    app: TagApp.values.fromNumericIdOrThrow(json["app"]),
    key: json["key"],
    version: json["version"],
    updatedAt: DateTime.parse(json["updatedAt"]),
    jsonData: UAppDataJson.fromMap(json["jsonData"]),
    creatorId: json["creatorId"],
  );

  final String id;
  final DateTime createdAt;
  final List<int> tags;
  final TagApp app;
  final String key;
  final int version;
  final DateTime updatedAt;
  final UAppDataJson jsonData;
  final String? creatorId;

  bool get isEncrypted => tags.contains(TagAppData.encrypted.number);

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags,
    "app": app.number,
    "key": key,
    "version": version,
    "updatedAt": updatedAt.toIso8601String(),
    "jsonData": jsonData.toMap(),
    "creatorId": creatorId,
  };
}

class UAppDataJson {
  UAppDataJson({required this.content, this.device, this.detail1 = "", this.detail2 = ""});

  factory UAppDataJson.fromMap(Map<String, dynamic> json) =>
      UAppDataJson(content: json["content"], device: json["device"], detail1: json["detail1"] ?? "", detail2: json["detail2"] ?? "");

  final String content;

  /// The device that saved it last.
  final String? device;
  final String detail1;
  final String detail2;

  Map<String, dynamic> toMap() => <String, dynamic>{"content": content, "device": device, "detail1": detail1, "detail2": detail2};
}
