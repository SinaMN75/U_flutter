part of "../data.dart";

class UCategoryCreateParams {
  UCategoryCreateParams({required this.title, this.color, this.storeId, this.tags, this.adminUserIds, this.creatorId, this.detail1, this.detail2, this.id});

  factory UCategoryCreateParams.fromMap(Map<String, dynamic> json) => UCategoryCreateParams(
    title: json["title"],
    color: json["color"],
    storeId: json["storeId"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final String title;
  final String? color;

  /// The owner; without one the category is shared by the whole app.
  final String? storeId;
  final List<int>? tags;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "color": color,
    "storeId": storeId,
    "tags": tags ?? <int>[TagCategory.active.number],
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class UCategoryUpdateParams {
  UCategoryUpdateParams({
    required this.id,
    this.title,
    this.color,
    this.tags,
    this.addAdminUserIds,
    this.addTags,
    this.adminUserIds,
    this.detail1,
    this.detail2,
    this.removeAdminUserIds,
    this.removeTags,
  });

  factory UCategoryUpdateParams.fromMap(Map<String, dynamic> json) => UCategoryUpdateParams(
    id: json["id"],
    title: json["title"],
    color: json["color"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail1: json["detail1"],
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
  );

  final String id;
  final String? title;
  final String? color;
  final List<int>? tags;
  final List<String>? addAdminUserIds;
  final List<int>? addTags;
  final List<String>? adminUserIds;
  final String? detail1;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final List<int>? removeTags;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "color": color,
    "tags": tags,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (addTags != null) "addTags": addTags,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (removeTags != null) "removeTags": removeTags,
  };
}

class UCategoryReadParams {
  UCategoryReadParams({this.storeId, this.tags, this.pageSize, this.pageNumber, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.toCreatedAt});

  factory UCategoryReadParams.fromMap(Map<String, dynamic> json) => UCategoryReadParams(
    storeId: json["storeId"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String? storeId;
  final List<int>? tags;
  final int? pageSize;
  final int? pageNumber;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "storeId": storeId,
    "tags": tags,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UCategoryReorderParams {
  UCategoryReorderParams({required this.ids, this.storeId});

  factory UCategoryReorderParams.fromMap(Map<String, dynamic> json) => UCategoryReorderParams(
    storeId: json["storeId"],
    ids: List<String>.from(json["ids"]),
  );

  final String? storeId;

  /// Every category of the same owner, in the new order.
  final List<String> ids;

  Map<String, dynamic> toMap() => <String, dynamic>{"storeId": storeId, "ids": ids};
}
