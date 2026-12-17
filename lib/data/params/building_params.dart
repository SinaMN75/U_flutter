part of "../data.dart";

class UBuildingChargeArgs {
  const UBuildingChargeArgs({
    this.month,
    this.unpaid = false,
  });

  final DateTime? month;
  final bool unpaid;

  factory UBuildingChargeArgs.fromMap(Map<String, dynamic> json) => UBuildingChargeArgs(
    month: json["month"] == null ? null : DateTime.parse(json["month"]),
    unpaid: json["unpaid"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (month != null) "month": month!.toIso8601String(),
    "unpaid": unpaid,
  };
}

class UBuildingChargeLine {
  const UBuildingChargeLine({
    this.title = "",
    this.amountMinor = 0,
  });

  final String title;
  final int amountMinor;

  factory UBuildingChargeLine.fromMap(Map<String, dynamic> json) => UBuildingChargeLine(
    title: json["title"] ?? "",
    amountMinor: json["amountMinor"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "amountMinor": amountMinor,
  };
}

class UBuildingCreateParams {
  const UBuildingCreateParams({
    required this.tags,
    required this.country,
    required this.currency,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.title = "",
    this.regionId,
    this.organizationId,
    this.address,
    this.rules,
    this.units,
  });

  final List<TagBuilding> tags;
  final CountryCode country;
  final CurrencyCode currency;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String title;
  final String? regionId;
  final String? organizationId;
  final String? address;
  final String? rules;
  final List<UBuildingUnitParams>? units;

  factory UBuildingCreateParams.fromMap(Map<String, dynamic> json) => UBuildingCreateParams(
    tags: TagBuilding.values.fromNumbers(List<int>.from(json["tags"])),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    title: json["title"] ?? "",
    regionId: json["regionId"],
    organizationId: json["organizationId"],
    address: json["address"],
    rules: json["rules"],
    units: json["units"] == null ? null : <UBuildingUnitParams>[for (final dynamic x in json["units"]) UBuildingUnitParams.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "country": country.number,
    "currency": currency.number,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    "title": title,
    if (regionId != null) "regionId": regionId,
    if (organizationId != null) "organizationId": organizationId,
    if (address != null) "address": address,
    if (rules != null) "rules": rules,
    if (units != null) "units": <dynamic>[for (final UBuildingUnitParams x in units!) x.toMap()],
  };
}

class UBuildingReadParams {
  const UBuildingReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.selectorArgs = const UBuildingSelectorArgs(),
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagBuilding>? tags;
  final List<String> ids;
  final UBuildingSelectorArgs selectorArgs;

  factory UBuildingReadParams.fromMap(Map<String, dynamic> json) => UBuildingReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagBuilding.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    selectorArgs: json["selectorArgs"] == null ? const UBuildingSelectorArgs() : UBuildingSelectorArgs.fromMap(json["selectorArgs"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt!.toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt!.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    "orderBy": orderBy.number,
    if (tags != null) "tags": tags!.numbers,
    "ids": ids,
    "selectorArgs": selectorArgs.toMap(),
  };
}

class UBuildingUpdateParams {
  const UBuildingUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.title,
    this.regionId,
    this.address,
    this.rules,
    this.units,
    this.charge,
    this.paidChargeIds,
    this.unpaidChargeIds,
    this.announcement,
    this.removeAnnouncementId,
    this.reply,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagBuilding>? addTags;
  final List<TagBuilding>? removeTags;
  final List<TagBuilding>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final String? title;
  final String? regionId;
  final String? address;
  final String? rules;
  final List<UBuildingUnitParams>? units;
  final UBuildingChargeParams? charge;
  final List<String>? paidChargeIds;
  final List<String>? unpaidChargeIds;
  final UAnnouncementParams? announcement;
  final String? removeAnnouncementId;
  final UAnnouncementReplyParams? reply;

