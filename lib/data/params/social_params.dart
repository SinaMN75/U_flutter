part of "../data.dart";

class UReportCreateParams {
  UReportCreateParams({
    required this.targetId,
    required this.tags,
    this.reason,
    this.adminUserIds,
    this.creatorId,
    this.detail1,
    this.detail2,
    this.id,
  });

  factory UReportCreateParams.fromJson(String str) => UReportCreateParams.fromMap(json.decode(str));

  factory UReportCreateParams.fromMap(Map<String, dynamic> json) => UReportCreateParams(
    targetId: json["targetId"],
    tags: List<int>.from(json["tags"].map((dynamic x) => x)),
    reason: json["reason"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final String targetId;
  final List<int> tags;
  final String? reason;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "targetId": targetId,
    "tags": tags,
    "reason": reason,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class UReportUpdateParams {
  UReportUpdateParams({
    required this.id,
    this.note,
    this.tags,
    this.addTags,
    this.removeTags,
    this.detail1,
    this.detail2,
    this.addAdminUserIds,
    this.adminUserIds,
    this.removeAdminUserIds,
  });

  factory UReportUpdateParams.fromJson(String str) => UReportUpdateParams.fromMap(json.decode(str));

  factory UReportUpdateParams.fromMap(Map<String, dynamic> json) => UReportUpdateParams(
    id: json["id"],
    note: json["note"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"].map((dynamic x) => x)),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"].map((dynamic x) => x)),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"].map((dynamic x) => x)),
    detail1: json["detail1"],
    detail2: json["detail2"],
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
  );

  final String id;
  final String? note;
  final List<int>? tags;
  final List<int>? addTags;
  final List<int>? removeTags;
  final String? detail1;
  final String? detail2;
  final List<String>? addAdminUserIds;
  final List<String>? adminUserIds;
  final List<String>? removeAdminUserIds;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "note": note,
    "tags": tags,
    "addTags": addTags,
    "removeTags": removeTags,
    "detail1": detail1,
    "detail2": detail2,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
  };
}

class UReportReadParams {
  UReportReadParams({
    this.targetId,
    this.tags,
    this.anyTags,
    this.automotive,
    this.ids,
    this.orderBy,
    this.pageSize,
    this.pageNumber,
    this.selectorArgs,
    this.creatorId,
    this.fromCreatedAt,
    this.toCreatedAt,
  });

  factory UReportReadParams.fromJson(String str) => UReportReadParams.fromMap(json.decode(str));

  factory UReportReadParams.fromMap(Map<String, dynamic> json) => UReportReadParams(
    targetId: json["targetId"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"].map((dynamic x) => x)),
    anyTags: json["anyTags"] == null ? null : List<int>.from(json["anyTags"]),
    automotive: json["automotive"],
    ids: json["ids"] == null ? null : List<String>.from(json["ids"].map((dynamic x) => x)),
    orderBy: json["orderBy"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    selectorArgs: json["selectorArgs"] == null ? null : UReportSelectorArgs.fromMap(json["selectorArgs"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String? targetId;
  final List<int>? tags;

  /// Any one of them, like the reports of stores and products.
  final List<int>? anyTags;

  /// True: only the reports of vehicle listings; false: only the others.
  final bool? automotive;
  final List<String>? ids;
  final int? orderBy;
  final int? pageSize;
  final int? pageNumber;
  final UReportSelectorArgs? selectorArgs;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "targetId": targetId,
    "tags": tags,
    if (anyTags != null) "anyTags": anyTags,
    if (automotive != null) "automotive": automotive,
    "ids": ids,
    "orderBy": orderBy,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "selectorArgs": selectorArgs?.toMap(),
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  };
}
