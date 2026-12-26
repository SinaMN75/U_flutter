part of "../data.dart";

class URegionTitle {
  const URegionTitle({
    required this.title,
    this.language,
  });

  final String title;
  final LanguageCode? language;

  factory URegionTitle.fromMap(Map<String, dynamic> json) => URegionTitle(
    title: json["title"],
    language: json["language"] == null ? null : LanguageCode.values.fromNumericIdOrThrow(json["language"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    if (language != null) "language": language!.number,
  };
}

class UListingFee {
  const UListingFee({
    this.transaction,
    this.amount = 0.0,
    this.automotive = false,
  });

  final ListingTransaction? transaction;
  final double amount;
  final bool automotive;

  factory UListingFee.fromMap(Map<String, dynamic> json) => UListingFee(
    transaction: json["transaction"] == null ? null : ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    amount: json["amount"] == null ? 0.0 : (json["amount"] as num).toDouble(),
    automotive: json["automotive"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (transaction != null) "transaction": transaction!.number,
    "amount": amount,
    if (automotive) "automotive": automotive,
  };
}

class UPromotionPrice {
  const UPromotionPrice({
    this.placement,
    this.dailyAmount = 0.0,
    this.maxConcurrent,
    this.automotive = false,
  });

  final TagPromotion? placement;
  final double dailyAmount;
  final int? maxConcurrent;
  final bool automotive;

  factory UPromotionPrice.fromMap(Map<String, dynamic> json) => UPromotionPrice(
    placement: json["placement"] == null ? null : TagPromotion.values.fromNumericIdOrThrow(json["placement"]),
    dailyAmount: json["dailyAmount"] == null ? 0.0 : (json["dailyAmount"] as num).toDouble(),
    maxConcurrent: json["maxConcurrent"],
    automotive: json["automotive"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (placement != null) "placement": placement!.number,
    "dailyAmount": dailyAmount,
    if (maxConcurrent != null) "maxConcurrent": maxConcurrent,
    if (automotive) "automotive": automotive,
  };
}

class UPurchaseCosts {
  const UPurchaseCosts({
    this.validFrom,
    this.loanRatePercent,
    this.loanMaxYears,
    this.minDownPaymentPercent,
    this.items = const <UPurchaseCost>[],
  });

  final DateTime? validFrom;
  final double? loanRatePercent;
  final int? loanMaxYears;
  final double? minDownPaymentPercent;
  final List<UPurchaseCost> items;

  factory UPurchaseCosts.fromMap(Map<String, dynamic> json) => UPurchaseCosts(
    validFrom: json["validFrom"] == null ? null : DateTime.parse(json["validFrom"]),
    loanRatePercent: json["loanRatePercent"] == null ? null : (json["loanRatePercent"] as num).toDouble(),
    loanMaxYears: json["loanMaxYears"],
    minDownPaymentPercent: json["minDownPaymentPercent"] == null ? null : (json["minDownPaymentPercent"] as num).toDouble(),
    items: json["items"] == null ? const <UPurchaseCost>[] : <UPurchaseCost>[for (final dynamic x in json["items"]) UPurchaseCost.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (validFrom != null) "validFrom": validFrom!.toIso8601String(),
    if (loanRatePercent != null) "loanRatePercent": loanRatePercent,
    if (loanMaxYears != null) "loanMaxYears": loanMaxYears,
    if (minDownPaymentPercent != null) "minDownPaymentPercent": minDownPaymentPercent,
    "items": <dynamic>[for (final UPurchaseCost x in items) x.toMap()],
  };
}

class UPurchaseCost {
  const UPurchaseCost({
    this.kind,
    this.purpose,
    this.title,
    this.percent,
    this.amount,
    this.upToPrice,
    this.newBuildOnly = false,
    this.yearly = false,
  });

  final PurchaseCostKind? kind;
  final PurchasePurpose? purpose;
  final String? title;
  final double? percent;
  final double? amount;
  final double? upToPrice;
  final bool newBuildOnly;
  final bool yearly;

  factory UPurchaseCost.fromMap(Map<String, dynamic> json) => UPurchaseCost(
    kind: json["kind"] == null ? null : PurchaseCostKind.values.fromNumericIdOrThrow(json["kind"]),
    purpose: json["purpose"] == null ? null : PurchasePurpose.values.fromNumericIdOrThrow(json["purpose"]),
    title: json["title"],
    percent: json["percent"] == null ? null : (json["percent"] as num).toDouble(),
    amount: json["amount"] == null ? null : (json["amount"] as num).toDouble(),
    upToPrice: json["upToPrice"] == null ? null : (json["upToPrice"] as num).toDouble(),
    newBuildOnly: json["newBuildOnly"] ?? false,
    yearly: json["yearly"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (kind != null) "kind": kind!.number,
    if (purpose != null) "purpose": purpose!.number,
    if (title != null) "title": title,
    if (percent != null) "percent": percent,
    if (amount != null) "amount": amount,
    if (upToPrice != null) "upToPrice": upToPrice,
    "newBuildOnly": newBuildOnly,
    "yearly": yearly,
  };
}

class URegionCreateParams {
  const URegionCreateParams({
    required this.tags,
    required this.title,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.country,
    this.parentId,
    this.order,
    this.latitude,
    this.longitude,
    this.currency,
    this.areaUnit,
    this.vatPercent,
    this.listingFees,
    this.promotionPrices,
    this.timeZone,
    this.stayTaxMinor,
    this.costs,
    this.boundary,
    this.titles = const <URegionTitle>[],
    this.closedServices,
    this.driving,
  });

  final List<TagRegion> tags;
  final String title;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final CountryCode? country;
  final String? parentId;
  final int? order;
  final double? latitude;
  final double? longitude;
  final CurrencyCode? currency;
  final AreaUnit? areaUnit;
  final double? vatPercent;
  final List<UListingFee>? listingFees;
  final List<UPromotionPrice>? promotionPrices;
  final String? timeZone;
  final int? stayTaxMinor;
  final UPurchaseCosts? costs;
  final List<UGeoPointData>? boundary;
  final List<URegionTitle> titles;
  final List<AutomotiveService>? closedServices;
  final UDrivingGuide? driving;

  factory URegionCreateParams.fromMap(Map<String, dynamic> json) => URegionCreateParams(
    tags: TagRegion.values.fromNumbers(List<int>.from(json["tags"])),
    title: json["title"],
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    parentId: json["parentId"],
    order: json["order"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    areaUnit: json["areaUnit"] == null ? null : AreaUnit.values.fromNumericIdOrThrow(json["areaUnit"]),
    vatPercent: json["vatPercent"] == null ? null : (json["vatPercent"] as num).toDouble(),
    listingFees: json["listingFees"] == null ? null : <UListingFee>[for (final dynamic x in json["listingFees"]) UListingFee.fromMap(x)],
    promotionPrices: json["promotionPrices"] == null ? null : <UPromotionPrice>[for (final dynamic x in json["promotionPrices"]) UPromotionPrice.fromMap(x)],
    timeZone: json["timeZone"],
    stayTaxMinor: json["stayTaxMinor"],
    costs: json["costs"] == null ? null : UPurchaseCosts.fromMap(json["costs"]),
    boundary: json["boundary"] == null ? null : <UGeoPointData>[for (final dynamic x in json["boundary"]) UGeoPointData.fromMap(x)],
    titles: json["titles"] == null ? const <URegionTitle>[] : <URegionTitle>[for (final dynamic x in json["titles"]) URegionTitle.fromMap(x)],
    closedServices: json["closedServices"] == null ? null : AutomotiveService.values.fromNumbers(List<int>.from(json["closedServices"])),
    driving: json["driving"] == null ? null : UDrivingGuide.fromMap(json["driving"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "title": title,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (country != null) "country": country!.number,
    if (parentId != null) "parentId": parentId,
    if (order != null) "order": order,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (currency != null) "currency": currency!.number,
    if (areaUnit != null) "areaUnit": areaUnit!.number,
    if (vatPercent != null) "vatPercent": vatPercent,
    if (listingFees != null) "listingFees": <dynamic>[for (final UListingFee x in listingFees!) x.toMap()],
    if (promotionPrices != null) "promotionPrices": <dynamic>[for (final UPromotionPrice x in promotionPrices!) x.toMap()],
    if (timeZone != null) "timeZone": timeZone,
    if (stayTaxMinor != null) "stayTaxMinor": stayTaxMinor,
    if (costs != null) "costs": costs!.toMap(),
    if (boundary != null) "boundary": <dynamic>[for (final UGeoPointData x in boundary!) x.toMap()],
    "titles": <dynamic>[for (final URegionTitle x in titles) x.toMap()],
    if (closedServices != null) "closedServices": closedServices!.numbers,
    if (driving != null) "driving": driving!.toMap(),
  };
}

class URegionReadParams {
  const URegionReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.country,
    this.parentId,
    this.query,
    this.selectorArgs = const URegionSelectorArgs(),
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagRegion>? tags;
  final List<String> ids;
  final CountryCode? country;
  final String? parentId;
  final String? query;
  final URegionSelectorArgs selectorArgs;

  factory URegionReadParams.fromMap(Map<String, dynamic> json) => URegionReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagRegion.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    parentId: json["parentId"],
    query: json["query"],
    selectorArgs: json["selectorArgs"] == null ? const URegionSelectorArgs() : URegionSelectorArgs.fromMap(json["selectorArgs"]),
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
    if (country != null) "country": country!.number,
    if (parentId != null) "parentId": parentId,
    if (query != null) "query": query,
    "selectorArgs": selectorArgs.toMap(),
  };
}

class URegionUpdateParams {
  const URegionUpdateParams({
    required this.id,
    this.title,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.order,
    this.latitude,
    this.longitude,
    this.currency,
    this.areaUnit,
    this.vatPercent,
    this.listingFees,
    this.promotionPrices,
    this.timeZone,
    this.stayTaxMinor,
    this.costs,
    this.boundary,
    this.titles,
    this.closedServices,
    this.driving,
  });

  final String id;
  final String? title;
  final String? detail1;
  final String? detail2;
  final List<TagRegion>? addTags;
  final List<TagRegion>? removeTags;
  final List<TagRegion>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final int? order;
  final double? latitude;
  final double? longitude;
  final CurrencyCode? currency;
  final AreaUnit? areaUnit;
  final double? vatPercent;
  final List<UListingFee>? listingFees;
  final List<UPromotionPrice>? promotionPrices;
  final String? timeZone;
  final int? stayTaxMinor;
  final UPurchaseCosts? costs;
  final List<UGeoPointData>? boundary;
  final List<URegionTitle>? titles;
  final List<AutomotiveService>? closedServices;
  final UDrivingGuide? driving;

  factory URegionUpdateParams.fromMap(Map<String, dynamic> json) => URegionUpdateParams(
    id: json["id"],
    title: json["title"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagRegion.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagRegion.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagRegion.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    order: json["order"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    areaUnit: json["areaUnit"] == null ? null : AreaUnit.values.fromNumericIdOrThrow(json["areaUnit"]),
    vatPercent: json["vatPercent"] == null ? null : (json["vatPercent"] as num).toDouble(),
    listingFees: json["listingFees"] == null ? null : <UListingFee>[for (final dynamic x in json["listingFees"]) UListingFee.fromMap(x)],
    promotionPrices: json["promotionPrices"] == null ? null : <UPromotionPrice>[for (final dynamic x in json["promotionPrices"]) UPromotionPrice.fromMap(x)],
    timeZone: json["timeZone"],
    stayTaxMinor: json["stayTaxMinor"],
    costs: json["costs"] == null ? null : UPurchaseCosts.fromMap(json["costs"]),
    boundary: json["boundary"] == null ? null : <UGeoPointData>[for (final dynamic x in json["boundary"]) UGeoPointData.fromMap(x)],
    titles: json["titles"] == null ? null : <URegionTitle>[for (final dynamic x in json["titles"]) URegionTitle.fromMap(x)],
    closedServices: json["closedServices"] == null ? null : AutomotiveService.values.fromNumbers(List<int>.from(json["closedServices"])),
    driving: json["driving"] == null ? null : UDrivingGuide.fromMap(json["driving"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (title != null) "title": title,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (addTags != null) "addTags": addTags!.numbers,
    if (removeTags != null) "removeTags": removeTags!.numbers,
    if (tags != null) "tags": tags!.numbers,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (order != null) "order": order,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (currency != null) "currency": currency!.number,
    if (areaUnit != null) "areaUnit": areaUnit!.number,
    if (vatPercent != null) "vatPercent": vatPercent,
    if (listingFees != null) "listingFees": <dynamic>[for (final UListingFee x in listingFees!) x.toMap()],
    if (promotionPrices != null) "promotionPrices": <dynamic>[for (final UPromotionPrice x in promotionPrices!) x.toMap()],
    if (timeZone != null) "timeZone": timeZone,
    if (stayTaxMinor != null) "stayTaxMinor": stayTaxMinor,
    if (costs != null) "costs": costs!.toMap(),
    if (boundary != null) "boundary": <dynamic>[for (final UGeoPointData x in boundary!) x.toMap()],
    if (titles != null) "titles": <dynamic>[for (final URegionTitle x in titles!) x.toMap()],
    if (closedServices != null) "closedServices": closedServices!.numbers,
    if (driving != null) "driving": driving!.toMap(),
  };
}

class ULicenceRule {
  const ULicenceRule({
    required this.country,
    this.rule = LicenceAcceptance.accepted,
    this.days,
  });

  final String country;
  final LicenceAcceptance rule;
  final int? days;

  factory ULicenceRule.fromMap(Map<String, dynamic> json) => ULicenceRule(
    country: json["country"],
    rule: json["rule"] == null ? LicenceAcceptance.accepted : LicenceAcceptance.values.fromNumericIdOrThrow(json["rule"]),
    days: json["days"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "country": country,
    "rule": rule.number,
    if (days != null) "days": days,
  };
}

class UDrivingGuide {
  const UDrivingGuide({
    this.leftHand = false,
    this.cityKmh,
    this.roadKmh,
    this.motorwayKmh,
    this.emergencyPhone,
    this.roadsidePhone,
    this.minAge,
    this.electronicTolls = false,
    this.foreignVehicleDays,
    this.petrolMinor,
    this.dieselMinor,
    this.kwhMinor,
    this.licences = const <ULicenceRule>[],
    this.source,
    this.checkedAt,
  });

  final bool leftHand;
  final int? cityKmh;
  final int? roadKmh;
  final int? motorwayKmh;
  final String? emergencyPhone;
  final String? roadsidePhone;
  final int? minAge;
  final bool electronicTolls;
  final int? foreignVehicleDays;
  final int? petrolMinor;
  final int? dieselMinor;
  final int? kwhMinor;
  final List<ULicenceRule> licences;
  final String? source;
  final DateTime? checkedAt;

  factory UDrivingGuide.fromMap(Map<String, dynamic> json) => UDrivingGuide(
    leftHand: json["leftHand"] ?? false,
    cityKmh: json["cityKmh"],
    roadKmh: json["roadKmh"],
    motorwayKmh: json["motorwayKmh"],
    emergencyPhone: json["emergencyPhone"],
    roadsidePhone: json["roadsidePhone"],
    minAge: json["minAge"],
    electronicTolls: json["electronicTolls"] ?? false,
    foreignVehicleDays: json["foreignVehicleDays"],
    petrolMinor: json["petrolMinor"],
    dieselMinor: json["dieselMinor"],
    kwhMinor: json["kwhMinor"],
    licences: json["licences"] == null ? const <ULicenceRule>[] : <ULicenceRule>[for (final dynamic x in json["licences"]) ULicenceRule.fromMap(x)],
    source: json["source"],
    checkedAt: json["checkedAt"] == null ? null : DateTime.parse(json["checkedAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "leftHand": leftHand,
    if (cityKmh != null) "cityKmh": cityKmh,
    if (roadKmh != null) "roadKmh": roadKmh,
    if (motorwayKmh != null) "motorwayKmh": motorwayKmh,
    if (emergencyPhone != null) "emergencyPhone": emergencyPhone,
    if (roadsidePhone != null) "roadsidePhone": roadsidePhone,
    if (minAge != null) "minAge": minAge,
    "electronicTolls": electronicTolls,
    if (foreignVehicleDays != null) "foreignVehicleDays": foreignVehicleDays,
    if (petrolMinor != null) "petrolMinor": petrolMinor,
    if (dieselMinor != null) "dieselMinor": dieselMinor,
    if (kwhMinor != null) "kwhMinor": kwhMinor,
    "licences": <dynamic>[for (final ULicenceRule x in licences) x.toMap()],
    if (source != null) "source": source,
    if (checkedAt != null) "checkedAt": checkedAt!.toIso8601String(),
  };
}
