part of "../data.dart";

class UPropertyResponse {
  const UPropertyResponse({
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.jsonData,
    required this.adminUserIds,
    required this.areaM2,
    required this.district,
    this.creatorId,
    this.creator,
  });

  final String id;
  final DateTime createdAt;
  final List<TagProperty> tags;
  final UPropertyJson jsonData;
  final List<String> adminUserIds;
  final num areaM2;
  final String district;
  final String? creatorId;
  final UUserResponse? creator;

  factory UPropertyResponse.fromMap(Map<String, dynamic> json) => UPropertyResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: List<TagProperty>.from(json["tags"].map((dynamic x) => TagProperty.values.fromNumericIdOrThrow(x))),
    jsonData: UPropertyJson.fromMap(json["jsonData"]),
    adminUserIds: List<String>.from(json["adminUserIds"]),
    areaM2: json["areaM2"],
    district: json["district"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "jsonData": jsonData.toMap(),
    "adminUserIds": adminUserIds,
    "areaM2": areaM2,
    "district": district,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator?.toMap(),
  };
}

class UPropertyJson {
  const UPropertyJson({
    required this.detail1,
    required this.detail2,
    required this.publicLocationLabel,
    required this.bedrooms,
  });

  final String detail1;
  final String detail2;
  final String publicLocationLabel;
  final int bedrooms;

  factory UPropertyJson.fromMap(Map<String, dynamic> json) => UPropertyJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
    publicLocationLabel: json["publicLocationLabel"],
    bedrooms: json["bedrooms"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "publicLocationLabel": publicLocationLabel,
    "bedrooms": bedrooms,
  };
}
