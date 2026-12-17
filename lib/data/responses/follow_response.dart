part of "../data.dart";

class UFollowResponse {
  UFollowResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    this.notify = false,
    this.productId,
    this.storeId,
    this.store,
    this.product,
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
    this.listingId,
    this.newCount,
    this.listing,
  });

  factory UFollowResponse.fromMap(Map<String, dynamic> json) => UFollowResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: List<int>.from((json["tags"] as List<dynamic>).map((dynamic x) => x)),
    notify: (json["tags"] as List<dynamic>).contains(TagFollow.notify.number),
    productId: json["productId"],
    storeId: json["storeId"],
    store: json["store"] == null ? null : UStoreResponse.fromMap(json["store"]),
    product: json["product"] == null ? null : UProductResponse.fromMap(json["product"]),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    jsonData: UFollowJson.fromMap(json["jsonData"] ?? <String, dynamic>{}),
    listingId: json["listingId"],
    newCount: json["newCount"],
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
  );

  final String id;
  final DateTime createdAt;
  final List<int> tags;
  final bool notify;
  final String? productId;
  final String? storeId;
  final UStoreResponse? store;
  final UProductResponse? product;
  final List<String> adminUserIds;
  final UUserResponse? creator;
  final String? creatorId;
  final UFollowJson jsonData;
  final String? listingId;
  final int? newCount;
  final UListingResponse? listing;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags,
    "productId": productId,
    "storeId": storeId,
    "store": store?.toMap(),
    "product": product?.toMap(),
    "adminUserIds": adminUserIds,
    "creator": creator?.toMap(),
    "creatorId": creatorId,
    "jsonData": jsonData.toMap(),
    if (listingId != null) "listingId": listingId,
    if (newCount != null) "newCount": newCount,
    if (listing != null) "listing": listing!.toMap(),
  };
}

class UFollowJson {
  UFollowJson({
    this.detail1,
    this.detail2,
    this.title,
    this.search,
    this.seenAt,
    this.amountMinor,
    this.material,
  });

  factory UFollowJson.fromJson(String str) => UFollowJson.fromMap(json.decode(str));

  factory UFollowJson.fromMap(Map<String, dynamic> json) => UFollowJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
    title: json["title"],
    search: json["search"] == null ? null : UListingFilter.fromMap(json["search"]),
    seenAt: json["seenAt"] == null ? null : DateTime.parse(json["seenAt"]),
    amountMinor: json["amountMinor"],
    material: json["material"] == null ? null : UMaterialWatch.fromMap(json["material"]),
  );

  final String? detail1;
  final String? detail2;
  /// The name of a saved search.
  final String? title;
  /// The filter of a saved search.
  final UListingFilter? search;
  /// A saved search: when its owner last looked at its results.
  final DateTime? seenAt;
  /// A saved listing: its price when it was saved.
  final int? amountMinor;
  /// A watched building material.
  final UMaterialWatch? material;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (title != null) "title": title,
    if (search != null) "search": search!.toMap(),
    if (seenAt != null) "seenAt": seenAt!.toIso8601String(),
    if (amountMinor != null) "amountMinor": amountMinor,
    if (material != null) "material": material!.toMap(),
  };
}
