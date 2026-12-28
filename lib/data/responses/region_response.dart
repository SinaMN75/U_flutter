part of "../data.dart";

class URegionJson {
  const URegionJson({
    this.detail1 = "",
    this.detail2 = "",
    this.latitude,
    this.longitude,
    this.currency,
    this.areaUnit,
    this.vatPercent,
    this.titles = const <URegionTitle>[],
    this.listingFees = const <UListingFee>[],
    this.promotionPrices = const <UPromotionPrice>[],
    this.timeZone,
    this.stayTaxMinor,
    this.costs,
    this.boundary = const <UGeoPointData>[],
    this.closedServices = const <TagAutomotiveService>[],
    this.driving,
  });

  final String detail1;
  final String detail2;
  final double? latitude;
  final double? longitude;
  final TagCurrency? currency;
  final TagAreaUnit? areaUnit;
  final double? vatPercent;
  final List<URegionTitle> titles;
  final List<UListingFee> listingFees;
  final List<UPromotionPrice> promotionPrices;
  final String? timeZone;
  final int? stayTaxMinor;
  final UPurchaseCosts? costs;
  final List<UGeoPointData> boundary;
  final List<TagAutomotiveService> closedServices;
  final UDrivingGuide? driving;

  factory URegionJson.fromMap(Map<String, dynamic> json) => URegionJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    areaUnit: json["areaUnit"] == null ? null : TagAreaUnit.values.fromNumericIdOrThrow(json["areaUnit"]),
    vatPercent: json["vatPercent"] == null ? null : (json["vatPercent"] as num).toDouble(),
    titles: json["titles"] == null ? const <URegionTitle>[] : <URegionTitle>[for (final dynamic x in json["titles"]) URegionTitle.fromMap(x)],
    listingFees: json["listingFees"] == null ? const <UListingFee>[] : <UListingFee>[for (final dynamic x in json["listingFees"]) UListingFee.fromMap(x)],
    promotionPrices: json["promotionPrices"] == null ? const <UPromotionPrice>[] : <UPromotionPrice>[for (final dynamic x in json["promotionPrices"]) UPromotionPrice.fromMap(x)],
    timeZone: json["timeZone"],
    stayTaxMinor: json["stayTaxMinor"],
    costs: json["costs"] == null ? null : UPurchaseCosts.fromMap(json["costs"]),
    boundary: json["boundary"] == null ? const <UGeoPointData>[] : <UGeoPointData>[for (final dynamic x in json["boundary"]) UGeoPointData.fromMap(x)],
    closedServices: json["closedServices"] == null ? const <TagAutomotiveService>[] : TagAutomotiveService.values.fromNumbers(List<int>.from(json["closedServices"])),
    driving: json["driving"] == null ? null : UDrivingGuide.fromMap(json["driving"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (currency != null) "currency": currency!.number,
    if (areaUnit != null) "areaUnit": areaUnit!.number,
    if (vatPercent != null) "vatPercent": vatPercent,
    "titles": <dynamic>[for (final URegionTitle x in titles) x.toMap()],
    "listingFees": <dynamic>[for (final UListingFee x in listingFees) x.toMap()],
    "promotionPrices": <dynamic>[for (final UPromotionPrice x in promotionPrices) x.toMap()],
    if (timeZone != null) "timeZone": timeZone,
    if (stayTaxMinor != null) "stayTaxMinor": stayTaxMinor,
    if (costs != null) "costs": costs!.toMap(),
    "boundary": <dynamic>[for (final UGeoPointData x in boundary) x.toMap()],
    if (closedServices.isNotEmpty) "closedServices": closedServices.numbers,
    if (driving != null) "driving": driving!.toMap(),
  };
}

class URegionResponse {
  const URegionResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.title,
    required this.country,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.order = 0,
    this.parentId,
    this.listingCount,
    this.stats,
    this.children,
  });

  final URegionJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagRegion> tags;
  final String title;
  final TagCountry country;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int order;
  final String? parentId;
  final int? listingCount;
  final List<URegionStatsResponse>? stats;
  final List<URegionResponse>? children;

  factory URegionResponse.fromMap(Map<String, dynamic> json) => URegionResponse(
    jsonData: URegionJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagRegion.values.fromNumbers(List<int>.from(json["tags"])),
    title: json["title"],
    country: TagCountry.values.fromNumericIdOrThrow(json["country"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    order: json["order"] ?? 0,
    parentId: json["parentId"],
    listingCount: json["listingCount"],
    stats: json["stats"] == null ? null : <URegionStatsResponse>[for (final dynamic x in json["stats"]) URegionStatsResponse.fromMap(x)],
    children: json["children"] == null ? null : <URegionResponse>[for (final dynamic x in json["children"]) URegionResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "title": title,
    "country": country.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    "order": order,
    if (parentId != null) "parentId": parentId,
    if (listingCount != null) "listingCount": listingCount,
    if (stats != null) "stats": <dynamic>[for (final URegionStatsResponse x in stats!) x.toMap()],
    if (children != null) "children": <dynamic>[for (final URegionResponse x in children!) x.toMap()],
  };
}

class URegionStatsResponse {
  const URegionStatsResponse({
    required this.month,
    required this.currency,
    this.salePerM2Minor,
    this.rentPerM2Minor,
    this.grossYieldPercent,
    this.saleCount = 0,
    this.rentCount = 0,
  });

  final DateTime month;
  final TagCurrency currency;
  final int? salePerM2Minor;
  final int? rentPerM2Minor;
  final double? grossYieldPercent;
  final int saleCount;
  final int rentCount;

  factory URegionStatsResponse.fromMap(Map<String, dynamic> json) => URegionStatsResponse(
    month: DateTime.parse(json["month"]),
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    salePerM2Minor: json["salePerM2Minor"],
    rentPerM2Minor: json["rentPerM2Minor"],
    grossYieldPercent: json["grossYieldPercent"] == null ? null : (json["grossYieldPercent"] as num).toDouble(),
    saleCount: json["saleCount"] ?? 0,
    rentCount: json["rentCount"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "month": month.toIso8601String(),
    "currency": currency.number,
    if (salePerM2Minor != null) "salePerM2Minor": salePerM2Minor,
    if (rentPerM2Minor != null) "rentPerM2Minor": rentPerM2Minor,
    if (grossYieldPercent != null) "grossYieldPercent": grossYieldPercent,
    "saleCount": saleCount,
    "rentCount": rentCount,
  };
}
