part of "../data.dart";

class UQuoteRequestJson {
  const UQuoteRequestJson({
    this.detail1 = "",
    this.detail2 = "",
    this.description = "",
    this.items = const <UQuoteItem>[],
    this.toRegionId,
    this.rooms,
    this.fromFloor,
    this.toFloor,
    this.buildingDensityPercent,
    this.buildableAreaM2,
    this.vehicleId,
    this.vehicleTitle,
    this.mileageKm,
  });

  final String detail1;
  final String detail2;
  final String description;
  final List<UQuoteItem> items;
  final String? toRegionId;
  final int? rooms;
  final int? fromFloor;
  final int? toFloor;
  final double? buildingDensityPercent;
  final double? buildableAreaM2;
  final String? vehicleId;
  final String? vehicleTitle;
  final int? mileageKm;

  factory UQuoteRequestJson.fromMap(Map<String, dynamic> json) => UQuoteRequestJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    description: json["description"] ?? "",
    items: json["items"] == null ? const <UQuoteItem>[] : <UQuoteItem>[for (final dynamic x in json["items"]) UQuoteItem.fromMap(x)],
    toRegionId: json["toRegionId"],
    rooms: json["rooms"],
    fromFloor: json["fromFloor"],
    toFloor: json["toFloor"],
    buildingDensityPercent: json["buildingDensityPercent"] == null ? null : (json["buildingDensityPercent"] as num).toDouble(),
    buildableAreaM2: json["buildableAreaM2"] == null ? null : (json["buildableAreaM2"] as num).toDouble(),
    vehicleId: json["vehicleId"],
    vehicleTitle: json["vehicleTitle"],
    mileageKm: json["mileageKm"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "description": description,
    "items": <dynamic>[for (final UQuoteItem x in items) x.toMap()],
    if (toRegionId != null) "toRegionId": toRegionId,
    if (rooms != null) "rooms": rooms,
    if (fromFloor != null) "fromFloor": fromFloor,
    if (toFloor != null) "toFloor": toFloor,
    if (buildingDensityPercent != null) "buildingDensityPercent": buildingDensityPercent,
    if (buildableAreaM2 != null) "buildableAreaM2": buildableAreaM2,
    if (vehicleId != null) "vehicleId": vehicleId,
    if (vehicleTitle != null) "vehicleTitle": vehicleTitle,
    if (mileageKm != null) "mileageKm": mileageKm,
  };
}

class UQuoteJson {
  const UQuoteJson({
    this.detail1 = "",
    this.detail2 = "",
    this.message,
    this.declineReason,
    this.warrantyMonths,
    this.depositPercent,
    this.deliveryFeeMinor,
    this.deliveryAt,
    this.ownerSharePercent,
    this.stages = const <UQuoteStage>[],
    this.payments = const <UQuotePayment>[],
    this.itemPrices = const <int>[],
  });

  final String detail1;
  final String detail2;
  final String? message;
  final String? declineReason;
  final int? warrantyMonths;
  final double? depositPercent;
  final int? deliveryFeeMinor;
  final DateTime? deliveryAt;
  final double? ownerSharePercent;
  final List<UQuoteStage> stages;
  final List<UQuotePayment> payments;
  final List<int> itemPrices;

