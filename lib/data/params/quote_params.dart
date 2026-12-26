part of "../data.dart";

class UQuoteItem {
  const UQuoteItem({
    this.title = "",
    this.material,
    this.unit,
    this.quantity = 1.0,
    this.unitPriceMinor,
    this.productId,
  });

  final String title;
  final MaterialKind? material;
  final TagProduct? unit;
  final double quantity;
  final int? unitPriceMinor;
  final String? productId;

  factory UQuoteItem.fromMap(Map<String, dynamic> json) => UQuoteItem(
    title: json["title"] ?? "",
    material: json["material"] == null ? null : MaterialKind.values.fromNumericIdOrThrow(json["material"]),
    unit: json["unit"] == null ? null : TagProduct.values.fromNumericIdOrThrow(json["unit"]),
    quantity: json["quantity"] == null ? 1.0 : (json["quantity"] as num).toDouble(),
    unitPriceMinor: json["unitPriceMinor"],
    productId: json["productId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    if (material != null) "material": material!.number,
    if (unit != null) "unit": unit!.number,
    "quantity": quantity,
    if (unitPriceMinor != null) "unitPriceMinor": unitPriceMinor,
    if (productId != null) "productId": productId,
  };
}

class UQuoteStage {
  const UQuoteStage({
    this.title = "",
    this.days = 1,
  });

  final String title;
  final int days;

  factory UQuoteStage.fromMap(Map<String, dynamic> json) => UQuoteStage(
    title: json["title"] ?? "",
    days: json["days"] ?? 1,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "days": days,
  };
}

class UQuotePayment {
  const UQuotePayment({
    this.title = "",
    this.percent = 0.0,
  });

  final String title;
  final double percent;

