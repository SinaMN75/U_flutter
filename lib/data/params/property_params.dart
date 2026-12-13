part of "../data.dart";

class UPropertyCreateParams {
  const UPropertyCreateParams({
    required this.areaM2,
    required this.district,
    required this.publicLocationLabel,
    required this.tags,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.bedrooms = 0,
  });

  final num areaM2;
  final String district;
  final String publicLocationLabel;
  final List<TagProperty> tags;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final int bedrooms;

  factory UPropertyCreateParams.fromMap(Map<String, dynamic> json) => UPropertyCreateParams(
    areaM2: json["areaM2"],
    district: json["district"],
    publicLocationLabel: json["publicLocationLabel"],
    tags: List<TagProperty>.from(json["tags"].map((dynamic x) => TagProperty.values.fromNumericIdOrThrow(x))),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    bedrooms: json["bedrooms"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "areaM2": areaM2,
    "district": district,
    "publicLocationLabel": publicLocationLabel,
    "tags": tags.numbers,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    "bedrooms": bedrooms,
  };
}

class UPropertyReadParams {
  const UPropertyReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.ids = const <String>[],
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.district,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final List<TagProperty>? tags;
  final List<String> ids;
  final String? creatorId;
  final TagOrderBy orderBy;
  final String? district;

  factory UPropertyReadParams.fromMap(Map<String, dynamic> json) => UPropertyReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null
        ? null
        : List<TagProperty>.from(json["tags"].map((dynamic x) => TagProperty.values.fromNumericIdOrThrow(x))),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    district: json["district"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toIso8601String(),
    if (tags != null) "tags": tags?.numbers,
    "ids": ids,
    if (creatorId != null) "creatorId": creatorId,
    "orderBy": orderBy.number,
    if (district != null) "district": district,
  };
}

class UPropertyUpdateParams {
  const UPropertyUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.tags,
    this.addTags,
    this.removeTags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.areaM2,
    this.district,
    this.publicLocationLabel,
    this.bedrooms,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagProperty>? tags;
  final List<TagProperty>? addTags;
  final List<TagProperty>? removeTags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final num? areaM2;
  final String? district;
  final String? publicLocationLabel;
  final int? bedrooms;

  factory UPropertyUpdateParams.fromMap(Map<String, dynamic> json) => UPropertyUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    tags: json["tags"] == null
        ? null
        : List<TagProperty>.from(json["tags"].map((dynamic x) => TagProperty.values.fromNumericIdOrThrow(x))),
    addTags: json["addTags"] == null
        ? null
        : List<TagProperty>.from(json["addTags"].map((dynamic x) => TagProperty.values.fromNumericIdOrThrow(x))),
    removeTags: json["removeTags"] == null
        ? null
        : List<TagProperty>.from(json["removeTags"].map((dynamic x) => TagProperty.values.fromNumericIdOrThrow(x))),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    areaM2: json["areaM2"],
    district: json["district"],
    publicLocationLabel: json["publicLocationLabel"],
    bedrooms: json["bedrooms"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (tags != null) "tags": tags?.numbers,
    if (addTags != null) "addTags": addTags?.numbers,
    if (removeTags != null) "removeTags": removeTags?.numbers,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (areaM2 != null) "areaM2": areaM2,
    if (district != null) "district": district,
    if (publicLocationLabel != null) "publicLocationLabel": publicLocationLabel,
    if (bedrooms != null) "bedrooms": bedrooms,
  };
}