  factory UQuoteJson.fromMap(Map<String, dynamic> json) => UQuoteJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    message: json["message"],
    declineReason: json["declineReason"],
    warrantyMonths: json["warrantyMonths"],
    depositPercent: json["depositPercent"] == null ? null : (json["depositPercent"] as num).toDouble(),
    deliveryFeeMinor: json["deliveryFeeMinor"],
    deliveryAt: json["deliveryAt"] == null ? null : DateTime.parse(json["deliveryAt"]),
    ownerSharePercent: json["ownerSharePercent"] == null ? null : (json["ownerSharePercent"] as num).toDouble(),
    stages: json["stages"] == null ? const <UQuoteStage>[] : <UQuoteStage>[for (final dynamic x in json["stages"]) UQuoteStage.fromMap(x)],
    payments: json["payments"] == null ? const <UQuotePayment>[] : <UQuotePayment>[for (final dynamic x in json["payments"]) UQuotePayment.fromMap(x)],
    itemPrices: json["itemPrices"] == null ? const <int>[] : List<int>.from(json["itemPrices"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (message != null) "message": message,
    if (declineReason != null) "declineReason": declineReason,
    if (warrantyMonths != null) "warrantyMonths": warrantyMonths,
    if (depositPercent != null) "depositPercent": depositPercent,
    if (deliveryFeeMinor != null) "deliveryFeeMinor": deliveryFeeMinor,
    if (deliveryAt != null) "deliveryAt": deliveryAt!.toIso8601String(),
    if (ownerSharePercent != null) "ownerSharePercent": ownerSharePercent,
    "stages": <dynamic>[for (final UQuoteStage x in stages) x.toMap()],
    "payments": <dynamic>[for (final UQuotePayment x in payments) x.toMap()],
    "itemPrices": itemPrices,
  };
}

class UQuoteRequestResponse {
  const UQuoteRequestResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.country,
    required this.currency,
    required this.category,
    required this.expiresAt,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.regionId,
    this.listingId,
    this.areaM2,
    this.budgetMinor,
    this.startAt,
    this.client,
    this.quotes,
    this.media,
  });

  final UQuoteRequestJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagQuoteRequest> tags;
  final TagCountry country;
  final TagCurrency currency;
  final TagServiceCategory category;
  final DateTime expiresAt;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? regionId;
  final String? listingId;
  final double? areaM2;
  final int? budgetMinor;
  final DateTime? startAt;
  final UUserResponse? client;
  final List<UQuoteResponse>? quotes;
  final List<UMediaResponse>? media;

  factory UQuoteRequestResponse.fromMap(Map<String, dynamic> json) => UQuoteRequestResponse(
    jsonData: UQuoteRequestJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagQuoteRequest.values.fromNumbers(List<int>.from(json["tags"])),
    country: TagCountry.values.fromNumericIdOrThrow(json["country"]),
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    category: TagServiceCategory.values.fromNumericIdOrThrow(json["category"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    regionId: json["regionId"],
    listingId: json["listingId"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    budgetMinor: json["budgetMinor"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    client: json["client"] == null ? null : UUserResponse.fromMap(json["client"]),
    quotes: json["quotes"] == null ? null : <UQuoteResponse>[for (final dynamic x in json["quotes"]) UQuoteResponse.fromMap(x)],
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "country": country.number,
    "currency": currency.number,
    "category": category.number,
    "expiresAt": expiresAt.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (regionId != null) "regionId": regionId,
    if (listingId != null) "listingId": listingId,
    if (areaM2 != null) "areaM2": areaM2,
    if (budgetMinor != null) "budgetMinor": budgetMinor,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (client != null) "client": client!.toMap(),
    if (quotes != null) "quotes": <dynamic>[for (final UQuoteResponse x in quotes!) x.toMap()],
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UQuoteResponse {
  const UQuoteResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.requestId,
    required this.organizationId,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.amountMinor,
    this.days,
    this.startAt,
    this.respondedAt,
    this.organization,
  });

  final UQuoteJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagQuote> tags;
  final String requestId;
  final String organizationId;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? amountMinor;
  final int? days;
  final DateTime? startAt;
  final DateTime? respondedAt;
  final UOrganizationResponse? organization;

  factory UQuoteResponse.fromMap(Map<String, dynamic> json) => UQuoteResponse(
    jsonData: UQuoteJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagQuote.values.fromNumbers(List<int>.from(json["tags"])),
    requestId: json["requestId"],
    organizationId: json["organizationId"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    amountMinor: json["amountMinor"],
    days: json["days"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    respondedAt: json["respondedAt"] == null ? null : DateTime.parse(json["respondedAt"]),
    organization: json["organization"] == null ? null : UOrganizationResponse.fromMap(json["organization"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "requestId": requestId,
    "organizationId": organizationId,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (days != null) "days": days,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (respondedAt != null) "respondedAt": respondedAt!.toIso8601String(),
    if (organization != null) "organization": organization!.toMap(),
  };
}
