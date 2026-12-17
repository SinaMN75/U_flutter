part of "../data.dart";

class UBuildingJson {
  const UBuildingJson({
    this.detail1 = "",
    this.detail2 = "",
    this.address,
    this.rules,
    this.announcements = const <UAnnouncement>[],
  });

  final String detail1;
  final String detail2;
  final String? address;
  final String? rules;
  final List<UAnnouncement> announcements;

  factory UBuildingJson.fromMap(Map<String, dynamic> json) => UBuildingJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    address: json["address"],
    rules: json["rules"],
    announcements: json["announcements"] == null ? const <UAnnouncement>[] : <UAnnouncement>[for (final dynamic x in json["announcements"]) UAnnouncement.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (address != null) "address": address,
    if (rules != null) "rules": rules,
    "announcements": <dynamic>[for (final UAnnouncement x in announcements) x.toMap()],
  };
}

class UBuildingChargeJson {
  const UBuildingChargeJson({
    this.detail1 = "",
    this.detail2 = "",
    this.lines = const <UBuildingChargeLine>[],
    this.paidBy,
  });

  final String detail1;
  final String detail2;
  final List<UBuildingChargeLine> lines;
  final String? paidBy;

  factory UBuildingChargeJson.fromMap(Map<String, dynamic> json) => UBuildingChargeJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    lines: json["lines"] == null ? const <UBuildingChargeLine>[] : <UBuildingChargeLine>[for (final dynamic x in json["lines"]) UBuildingChargeLine.fromMap(x)],
    paidBy: json["paidBy"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "lines": <dynamic>[for (final UBuildingChargeLine x in lines) x.toMap()],
    if (paidBy != null) "paidBy": paidBy,
  };
}

class UBuildingResponse {
  const UBuildingResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.title,
    required this.country,
    required this.currency,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.regionId,
    this.organizationId,
    this.units,
    this.charges,
  });

  final UBuildingJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagBuilding> tags;
  final String title;
  final CountryCode country;
  final CurrencyCode currency;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? regionId;
  final String? organizationId;
  final List<UBuildingUnitResponse>? units;
  final List<UBuildingChargeResponse>? charges;

  factory UBuildingResponse.fromMap(Map<String, dynamic> json) => UBuildingResponse(
    jsonData: UBuildingJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagBuilding.values.fromNumbers(List<int>.from(json["tags"])),
    title: json["title"],
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    regionId: json["regionId"],
    organizationId: json["organizationId"],
    units: json["units"] == null ? null : <UBuildingUnitResponse>[for (final dynamic x in json["units"]) UBuildingUnitResponse.fromMap(x)],
    charges: json["charges"] == null ? null : <UBuildingChargeResponse>[for (final dynamic x in json["charges"]) UBuildingChargeResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "title": title,
    "country": country.number,
    "currency": currency.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (regionId != null) "regionId": regionId,
    if (organizationId != null) "organizationId": organizationId,
    if (units != null) "units": <dynamic>[for (final UBuildingUnitResponse x in units!) x.toMap()],
    if (charges != null) "charges": <dynamic>[for (final UBuildingChargeResponse x in charges!) x.toMap()],
  };
}

class UBuildingUnitResponse {
  const UBuildingUnitResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.code,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.floor,
    this.sharePercent,
    this.ownerId,
    this.tenantId,
    this.owner,
    this.tenant,
  });

  final UBaseJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagBuildingUnit> tags;
  final String code;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? floor;
  final double? sharePercent;
  final String? ownerId;
  final String? tenantId;
  final UUserResponse? owner;
  final UUserResponse? tenant;

  factory UBuildingUnitResponse.fromMap(Map<String, dynamic> json) => UBuildingUnitResponse(
    jsonData: UBaseJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagBuildingUnit.values.fromNumbers(List<int>.from(json["tags"])),
    code: json["code"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    floor: json["floor"],
    sharePercent: json["sharePercent"] == null ? null : (json["sharePercent"] as num).toDouble(),
    ownerId: json["ownerId"],
    tenantId: json["tenantId"],
    owner: json["owner"] == null ? null : UUserResponse.fromMap(json["owner"]),
    tenant: json["tenant"] == null ? null : UUserResponse.fromMap(json["tenant"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "code": code,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (floor != null) "floor": floor,
    if (sharePercent != null) "sharePercent": sharePercent,
    if (ownerId != null) "ownerId": ownerId,
    if (tenantId != null) "tenantId": tenantId,
    if (owner != null) "owner": owner!.toMap(),
    if (tenant != null) "tenant": tenant!.toMap(),
  };
}

class UBuildingChargeResponse {
  const UBuildingChargeResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.unitId,
    required this.unitCode,
    required this.month,
    required this.amountMinor,
    required this.currency,
    required this.dueAt,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.paidAt,
  });

  final UBuildingChargeJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagBuildingCharge> tags;
  final String unitId;
  final String unitCode;
  final DateTime month;
  final int amountMinor;
  final CurrencyCode currency;
  final DateTime dueAt;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final DateTime? paidAt;

  factory UBuildingChargeResponse.fromMap(Map<String, dynamic> json) => UBuildingChargeResponse(
    jsonData: UBuildingChargeJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagBuildingCharge.values.fromNumbers(List<int>.from(json["tags"])),
    unitId: json["unitId"],
    unitCode: json["unitCode"],
    month: DateTime.parse(json["month"]),
    amountMinor: json["amountMinor"],
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    dueAt: DateTime.parse(json["dueAt"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    paidAt: json["paidAt"] == null ? null : DateTime.parse(json["paidAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "unitId": unitId,
    "unitCode": unitCode,
    "month": month.toIso8601String(),
    "amountMinor": amountMinor,
    "currency": currency.number,
    "dueAt": dueAt.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (paidAt != null) "paidAt": paidAt!.toIso8601String(),
  };
}
