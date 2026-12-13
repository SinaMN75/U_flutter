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
    jsonData: UBaseJson.fromMap(json["jsonData"]),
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
  final UBaseJson jsonData;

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
  };
}