  factory UQuotePayment.fromMap(Map<String, dynamic> json) => UQuotePayment(
    title: json["title"] ?? "",
    percent: json["percent"] == null ? 0.0 : (json["percent"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "percent": percent,
  };
}

class UQuoteCreateParams {
  const UQuoteCreateParams({
    required this.tags,
    required this.country,
    required this.currency,
    required this.category,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.description = "",
    this.regionId,
    this.listingId,
    this.areaM2,
    this.budgetMinor,
    this.startAt,
    this.days = 14,
    this.items,
    this.toRegionId,
    this.rooms,
    this.fromFloor,
    this.toFloor,
    this.buildingDensityPercent,
    this.buildableAreaM2,
    this.organizationIds,
    this.mediaIds,
    this.vehicleId,
    this.vehicleTitle,
    this.mileageKm,
  });

  final List<TagQuoteRequest> tags;
  final CountryCode country;
  final CurrencyCode currency;
  final ServiceCategory category;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String description;
  final String? regionId;
  final String? listingId;
  final double? areaM2;
  final int? budgetMinor;
  final DateTime? startAt;
  final int days;
  final List<UQuoteItem>? items;
  final String? toRegionId;
  final int? rooms;
  final int? fromFloor;
  final int? toFloor;
  final double? buildingDensityPercent;
  final double? buildableAreaM2;
  final List<String>? organizationIds;
  final List<String>? mediaIds;
  final String? vehicleId;
  final String? vehicleTitle;
  final int? mileageKm;

  factory UQuoteCreateParams.fromMap(Map<String, dynamic> json) => UQuoteCreateParams(
    tags: TagQuoteRequest.values.fromNumbers(List<int>.from(json["tags"])),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    category: ServiceCategory.values.fromNumericIdOrThrow(json["category"]),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    description: json["description"] ?? "",
    regionId: json["regionId"],
    listingId: json["listingId"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    budgetMinor: json["budgetMinor"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    days: json["days"] ?? 14,
    items: json["items"] == null ? null : <UQuoteItem>[for (final dynamic x in json["items"]) UQuoteItem.fromMap(x)],
    toRegionId: json["toRegionId"],
    rooms: json["rooms"],
    fromFloor: json["fromFloor"],
    toFloor: json["toFloor"],
    buildingDensityPercent: json["buildingDensityPercent"] == null ? null : (json["buildingDensityPercent"] as num).toDouble(),
    buildableAreaM2: json["buildableAreaM2"] == null ? null : (json["buildableAreaM2"] as num).toDouble(),
    organizationIds: json["organizationIds"] == null ? null : List<String>.from(json["organizationIds"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    vehicleId: json["vehicleId"],
    vehicleTitle: json["vehicleTitle"],
    mileageKm: json["mileageKm"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "country": country.number,
    "currency": currency.number,
    "category": category.number,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    "description": description,
    if (regionId != null) "regionId": regionId,
    if (listingId != null) "listingId": listingId,
    if (areaM2 != null) "areaM2": areaM2,
    if (budgetMinor != null) "budgetMinor": budgetMinor,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    "days": days,
    if (items != null) "items": <dynamic>[for (final UQuoteItem x in items!) x.toMap()],
    if (toRegionId != null) "toRegionId": toRegionId,
    if (rooms != null) "rooms": rooms,
    if (fromFloor != null) "fromFloor": fromFloor,
    if (toFloor != null) "toFloor": toFloor,
    if (buildingDensityPercent != null) "buildingDensityPercent": buildingDensityPercent,
    if (buildableAreaM2 != null) "buildableAreaM2": buildableAreaM2,
    if (organizationIds != null) "organizationIds": organizationIds,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (vehicleId != null) "vehicleId": vehicleId,
    if (vehicleTitle != null) "vehicleTitle": vehicleTitle,
    if (mileageKm != null) "mileageKm": mileageKm,
  };
}

class UQuoteReadParams {
  const UQuoteReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.received = false,
    this.organizationId,
    this.selectorArgs = const UQuoteSelectorArgs(),
    this.automotive,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagQuoteRequest>? tags;
  final List<String> ids;
  final bool received;
  final String? organizationId;
  final UQuoteSelectorArgs selectorArgs;
  final bool? automotive;

  factory UQuoteReadParams.fromMap(Map<String, dynamic> json) => UQuoteReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagQuoteRequest.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    received: json["received"] ?? false,
    organizationId: json["organizationId"],
    selectorArgs: json["selectorArgs"] == null ? const UQuoteSelectorArgs() : UQuoteSelectorArgs.fromMap(json["selectorArgs"]),
    automotive: json["automotive"],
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
    "received": received,
    if (organizationId != null) "organizationId": organizationId,
    "selectorArgs": selectorArgs.toMap(),
    if (automotive != null) "automotive": automotive,
  };
}

class UQuoteUpdateParams {
  const UQuoteUpdateParams({
    required this.id,
    this.status,
    this.acceptQuoteId,
    this.addOrganizationIds,
    this.answer,
  });

  final String id;
  final TagQuoteRequest? status;
  final String? acceptQuoteId;
  final List<String>? addOrganizationIds;
  final UQuoteAnswerParams? answer;

  factory UQuoteUpdateParams.fromMap(Map<String, dynamic> json) => UQuoteUpdateParams(
    id: json["id"],
    status: json["status"] == null ? null : TagQuoteRequest.values.fromNumericIdOrThrow(json["status"]),
    acceptQuoteId: json["acceptQuoteId"],
    addOrganizationIds: json["addOrganizationIds"] == null ? null : List<String>.from(json["addOrganizationIds"]),
    answer: json["answer"] == null ? null : UQuoteAnswerParams.fromMap(json["answer"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (status != null) "status": status!.number,
    if (acceptQuoteId != null) "acceptQuoteId": acceptQuoteId,
    if (addOrganizationIds != null) "addOrganizationIds": addOrganizationIds,
    if (answer != null) "answer": answer!.toMap(),
  };
}

class UQuoteAnswerParams {
  const UQuoteAnswerParams({
    required this.organizationId,
    required this.status,
    this.amountMinor,
    this.days,
    this.startAt,
    this.message,
    this.declineReason,
    this.warrantyMonths,
    this.depositPercent,
    this.deliveryFeeMinor,
    this.deliveryAt,
    this.ownerSharePercent,
    this.options,
    this.stages,
    this.payments,
    this.itemPrices,
  });

  final String organizationId;
  final TagQuote status;
  final int? amountMinor;
  final int? days;
  final DateTime? startAt;
  final String? message;
  final String? declineReason;
  final int? warrantyMonths;
  final double? depositPercent;
  final int? deliveryFeeMinor;
  final DateTime? deliveryAt;
  final double? ownerSharePercent;
  final List<TagQuote>? options;
  final List<UQuoteStage>? stages;
  final List<UQuotePayment>? payments;
  final List<int>? itemPrices;

  factory UQuoteAnswerParams.fromMap(Map<String, dynamic> json) => UQuoteAnswerParams(
    organizationId: json["organizationId"],
    status: TagQuote.values.fromNumericIdOrThrow(json["status"]),
    amountMinor: json["amountMinor"],
    days: json["days"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    message: json["message"],
    declineReason: json["declineReason"],
    warrantyMonths: json["warrantyMonths"],
    depositPercent: json["depositPercent"] == null ? null : (json["depositPercent"] as num).toDouble(),
    deliveryFeeMinor: json["deliveryFeeMinor"],
    deliveryAt: json["deliveryAt"] == null ? null : DateTime.parse(json["deliveryAt"]),
    ownerSharePercent: json["ownerSharePercent"] == null ? null : (json["ownerSharePercent"] as num).toDouble(),
    options: json["options"] == null ? null : TagQuote.values.fromNumbers(List<int>.from(json["options"])),
    stages: json["stages"] == null ? null : <UQuoteStage>[for (final dynamic x in json["stages"]) UQuoteStage.fromMap(x)],
    payments: json["payments"] == null ? null : <UQuotePayment>[for (final dynamic x in json["payments"]) UQuotePayment.fromMap(x)],
    itemPrices: json["itemPrices"] == null ? null : List<int>.from(json["itemPrices"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "status": status.number,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (days != null) "days": days,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (message != null) "message": message,
    if (declineReason != null) "declineReason": declineReason,
    if (warrantyMonths != null) "warrantyMonths": warrantyMonths,
    if (depositPercent != null) "depositPercent": depositPercent,
    if (deliveryFeeMinor != null) "deliveryFeeMinor": deliveryFeeMinor,
    if (deliveryAt != null) "deliveryAt": deliveryAt!.toIso8601String(),
    if (ownerSharePercent != null) "ownerSharePercent": ownerSharePercent,
    if (options != null) "options": options!.numbers,
    if (stages != null) "stages": <dynamic>[for (final UQuoteStage x in stages!) x.toMap()],
    if (payments != null) "payments": <dynamic>[for (final UQuotePayment x in payments!) x.toMap()],
    if (itemPrices != null) "itemPrices": itemPrices,
  };
}
