part of "../data.dart";

class UFollowParams {
  UFollowParams({
    this.creatorId,
    this.productId,
    this.storeId,
    this.notify,
    this.id,
    this.listingId,
    this.search,
    this.material,
    this.title,
    this.alert,
    this.seen,
  });

  factory UFollowParams.fromJson(String str) => UFollowParams.fromMap(json.decode(str));

  factory UFollowParams.fromMap(Map<String, dynamic> json) => UFollowParams(
    creatorId: json["creatorId"],
    productId: json["productId"],
    storeId: json["storeId"],
    notify: json["notify"],
    id: json["id"],
    listingId: json["listingId"],
    search: json["search"] == null ? null : UListingFilter.fromMap(json["search"]),
    material: json["material"] == null ? null : UMaterialWatch.fromMap(json["material"]),
    title: json["title"],
    alert: json["alert"] == null ? null : TagFollow.values.fromNumericIdOrThrow(json["alert"]),
    seen: json["seen"],
  );
  final String? creatorId;
  final String? productId;
  final String? storeId;

  /// For a store or a product: notifications on (the server default) or off.
  final bool? notify;
  final String? id;
  final String? listingId;
  final UListingFilter? search;
  final UMaterialWatch? material;
  final String? title;
  final TagFollow? alert;
  final bool? seen;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creatorId": creatorId,
    "productId": productId,
    "storeId": storeId,
    "notify": notify,
    if (id != null) "id": id,
    if (listingId != null) "listingId": listingId,
    if (search != null) "search": search!.toMap(),
    if (material != null) "material": material!.toMap(),
    if (title != null) "title": title,
    if (alert != null) "alert": alert!.number,
    if (seen != null) "seen": seen,
  };
}

/// The signed-in user's follows and bookmarks; pass [store] or [product] to include them.
class UFollowReadParams {
  UFollowReadParams({this.tags, this.store, this.product, this.listing, this.newCounts = false, this.pageSize = 100, this.pageNumber = 1, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.toCreatedAt, this.automotive});

  factory UFollowReadParams.fromMap(Map<String, dynamic> json) => UFollowReadParams(
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    store: json["store"] == null ? null : UStoreSelectorArgs.fromMap(json["store"]),
    product: json["product"] == null ? null : UProductSelectorArgs.fromMap(json["product"]),
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
    newCounts: json["newCounts"] ?? false,
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    automotive: json["automotive"],
  );

  /// [TagFollow] numbers.
  final List<int>? tags;
  final UStoreSelectorArgs? store;
  final UProductSelectorArgs? product;
  final UListingSelectorArgs? listing;

  /// Adds how many listings each saved search found since it was last seen.
  final bool newCounts;
  final int pageSize;
  final int pageNumber;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;
  final bool? automotive;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags,
    "store": store?.toMap(),
    "product": product?.toMap(),
    "listing": listing?.toMap(),
    "newCounts": newCounts,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
    if (automotive != null) "automotive": automotive,
  }..removeWhere((String _, dynamic v) => v == null);
}

class UMaterialWatch {
  const UMaterialWatch({
    required this.material,
    required this.country,
    required this.currency,
    this.baseline,
  });

  final MaterialKind material;
  final CountryCode country;
  final CurrencyCode currency;
  final double? baseline;

  factory UMaterialWatch.fromMap(Map<String, dynamic> json) => UMaterialWatch(
    material: MaterialKind.values.fromNumericIdOrThrow(json["material"]),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    baseline: json["baseline"] == null ? null : (json["baseline"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "material": material.number,
    "country": country.number,
    "currency": currency.number,
    if (baseline != null) "baseline": baseline,
  };
}
