part of "../data.dart";

class UVehicleResponse {
  final String licencePlate;
  final List<int> tags;
  final String id;
  final String? brand;
  final String? title;
  final String? color;
  final UUserResponse? creator;
  final String? creatorId;
  final UVehicleJson jsonData;
  final DateTime createdAt;
  final List<String> adminUserIds;
  final String? model;
  final CountryCode? country;
  final int? year;
  final int? mileageKm;
  final int? nextServiceKm;
  final DateTime? nextServiceAt;
  final DateTime? insuranceUntil;
  final DateTime? roadworthyUntil;
  final List<UMediaResponse>? media;
  final List<UUserResponse>? members;
  final List<UVehicleCostMonth>? costs;

  UVehicleResponse({
    required this.licencePlate,
    required this.tags,
    required this.id,
    required this.jsonData,
    required this.createdAt,
    required this.adminUserIds,
    this.brand,
    this.title,
    this.color,
    this.creator,
    this.creatorId,
    this.model,
    this.country,
    this.year,
    this.mileageKm,
    this.nextServiceKm,
    this.nextServiceAt,
    this.insuranceUntil,
    this.roadworthyUntil,
    this.media,
    this.members,
    this.costs,
  });

  factory UVehicleResponse.fromJson(String str) => UVehicleResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UVehicleResponse.fromMap(Map<String, dynamic> json) => UVehicleResponse(
    tags: List<int>.from(json["tags"]!.map((dynamic x) => x)),
    jsonData: UVehicleJson.fromMap(json["jsonData"]),
    id: json["id"],
    title: json["title"],
    licencePlate: json["licencePlate"],
    brand: json["brand"],
    color: json["color"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    createdAt: DateTime.parse(json["createdAt"]),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
    model: json["model"],
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    year: json["year"],
    mileageKm: json["mileageKm"],
    nextServiceKm: json["nextServiceKm"],
    nextServiceAt: json["nextServiceAt"] == null ? null : DateTime.parse(json["nextServiceAt"]),
    insuranceUntil: json["insuranceUntil"] == null ? null : DateTime.parse(json["insuranceUntil"]),
    roadworthyUntil: json["roadworthyUntil"] == null ? null : DateTime.parse(json["roadworthyUntil"]),
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
    members: json["members"] == null ? null : <UUserResponse>[for (final dynamic x in json["members"]) UUserResponse.fromMap(x)],
    costs: json["costs"] == null ? null : <UVehicleCostMonth>[for (final dynamic x in json["costs"]) UVehicleCostMonth.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "id": id,
    "title": title,
    "licencePlate": licencePlate,
    "brand": brand,
    "color": color,
    "creator": creator?.toMap(),
    "creatorId": creatorId,
    "jsonData": jsonData.toMap(),
    "createdAt": createdAt.toIso8601String(),
    "adminUserIds": List<dynamic>.from(adminUserIds.map((String x) => x)),
    if (model != null) "model": model,
    if (country != null) "country": country!.number,
    if (year != null) "year": year,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (nextServiceKm != null) "nextServiceKm": nextServiceKm,
    if (nextServiceAt != null) "nextServiceAt": nextServiceAt!.toIso8601String(),
    if (insuranceUntil != null) "insuranceUntil": insuranceUntil!.toIso8601String(),
    if (roadworthyUntil != null) "roadworthyUntil": roadworthyUntil!.toIso8601String(),
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
    if (members != null) "members": <dynamic>[for (final UUserResponse x in members!) x.toMap()],
    if (costs != null) "costs": <dynamic>[for (final UVehicleCostMonth x in costs!) x.toMap()],
  };
}

class UVehicleJson extends UBaseJson {
  UVehicleJson({
    super.detail1,
    super.detail2,
    this.vin,
    this.insuranceRemindedFor,
    this.roadworthyRemindedFor,
    this.serviceRemindedFor,
  });

  final String? vin;
  final DateTime? insuranceRemindedFor;
  final DateTime? roadworthyRemindedFor;
  final DateTime? serviceRemindedFor;

  factory UVehicleJson.fromMap(Map<String, dynamic> json) => UVehicleJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
    vin: json["vin"],
    insuranceRemindedFor: json["insuranceRemindedFor"] == null ? null : DateTime.parse(json["insuranceRemindedFor"]),
    roadworthyRemindedFor: json["roadworthyRemindedFor"] == null ? null : DateTime.parse(json["roadworthyRemindedFor"]),
    serviceRemindedFor: json["serviceRemindedFor"] == null ? null : DateTime.parse(json["serviceRemindedFor"]),
  );

  @override
  Map<String, dynamic> toMap() => <String, dynamic>{
    ...super.toMap(),
    if (vin != null) "vin": vin,
    if (insuranceRemindedFor != null) "insuranceRemindedFor": insuranceRemindedFor!.toIso8601String(),
    if (roadworthyRemindedFor != null) "roadworthyRemindedFor": roadworthyRemindedFor!.toIso8601String(),
    if (serviceRemindedFor != null) "serviceRemindedFor": serviceRemindedFor!.toIso8601String(),
  };
}

class UVehicleCostMonth {
  const UVehicleCostMonth({
    required this.month,
    required this.currency,
    required this.kind,
    required this.amountMinor,
    required this.count,
  });

