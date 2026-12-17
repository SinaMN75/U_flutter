part of "../data.dart";

class UPropertyResponse {
  const UPropertyResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.areaM2,
    this.netAreaM2,
    this.bedrooms,
    this.bathrooms,
    this.floor,
    this.yearBuilt,
    this.landUse,
    this.maxGuests,
    this.minNights,
    this.completionAt,
    this.deliveredAt,
    this.buildPercent,
    this.features = const <PropertyFeature>[],
    this.district,
  });

  final UPropertyJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagProperty> tags;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final double? areaM2;
  final double? netAreaM2;
  final int? bedrooms;
  final int? bathrooms;
  final int? floor;
  final int? yearBuilt;
  final LandUse? landUse;
  final int? maxGuests;
  final int? minNights;
  final DateTime? completionAt;
  final DateTime? deliveredAt;
  final int? buildPercent;
  final List<PropertyFeature> features;
  final String? district; // no longer in the server contract; kept (G24)

  factory UPropertyResponse.fromMap(Map<String, dynamic> json) => UPropertyResponse(
    jsonData: UPropertyJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagProperty.values.fromNumbers(List<int>.from(json["tags"])),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    netAreaM2: json["netAreaM2"] == null ? null : (json["netAreaM2"] as num).toDouble(),
    bedrooms: json["bedrooms"],
    bathrooms: json["bathrooms"],
    floor: json["floor"],
    yearBuilt: json["yearBuilt"],
    landUse: json["landUse"] == null ? null : LandUse.values.fromNumericIdOrThrow(json["landUse"]),
    maxGuests: json["maxGuests"],
    minNights: json["minNights"],
    completionAt: json["completionAt"] == null ? null : DateTime.parse(json["completionAt"]),
    deliveredAt: json["deliveredAt"] == null ? null : DateTime.parse(json["deliveredAt"]),
    buildPercent: json["buildPercent"],
    features: json["features"] == null ? const <PropertyFeature>[] : PropertyFeature.values.fromNumbers(List<int>.from(json["features"])),
    district: json["district"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (areaM2 != null) "areaM2": areaM2,
    if (netAreaM2 != null) "netAreaM2": netAreaM2,
    if (bedrooms != null) "bedrooms": bedrooms,
    if (bathrooms != null) "bathrooms": bathrooms,
    if (floor != null) "floor": floor,
    if (yearBuilt != null) "yearBuilt": yearBuilt,
    if (landUse != null) "landUse": landUse!.number,
    if (maxGuests != null) "maxGuests": maxGuests,
    if (minNights != null) "minNights": minNights,
    if (completionAt != null) "completionAt": completionAt!.toIso8601String(),
    if (deliveredAt != null) "deliveredAt": deliveredAt!.toIso8601String(),
    if (buildPercent != null) "buildPercent": buildPercent,
    "features": features.numbers,
    if (district != null) "district": district,
  };
}

class UPropertyJson {
  const UPropertyJson({
    this.detail1 = "",
    this.detail2 = "",
    this.totalFloors,
    this.serviceChargeMinor,
    this.annualFeeMinor,
    this.buildingDensityPercent,
    this.titleNumber,
    this.orientations = const <CompassDirection>[],
    this.nearby = const <UPlaceNearby>[],
    this.stars,
    this.supervisorId,
    this.paymentPlans = const <UPaymentPlan>[],
    this.publicLocationLabel,
    this.bedrooms,
  });

  final String detail1;
  final String detail2;
  final int? totalFloors;
  final int? serviceChargeMinor;
  final int? annualFeeMinor;
  final double? buildingDensityPercent;
  final String? titleNumber;
  final List<CompassDirection> orientations;
  final List<UPlaceNearby> nearby;
  final int? stars;
  final String? supervisorId;
  final List<UPaymentPlan> paymentPlans;
  final String? publicLocationLabel; // no longer in the server contract; kept (G24)
  final int? bedrooms; // no longer in the server contract; kept (G24)

  factory UPropertyJson.fromMap(Map<String, dynamic> json) => UPropertyJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    totalFloors: json["totalFloors"],
    serviceChargeMinor: json["serviceChargeMinor"],
    annualFeeMinor: json["annualFeeMinor"],
    buildingDensityPercent: json["buildingDensityPercent"] == null ? null : (json["buildingDensityPercent"] as num).toDouble(),
    titleNumber: json["titleNumber"],
    orientations: json["orientations"] == null ? const <CompassDirection>[] : CompassDirection.values.fromNumbers(List<int>.from(json["orientations"])),
    nearby: json["nearby"] == null ? const <UPlaceNearby>[] : <UPlaceNearby>[for (final dynamic x in json["nearby"]) UPlaceNearby.fromMap(x)],
    stars: json["stars"],
    supervisorId: json["supervisorId"],
    paymentPlans: json["paymentPlans"] == null ? const <UPaymentPlan>[] : <UPaymentPlan>[for (final dynamic x in json["paymentPlans"]) UPaymentPlan.fromMap(x)],
    publicLocationLabel: json["publicLocationLabel"],
    bedrooms: json["bedrooms"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (totalFloors != null) "totalFloors": totalFloors,
    if (serviceChargeMinor != null) "serviceChargeMinor": serviceChargeMinor,
    if (annualFeeMinor != null) "annualFeeMinor": annualFeeMinor,
    if (buildingDensityPercent != null) "buildingDensityPercent": buildingDensityPercent,
    if (titleNumber != null) "titleNumber": titleNumber,
    "orientations": orientations.numbers,
    "nearby": <dynamic>[for (final UPlaceNearby x in nearby) x.toMap()],
    if (stars != null) "stars": stars,
    if (supervisorId != null) "supervisorId": supervisorId,
    "paymentPlans": <dynamic>[for (final UPaymentPlan x in paymentPlans) x.toMap()],
    if (publicLocationLabel != null) "publicLocationLabel": publicLocationLabel,
    if (bedrooms != null) "bedrooms": bedrooms,
  };
}
