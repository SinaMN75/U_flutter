part of "../data.dart";

class UAssetCreateParams {
  const UAssetCreateParams({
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
    this.listingId,
    this.areaM2,
    this.purchaseMinor,
    this.purchasedAt,
    this.valueMinor,
    this.monthlyRentMinor,
    this.monthlyCostsMinor,
    this.loanBalanceMinor,
    this.note,
  });

  final List<TagAsset> tags;
  final CountryCode country;
  final CurrencyCode currency;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String title;
  final String? regionId;
  final String? listingId;
  final double? areaM2;
  final int? purchaseMinor;
  final DateTime? purchasedAt;
  final int? valueMinor;
  final int? monthlyRentMinor;
  final int? monthlyCostsMinor;
  final int? loanBalanceMinor;
  final String? note;

  factory UAssetCreateParams.fromMap(Map<String, dynamic> json) => UAssetCreateParams(
    tags: TagAsset.values.fromNumbers(List<int>.from(json["tags"])),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    title: json["title"] ?? "",
    regionId: json["regionId"],
    listingId: json["listingId"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    purchaseMinor: json["purchaseMinor"],
    purchasedAt: json["purchasedAt"] == null ? null : DateTime.parse(json["purchasedAt"]),
    valueMinor: json["valueMinor"],
    monthlyRentMinor: json["monthlyRentMinor"],
    monthlyCostsMinor: json["monthlyCostsMinor"],
    loanBalanceMinor: json["loanBalanceMinor"],
    note: json["note"],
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
    if (listingId != null) "listingId": listingId,
    if (areaM2 != null) "areaM2": areaM2,
    if (purchaseMinor != null) "purchaseMinor": purchaseMinor,
    if (purchasedAt != null) "purchasedAt": purchasedAt!.toIso8601String(),
    if (valueMinor != null) "valueMinor": valueMinor,
    if (monthlyRentMinor != null) "monthlyRentMinor": monthlyRentMinor,
    if (monthlyCostsMinor != null) "monthlyCostsMinor": monthlyCostsMinor,
    if (loanBalanceMinor != null) "loanBalanceMinor": loanBalanceMinor,
    if (note != null) "note": note,
  };
}

class UAssetReadParams {
  const UAssetReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagAsset>? tags;
  final List<String> ids;

  factory UAssetReadParams.fromMap(Map<String, dynamic> json) => UAssetReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagAsset.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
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
  };
}

class UAssetUpdateParams {
  const UAssetUpdateParams({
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
    this.areaM2,
    this.purchaseMinor,
    this.purchasedAt,
    this.valueMinor,
    this.monthlyRentMinor,
    this.monthlyCostsMinor,
    this.loanBalanceMinor,
    this.note,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagAsset>? addTags;
  final List<TagAsset>? removeTags;
  final List<TagAsset>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final String? title;
  final String? regionId;
  final double? areaM2;
  final int? purchaseMinor;
  final DateTime? purchasedAt;
  final int? valueMinor;
  final int? monthlyRentMinor;
  final int? monthlyCostsMinor;
  final int? loanBalanceMinor;
  final String? note;

  factory UAssetUpdateParams.fromMap(Map<String, dynamic> json) => UAssetUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagAsset.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagAsset.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagAsset.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    title: json["title"],
    regionId: json["regionId"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    purchaseMinor: json["purchaseMinor"],
    purchasedAt: json["purchasedAt"] == null ? null : DateTime.parse(json["purchasedAt"]),
    valueMinor: json["valueMinor"],
    monthlyRentMinor: json["monthlyRentMinor"],
    monthlyCostsMinor: json["monthlyCostsMinor"],
    loanBalanceMinor: json["loanBalanceMinor"],
    note: json["note"],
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
    if (areaM2 != null) "areaM2": areaM2,
    if (purchaseMinor != null) "purchaseMinor": purchaseMinor,
    if (purchasedAt != null) "purchasedAt": purchasedAt!.toIso8601String(),
    if (valueMinor != null) "valueMinor": valueMinor,
    if (monthlyRentMinor != null) "monthlyRentMinor": monthlyRentMinor,
    if (monthlyCostsMinor != null) "monthlyCostsMinor": monthlyCostsMinor,
    if (loanBalanceMinor != null) "loanBalanceMinor": loanBalanceMinor,
    if (note != null) "note": note,
  };
}
