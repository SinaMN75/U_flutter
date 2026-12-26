part of "../data.dart";

class UVehicleCreateParams {
  /// Needed without [country]; with one, the vehicle goes in the user's garage and a bicycle has none.
  final String? licencePlate;
  final List<int> tags;
  final String? id;
  final String? title;
  final String? brand;
  final String? color;
  final String? detail1;
  final String? detail2;
  final String? creatorId;
  final List<String>? adminUserIds;
  final CountryCode? country;
  final String? model;
  final String? vin;
  final int? year;
  final int? mileageKm;
  final int? nextServiceKm;
  final DateTime? nextServiceAt;
  final DateTime? insuranceUntil;
  final DateTime? roadworthyUntil;
  final List<String>? mediaIds;

  UVehicleCreateParams({
    required this.tags,
    this.licencePlate,
    this.id,
    this.title,
    this.brand,
    this.color,
    this.detail1,
    this.detail2,
    this.creatorId,
    this.adminUserIds,
    this.country,
    this.model,
    this.vin,
    this.year,
    this.mileageKm,
    this.nextServiceKm,
    this.nextServiceAt,
    this.insuranceUntil,
    this.roadworthyUntil,
    this.mediaIds,
  });

  factory UVehicleCreateParams.fromJson(String str) => UVehicleCreateParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UVehicleCreateParams.fromMap(Map<String, dynamic> json) => UVehicleCreateParams(
    tags: List<int>.from(json["tags"]!.map((dynamic x) => x)),
    id: json["id"],
    licencePlate: json["licencePlate"],
    title: json["title"],
    brand: json["brand"],
    color: json["color"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    model: json["model"],
    vin: json["vin"],
    year: json["year"],
    mileageKm: json["mileageKm"],
    nextServiceKm: json["nextServiceKm"],
    nextServiceAt: json["nextServiceAt"] == null ? null : DateTime.parse(json["nextServiceAt"]),
    insuranceUntil: json["insuranceUntil"] == null ? null : DateTime.parse(json["insuranceUntil"]),
    roadworthyUntil: json["roadworthyUntil"] == null ? null : DateTime.parse(json["roadworthyUntil"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "id": id,
    "licencePlate": licencePlate,
    "title": title,
    "brand": brand,
    "color": color,
    "detail1": detail1,
    "detail2": detail2,
    "creatorId": creatorId,
    "adminUserIds": adminUserIds == null ? <dynamic>[] : List<dynamic>.from(adminUserIds!.map((String x) => x)),
    if (country != null) "country": country!.number,
    if (model != null) "model": model,
    if (vin != null) "vin": vin,
    if (year != null) "year": year,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (nextServiceKm != null) "nextServiceKm": nextServiceKm,
    if (nextServiceAt != null) "nextServiceAt": nextServiceAt!.toIso8601String(),
    if (insuranceUntil != null) "insuranceUntil": insuranceUntil!.toIso8601String(),
    if (roadworthyUntil != null) "roadworthyUntil": roadworthyUntil!.toIso8601String(),
    if (mediaIds != null) "mediaIds": mediaIds,
  };
}

class UVehicleReadParams {
  final int? pageSize;
  final int? pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final List<int>? tags;
  final List<String>? ids;
  final String? creatorId;
  final UVehicleSelectorArgs? selectorArgs;
  final int? orderBy;
  final String? licencePlate;
  final String? brand;
  final String? color;
  final bool garage;

  UVehicleReadParams({
    required this.selectorArgs,
    this.pageSize,
    this.pageNumber,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.ids,
    this.creatorId,
    this.orderBy,
    this.licencePlate,
    this.brand,
    this.color,
    this.garage = false,
  });

  factory UVehicleReadParams.fromJson(String str) => UVehicleReadParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UVehicleReadParams.fromMap(Map<String, dynamic> json) => UVehicleReadParams(
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    ids: json["ids"] == null ? <String>[] : List<String>.from(json["ids"]!.map((dynamic x) => x)),
    creatorId: json["creatorId"],
    selectorArgs: json["selectorArgs"] == null ? null : UVehicleSelectorArgs.fromMap(json["selectorArgs"]),
    orderBy: json["orderBy"],
    licencePlate: json["licencePlate"],
    brand: json["brand"],
    color: json["color"],
    garage: json["garage"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    "toCreatedAt": toCreatedAt?.toIso8601String(),
    "tags": tags == null ? <dynamic>[] : List<dynamic>.from(tags!.map((int x) => x)),
    "ids": ids == null ? <dynamic>[] : List<dynamic>.from(ids!.map((String x) => x)),
    "creatorId": creatorId,
    "selectorArgs": selectorArgs?.toMap(),
    "orderBy": orderBy,
    "licencePlate": licencePlate,
    "brand": brand,
    "color": color,
    if (garage) "garage": garage,
  };
}

class UVehicleUpdateParams {
  const UVehicleUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.licencePlate,
    this.title,
    this.brand,
    this.model,
    this.color,
    this.country,
    this.vin,
    this.year,
    this.mileageKm,
    this.nextServiceKm,
    this.nextServiceAt,
    this.insuranceUntil,
    this.roadworthyUntil,
    this.mediaIds,
    this.removeMediaIds,
    this.shareWithEmail,
    this.unshareUserId,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagVehicle>? addTags;
  final List<TagVehicle>? removeTags;
  final List<TagVehicle>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final String? licencePlate;
  final String? title;
  final String? brand;
  final String? model;
  final String? color;
  final CountryCode? country;
  final String? vin;
  final int? year;
  final int? mileageKm;
  final int? nextServiceKm;
  final DateTime? nextServiceAt;
  final DateTime? insuranceUntil;
  final DateTime? roadworthyUntil;
  final List<String>? mediaIds;
  final List<String>? removeMediaIds;
  final String? shareWithEmail;
  final String? unshareUserId;

  factory UVehicleUpdateParams.fromMap(Map<String, dynamic> json) => UVehicleUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagVehicle.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagVehicle.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagVehicle.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    licencePlate: json["licencePlate"],
    title: json["title"],
    brand: json["brand"],
    model: json["model"],
    color: json["color"],
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    vin: json["vin"],
    year: json["year"],
    mileageKm: json["mileageKm"],
    nextServiceKm: json["nextServiceKm"],
    nextServiceAt: json["nextServiceAt"] == null ? null : DateTime.parse(json["nextServiceAt"]),
    insuranceUntil: json["insuranceUntil"] == null ? null : DateTime.parse(json["insuranceUntil"]),
    roadworthyUntil: json["roadworthyUntil"] == null ? null : DateTime.parse(json["roadworthyUntil"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    removeMediaIds: json["removeMediaIds"] == null ? null : List<String>.from(json["removeMediaIds"]),
    shareWithEmail: json["shareWithEmail"],
    unshareUserId: json["unshareUserId"],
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
    if (licencePlate != null) "licencePlate": licencePlate,
    if (title != null) "title": title,
    if (brand != null) "brand": brand,
    if (model != null) "model": model,
    if (color != null) "color": color,
    if (country != null) "country": country!.number,
    if (vin != null) "vin": vin,
    if (year != null) "year": year,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (nextServiceKm != null) "nextServiceKm": nextServiceKm,
    if (nextServiceAt != null) "nextServiceAt": nextServiceAt!.toIso8601String(),
    if (insuranceUntil != null) "insuranceUntil": insuranceUntil!.toIso8601String(),
    if (roadworthyUntil != null) "roadworthyUntil": roadworthyUntil!.toIso8601String(),
    if (mediaIds != null) "mediaIds": mediaIds,
    if (removeMediaIds != null) "removeMediaIds": removeMediaIds,
    if (shareWithEmail != null) "shareWithEmail": shareWithEmail,
    if (unshareUserId != null) "unshareUserId": unshareUserId,
  };
}

class UVehicleRecordCreateParams {
  const UVehicleRecordCreateParams({
    required this.tags,
    required this.vehicleId,
    required this.at,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.title,
    this.amountMinor,
    this.currency,
    this.mileageKm,
    this.dueAt,
    this.mediaIds,
  });

  final List<TagVehicleRecord> tags;
  final String vehicleId;
  final DateTime at;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String? title;
  final int? amountMinor;
  final CurrencyCode? currency;
  final int? mileageKm;
  final DateTime? dueAt;
  final List<String>? mediaIds;

  factory UVehicleRecordCreateParams.fromMap(Map<String, dynamic> json) => UVehicleRecordCreateParams(
    tags: TagVehicleRecord.values.fromNumbers(List<int>.from(json["tags"])),
    vehicleId: json["vehicleId"],
    at: DateTime.parse(json["at"]),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    title: json["title"],
    amountMinor: json["amountMinor"],
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    mileageKm: json["mileageKm"],
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "vehicleId": vehicleId,
    "at": at.toIso8601String(),
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (title != null) "title": title,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (currency != null) "currency": currency!.number,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
    if (mediaIds != null) "mediaIds": mediaIds,
  };
}

class UVehicleRecordReadParams {
  const UVehicleRecordReadParams({
    required this.vehicleId,
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.anyTags,
  });

  final String vehicleId;
  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagVehicleRecord>? tags;
  final List<String> ids;
  final List<TagVehicleRecord>? anyTags;

  factory UVehicleRecordReadParams.fromMap(Map<String, dynamic> json) => UVehicleRecordReadParams(
    vehicleId: json["vehicleId"],
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagVehicleRecord.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    anyTags: json["anyTags"] == null ? null : TagVehicleRecord.values.fromNumbers(List<int>.from(json["anyTags"])),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "vehicleId": vehicleId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt!.toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt!.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    "orderBy": orderBy.number,
    if (tags != null) "tags": tags!.numbers,
    "ids": ids,
    if (anyTags != null) "anyTags": anyTags!.numbers,
  };
}

class UVehicleRecordUpdateParams {
  const UVehicleRecordUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.at,
    this.title,
    this.amountMinor,
    this.mileageKm,
    this.dueAt,
    this.status,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagVehicleRecord>? addTags;
  final List<TagVehicleRecord>? removeTags;
  final List<TagVehicleRecord>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final DateTime? at;
  final String? title;
  final int? amountMinor;
  final int? mileageKm;
  final DateTime? dueAt;
  final TagVehicleRecord? status;

  factory UVehicleRecordUpdateParams.fromMap(Map<String, dynamic> json) => UVehicleRecordUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagVehicleRecord.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagVehicleRecord.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagVehicleRecord.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    at: json["at"] == null ? null : DateTime.parse(json["at"]),
    title: json["title"],
    amountMinor: json["amountMinor"],
    mileageKm: json["mileageKm"],
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
    status: json["status"] == null ? null : TagVehicleRecord.values.fromNumericIdOrThrow(json["status"]),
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
    if (at != null) "at": at!.toIso8601String(),
    if (title != null) "title": title,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
    if (status != null) "status": status!.number,
  };
}

class UInspectionPart {
  const UInspectionPart({
    required this.title,
    this.points = 0,
    this.passed = 0,
  });

  final String title;
  final int points;
  final int passed;

  factory UInspectionPart.fromMap(Map<String, dynamic> json) => UInspectionPart(
    title: json["title"],
    points: json["points"] ?? 0,
    passed: json["passed"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "points": points,
    "passed": passed,
  };
}

class UInspectionDefect {
  const UInspectionDefect({
    required this.title,
    this.severity = DefectSeverity.minor,
    this.costMinor,
    this.note,
  });

  final String title;
  final DefectSeverity severity;
  final int? costMinor;
  final String? note;

  factory UInspectionDefect.fromMap(Map<String, dynamic> json) => UInspectionDefect(
    title: json["title"],
    severity: json["severity"] == null ? DefectSeverity.minor : DefectSeverity.values.fromNumericIdOrThrow(json["severity"]),
    costMinor: json["costMinor"],
    note: json["note"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "severity": severity.number,
    if (costMinor != null) "costMinor": costMinor,
    if (note != null) "note": note,
  };
}

class UInspectionSaveParams {
  const UInspectionSaveParams({
    required this.dealId,
    this.points,
    this.checked,
    this.passed,
    this.summary,
    this.mileageKm,
    this.batteryPercent,
    this.parts,
    this.defects,
    this.verdict,
    this.mediaIds,
    this.public,
  });

  final String dealId;
  final int? points;
  final int? checked;
  final int? passed;
  final String? summary;
  final int? mileageKm;
  final int? batteryPercent;
  final List<UInspectionPart>? parts;
  final List<UInspectionDefect>? defects;
  final TagInspection? verdict;
  final List<String>? mediaIds;
  final bool? public;

  factory UInspectionSaveParams.fromMap(Map<String, dynamic> json) => UInspectionSaveParams(
    dealId: json["dealId"],
    points: json["points"],
    checked: json["checked"],
    passed: json["passed"],
    summary: json["summary"],
    mileageKm: json["mileageKm"],
    batteryPercent: json["batteryPercent"],
    parts: json["parts"] == null ? null : <UInspectionPart>[for (final dynamic x in json["parts"]) UInspectionPart.fromMap(x)],
    defects: json["defects"] == null ? null : <UInspectionDefect>[for (final dynamic x in json["defects"]) UInspectionDefect.fromMap(x)],
    verdict: json["verdict"] == null ? null : TagInspection.values.fromNumericIdOrThrow(json["verdict"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    public: json["public"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "dealId": dealId,
    if (points != null) "points": points,
    if (checked != null) "checked": checked,
    if (passed != null) "passed": passed,
    if (summary != null) "summary": summary,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (batteryPercent != null) "batteryPercent": batteryPercent,
    if (parts != null) "parts": <dynamic>[for (final UInspectionPart x in parts!) x.toMap()],
    if (defects != null) "defects": <dynamic>[for (final UInspectionDefect x in defects!) x.toMap()],
    if (verdict != null) "verdict": verdict!.number,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (public != null) "public": public,
  };
}

class UInspectionReadParams {
  const UInspectionReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.listingId,
    this.dealId,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagInspection>? tags;
  final List<String> ids;
  final String? listingId;
  final String? dealId;

  factory UInspectionReadParams.fromMap(Map<String, dynamic> json) => UInspectionReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagInspection.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    listingId: json["listingId"],
    dealId: json["dealId"],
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
    if (listingId != null) "listingId": listingId,
    if (dealId != null) "dealId": dealId,
  };
}

class UAccidentFacts {
  const UAccidentFacts({
    this.address,
    this.injured,
    this.policeCalled,
    this.policeNumber,
  });

  final String? address;
  final bool? injured;
  final bool? policeCalled;
  final String? policeNumber;

  factory UAccidentFacts.fromMap(Map<String, dynamic> json) => UAccidentFacts(
    address: json["address"],
    injured: json["injured"],
    policeCalled: json["policeCalled"],
    policeNumber: json["policeNumber"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (address != null) "address": address,
    if (injured != null) "injured": injured,
    if (policeCalled != null) "policeCalled": policeCalled,
    if (policeNumber != null) "policeNumber": policeNumber,
  };
}

class UAccidentSide {
  const UAccidentSide({
    this.driverName,
    this.phone,
    this.licencePlate,
    this.vehicleTitle,
    this.insurer,
    this.policyNumber,
    this.damage,
    this.statement,
    this.signedAt,
  });

  final String? driverName;
  final String? phone;
  final String? licencePlate;
  final String? vehicleTitle;
  final String? insurer;
  final String? policyNumber;
  final String? damage;
  final String? statement;
  final DateTime? signedAt;

  factory UAccidentSide.fromMap(Map<String, dynamic> json) => UAccidentSide(
    driverName: json["driverName"],
    phone: json["phone"],
    licencePlate: json["licencePlate"],
    vehicleTitle: json["vehicleTitle"],
    insurer: json["insurer"],
    policyNumber: json["policyNumber"],
    damage: json["damage"],
    statement: json["statement"],
    signedAt: json["signedAt"] == null ? null : DateTime.parse(json["signedAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (driverName != null) "driverName": driverName,
    if (phone != null) "phone": phone,
    if (licencePlate != null) "licencePlate": licencePlate,
    if (vehicleTitle != null) "vehicleTitle": vehicleTitle,
    if (insurer != null) "insurer": insurer,
    if (policyNumber != null) "policyNumber": policyNumber,
    if (damage != null) "damage": damage,
    if (statement != null) "statement": statement,
    if (signedAt != null) "signedAt": signedAt!.toIso8601String(),
  };
}

class UAccidentCreateParams {
  const UAccidentCreateParams({
    required this.at,
    required this.country,
    this.latitude,
    this.longitude,
    this.dealId,
    this.side,
    this.facts,
  });

  final DateTime at;
  final CountryCode country;
  final double? latitude;
  final double? longitude;
  final String? dealId;
  final UAccidentSide? side;
  final UAccidentFacts? facts;

  factory UAccidentCreateParams.fromMap(Map<String, dynamic> json) => UAccidentCreateParams(
    at: DateTime.parse(json["at"]),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    dealId: json["dealId"],
    side: json["side"] == null ? null : UAccidentSide.fromMap(json["side"]),
    facts: json["facts"] == null ? null : UAccidentFacts.fromMap(json["facts"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "at": at.toIso8601String(),
    "country": country.number,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (dealId != null) "dealId": dealId,
    if (side != null) "side": side!.toMap(),
    if (facts != null) "facts": facts!.toMap(),
  };
}

class UAccidentUpdateParams {
  const UAccidentUpdateParams({
    this.id,
    this.join,
    this.side,
    this.facts,
    this.mediaIds,
    this.sign = false,
  });

  final String? id;
  final String? join;
  final UAccidentSide? side;
  final UAccidentFacts? facts;
  final List<String>? mediaIds;
  final bool sign;

  factory UAccidentUpdateParams.fromMap(Map<String, dynamic> json) => UAccidentUpdateParams(
    id: json["id"],
    join: json["join"],
    side: json["side"] == null ? null : UAccidentSide.fromMap(json["side"]),
    facts: json["facts"] == null ? null : UAccidentFacts.fromMap(json["facts"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    sign: json["sign"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (id != null) "id": id,
    if (join != null) "join": join,
    if (side != null) "side": side!.toMap(),
    if (facts != null) "facts": facts!.toMap(),
    if (mediaIds != null) "mediaIds": mediaIds,
    "sign": sign,
  };
}

class UAccidentReadParams {
  const UAccidentReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.dealId,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagAccident>? tags;
  final List<String> ids;
  final String? dealId;

  factory UAccidentReadParams.fromMap(Map<String, dynamic> json) => UAccidentReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagAccident.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    dealId: json["dealId"],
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
    if (dealId != null) "dealId": dealId,
  };
}