  factory UBuildingUpdateParams.fromMap(Map<String, dynamic> json) => UBuildingUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagBuilding.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagBuilding.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagBuilding.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    title: json["title"],
    regionId: json["regionId"],
    address: json["address"],
    rules: json["rules"],
    units: json["units"] == null ? null : <UBuildingUnitParams>[for (final dynamic x in json["units"]) UBuildingUnitParams.fromMap(x)],
    charge: json["charge"] == null ? null : UBuildingChargeParams.fromMap(json["charge"]),
    paidChargeIds: json["paidChargeIds"] == null ? null : List<String>.from(json["paidChargeIds"]),
    unpaidChargeIds: json["unpaidChargeIds"] == null ? null : List<String>.from(json["unpaidChargeIds"]),
    announcement: json["announcement"] == null ? null : UAnnouncementParams.fromMap(json["announcement"]),
    removeAnnouncementId: json["removeAnnouncementId"],
    reply: json["reply"] == null ? null : UAnnouncementReplyParams.fromMap(json["reply"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (addTags != null) "addTags": addTags!.numbers,
    if (removeTags != null) "removeTags": removeTags!.numbers,
    if (tags != null) "tags": tags!.numbers,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (title != null) "title": title,
    if (regionId != null) "regionId": regionId,
    if (address != null) "address": address,
    if (rules != null) "rules": rules,
    if (units != null) "units": <dynamic>[for (final UBuildingUnitParams x in units!) x.toMap()],
    if (charge != null) "charge": charge!.toMap(),
    if (paidChargeIds != null) "paidChargeIds": paidChargeIds,
    if (unpaidChargeIds != null) "unpaidChargeIds": unpaidChargeIds,
    if (announcement != null) "announcement": announcement!.toMap(),
    if (removeAnnouncementId != null) "removeAnnouncementId": removeAnnouncementId,
    if (reply != null) "reply": reply!.toMap(),
  };
}

class UBuildingUnitParams {
  const UBuildingUnitParams({
    this.code = "",
    this.floor,
    this.kind = TagBuildingUnit.apartment,
    this.ownerId,
    this.tenantId,
    this.sharePercent,
  });

  final String code;
  final int? floor;
  final TagBuildingUnit kind;
  final String? ownerId;
  final String? tenantId;
  final double? sharePercent;

  factory UBuildingUnitParams.fromMap(Map<String, dynamic> json) => UBuildingUnitParams(
    code: json["code"] ?? "",
    floor: json["floor"],
    kind: json["kind"] == null ? TagBuildingUnit.apartment : TagBuildingUnit.values.fromNumericIdOrThrow(json["kind"]),
    ownerId: json["ownerId"],
    tenantId: json["tenantId"],
    sharePercent: json["sharePercent"] == null ? null : (json["sharePercent"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "code": code,
    if (floor != null) "floor": floor,
    "kind": kind.number,
    if (ownerId != null) "ownerId": ownerId,
    if (tenantId != null) "tenantId": tenantId,
    if (sharePercent != null) "sharePercent": sharePercent,
  };
}

class UBuildingChargeParams {
  const UBuildingChargeParams({
    required this.month,
    required this.dueAt,
    this.lines = const <UBuildingChargeLine>[],
  });

  final DateTime month;
  final DateTime dueAt;
  final List<UBuildingChargeLine> lines;

  factory UBuildingChargeParams.fromMap(Map<String, dynamic> json) => UBuildingChargeParams(
    month: DateTime.parse(json["month"]),
    dueAt: DateTime.parse(json["dueAt"]),
    lines: json["lines"] == null ? const <UBuildingChargeLine>[] : <UBuildingChargeLine>[for (final dynamic x in json["lines"]) UBuildingChargeLine.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "month": month.toIso8601String(),
    "dueAt": dueAt.toIso8601String(),
    "lines": <dynamic>[for (final UBuildingChargeLine x in lines) x.toMap()],
  };
}
