part of "../data.dart";

class UAssetJson {
  const UAssetJson({
    this.detail1 = "",
    this.detail2 = "",
    this.monthlyRentMinor,
    this.monthlyCostsMinor,
    this.loanBalanceMinor,
    this.note,
    this.history = const <UAssetValue>[],
  });

  final String detail1;
  final String detail2;
  final int? monthlyRentMinor;
  final int? monthlyCostsMinor;
  final int? loanBalanceMinor;
  final String? note;
  final List<UAssetValue> history;

  factory UAssetJson.fromMap(Map<String, dynamic> json) => UAssetJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    monthlyRentMinor: json["monthlyRentMinor"],
    monthlyCostsMinor: json["monthlyCostsMinor"],
    loanBalanceMinor: json["loanBalanceMinor"],
    note: json["note"],
    history: json["history"] == null ? const <UAssetValue>[] : <UAssetValue>[for (final dynamic x in json["history"]) UAssetValue.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (monthlyRentMinor != null) "monthlyRentMinor": monthlyRentMinor,
    if (monthlyCostsMinor != null) "monthlyCostsMinor": monthlyCostsMinor,
    if (loanBalanceMinor != null) "loanBalanceMinor": loanBalanceMinor,
    if (note != null) "note": note,
    "history": <dynamic>[for (final UAssetValue x in history) x.toMap()],
  };
}

class UAssetValue {
  const UAssetValue({
    required this.month,
    required this.valueMinor,
    this.estimated = false,
  });

  final DateTime month;
  final int valueMinor;
  final bool estimated;

  factory UAssetValue.fromMap(Map<String, dynamic> json) => UAssetValue(
    month: DateTime.parse(json["month"]),
    valueMinor: json["valueMinor"],
    estimated: json["estimated"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "month": month.toIso8601String(),
    "valueMinor": valueMinor,
    "estimated": estimated,
  };
}

class UAssetResponse {
  const UAssetResponse({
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
    this.listingId,
    this.areaM2,
    this.purchaseMinor,
    this.purchasedAt,
    this.valueMinor,
    this.valuedAt,
  });

  final UAssetJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagAsset> tags;
  final String title;
  final CountryCode country;
  final CurrencyCode currency;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? regionId;
  final String? listingId;
  final double? areaM2;
  final int? purchaseMinor;
  final DateTime? purchasedAt;
  final int? valueMinor;
  final DateTime? valuedAt;

  factory UAssetResponse.fromMap(Map<String, dynamic> json) => UAssetResponse(
    jsonData: UAssetJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagAsset.values.fromNumbers(List<int>.from(json["tags"])),
    title: json["title"],
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    regionId: json["regionId"],
    listingId: json["listingId"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    purchaseMinor: json["purchaseMinor"],
    purchasedAt: json["purchasedAt"] == null ? null : DateTime.parse(json["purchasedAt"]),
    valueMinor: json["valueMinor"],
    valuedAt: json["valuedAt"] == null ? null : DateTime.parse(json["valuedAt"]),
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
    if (listingId != null) "listingId": listingId,
    if (areaM2 != null) "areaM2": areaM2,
    if (purchaseMinor != null) "purchaseMinor": purchaseMinor,
    if (purchasedAt != null) "purchasedAt": purchasedAt!.toIso8601String(),
    if (valueMinor != null) "valueMinor": valueMinor,
    if (valuedAt != null) "valuedAt": valuedAt!.toIso8601String(),
  };
}