  final DateTime month;
  final CurrencyCode currency;
  final TagVehicleRecord kind;
  final int amountMinor;
  final int count;

  factory UVehicleCostMonth.fromMap(Map<String, dynamic> json) => UVehicleCostMonth(
    month: DateTime.parse(json["month"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    kind: TagVehicleRecord.values.fromNumericIdOrThrow(json["kind"]),
    amountMinor: json["amountMinor"],
    count: json["count"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "month": month.toIso8601String(),
    "currency": currency.number,
    "kind": kind.number,
    "amountMinor": amountMinor,
    "count": count,
  };
}

class UVehicleRecordResponse {
  const UVehicleRecordResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.vehicleId,
    required this.at,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.title,
    this.amountMinor,
    this.currency,
    this.mileageKm,
    this.dueAt,
    this.dealId,
    this.media,
  });

  final UBaseJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagVehicleRecord> tags;
  final String vehicleId;
  final DateTime at;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? title;
  final int? amountMinor;
  final CurrencyCode? currency;
  final int? mileageKm;
  final DateTime? dueAt;
  final String? dealId;
  final List<UMediaResponse>? media;

  factory UVehicleRecordResponse.fromMap(Map<String, dynamic> json) => UVehicleRecordResponse(
    jsonData: UBaseJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagVehicleRecord.values.fromNumbers(List<int>.from(json["tags"])),
    vehicleId: json["vehicleId"],
    at: DateTime.parse(json["at"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    title: json["title"],
    amountMinor: json["amountMinor"],
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    mileageKm: json["mileageKm"],
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
    dealId: json["dealId"],
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "vehicleId": vehicleId,
    "at": at.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (title != null) "title": title,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (currency != null) "currency": currency!.number,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
    if (dealId != null) "dealId": dealId,
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UInspectionJson {
  const UInspectionJson({
    this.detail1 = "",
    this.detail2 = "",
    this.summary,
    this.mileageKm,
    this.batteryPercent,
    this.currency,
    this.parts = const <UInspectionPart>[],
    this.defects = const <UInspectionDefect>[],
  });

  final String detail1;
  final String detail2;
  final String? summary;
  final int? mileageKm;
  final int? batteryPercent;
  final CurrencyCode? currency;
  final List<UInspectionPart> parts;
  final List<UInspectionDefect> defects;

  factory UInspectionJson.fromMap(Map<String, dynamic> json) => UInspectionJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    summary: json["summary"],
    mileageKm: json["mileageKm"],
    batteryPercent: json["batteryPercent"],
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    parts: json["parts"] == null ? const <UInspectionPart>[] : <UInspectionPart>[for (final dynamic x in json["parts"]) UInspectionPart.fromMap(x)],
    defects: json["defects"] == null ? const <UInspectionDefect>[] : <UInspectionDefect>[for (final dynamic x in json["defects"]) UInspectionDefect.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (summary != null) "summary": summary,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (batteryPercent != null) "batteryPercent": batteryPercent,
    if (currency != null) "currency": currency!.number,
    "parts": <dynamic>[for (final UInspectionPart x in parts) x.toMap()],
    "defects": <dynamic>[for (final UInspectionDefect x in defects) x.toMap()],
  };
}

class UInspectionReportResponse {
  const UInspectionReportResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.points,
    required this.checked,
    required this.passed,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.dealId,
    this.clientId,
    this.listingId,
    this.inspector,
    this.media,
  });

  final UInspectionJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagInspection> tags;
  final int points;
  final int checked;
  final int passed;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? dealId;
  final String? clientId;
  final String? listingId;
  final String? inspector;
  final List<UMediaResponse>? media;

  factory UInspectionReportResponse.fromMap(Map<String, dynamic> json) => UInspectionReportResponse(
    jsonData: UInspectionJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagInspection.values.fromNumbers(List<int>.from(json["tags"])),
    points: json["points"],
    checked: json["checked"],
    passed: json["passed"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    dealId: json["dealId"],
    clientId: json["clientId"],
    listingId: json["listingId"],
    inspector: json["inspector"],
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "points": points,
    "checked": checked,
    "passed": passed,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (dealId != null) "dealId": dealId,
    if (clientId != null) "clientId": clientId,
    if (listingId != null) "listingId": listingId,
    if (inspector != null) "inspector": inspector,
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UAccidentJson {
  const UAccidentJson({
    this.detail1 = "",
    this.detail2 = "",
    this.address,
    this.injured = false,
    this.policeCalled = false,
    this.policeNumber,
    this.creator = const UAccidentSide(),
    this.other = const UAccidentSide(),
  });

  final String detail1;
  final String detail2;
  final String? address;
  final bool injured;
  final bool policeCalled;
  final String? policeNumber;
  final UAccidentSide creator;
  final UAccidentSide other;

  factory UAccidentJson.fromMap(Map<String, dynamic> json) => UAccidentJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    address: json["address"],
    injured: json["injured"] ?? false,
    policeCalled: json["policeCalled"] ?? false,
    policeNumber: json["policeNumber"],
    creator: json["creator"] == null ? const UAccidentSide() : UAccidentSide.fromMap(json["creator"]),
    other: json["other"] == null ? const UAccidentSide() : UAccidentSide.fromMap(json["other"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (address != null) "address": address,
    "injured": injured,
    "policeCalled": policeCalled,
    if (policeNumber != null) "policeNumber": policeNumber,
    "creator": creator.toMap(),
    "other": other.toMap(),
  };
}

class UAccidentReportResponse {
  const UAccidentReportResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.code,
    required this.at,
    required this.country,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.latitude,
    this.longitude,
    this.otherId,
    this.dealId,
    this.media,
  });

  final UAccidentJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagAccident> tags;
  final String code;
  final DateTime at;
  final CountryCode country;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final double? latitude;
  final double? longitude;
  final String? otherId;
  final String? dealId;
  final List<UMediaResponse>? media;

  factory UAccidentReportResponse.fromMap(Map<String, dynamic> json) => UAccidentReportResponse(
    jsonData: UAccidentJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagAccident.values.fromNumbers(List<int>.from(json["tags"])),
    code: json["code"],
    at: DateTime.parse(json["at"]),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    otherId: json["otherId"],
    dealId: json["dealId"],
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "code": code,
    "at": at.toIso8601String(),
    "country": country.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (otherId != null) "otherId": otherId,
    if (dealId != null) "dealId": dealId,
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}
