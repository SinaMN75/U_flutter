part of "../data.dart";

class UFollowParams {
  UFollowParams({
    this.creatorId,
    this.productId,
    this.storeId,
    this.notify,
  });

  factory UFollowParams.fromJson(String str) => UFollowParams.fromMap(json.decode(str));

  factory UFollowParams.fromMap(Map<String, dynamic> json) => UFollowParams(
    creatorId: json["creatorId"],
    productId: json["productId"],
    storeId: json["storeId"],
    notify: json["notify"],
  );
  final String? creatorId;
  final String? productId;
  final String? storeId;

  /// For a store or a product: notifications on (the server default) or off.
  final bool? notify;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creatorId": creatorId,
    "productId": productId,
    "storeId": storeId,
    "notify": notify,
  };
}

/// The signed-in user's follows and bookmarks; pass [store] or [product] to include them.
class UFollowReadParams {
  UFollowReadParams({this.tags, this.store, this.product, this.pageSize = 100, this.pageNumber = 1, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.toCreatedAt});

  factory UFollowReadParams.fromMap(Map<String, dynamic> json) => UFollowReadParams(
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    store: json["store"] == null ? null : UStoreSelectorArgs.fromMap(json["store"]),
    product: json["product"] == null ? null : UProductSelectorArgs.fromMap(json["product"]),
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  /// [TagFollow] numbers.
  final List<int>? tags;
  final UStoreSelectorArgs? store;
  final UProductSelectorArgs? product;
  final int pageSize;
  final int pageNumber;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags,
    "store": store?.toMap(),
    "product": product?.toMap(),
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}
