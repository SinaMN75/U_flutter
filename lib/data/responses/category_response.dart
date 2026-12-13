part of "../data.dart";

class UCategoryResponse {
  UCategoryResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.title,
    required this.order,
    this.color,
    this.storeId,
    this.productCount = 0,
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
  });

  factory UCategoryResponse.fromMap(Map<String, dynamic> json) => UCategoryResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: List<int>.from((json["tags"] as List<dynamic>).map((dynamic x) => x)),
    title: json["title"],
    order: json["order"] ?? 0,
    color: json["color"],
    storeId: json["storeId"],
    productCount: json["productCount"] ?? 0,
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    jsonData: UBaseJson.fromMap(json["jsonData"]),
  );

  final String id;
  final DateTime createdAt;
  final List<int> tags;
  final String title;
  final int order;
  final String? color;
  final String? storeId;
  final int productCount;
  final List<String> adminUserIds;
  final UUserResponse? creator;
  final String? creatorId;
  final UBaseJson jsonData;

  bool get isActive => tags.contains(TagCategory.active.number);

  /// The stored `#RRGGBB` color, if it has one; a malformed value falls back to grey.
  Color? get colorValue => color == null ? null : Color(int.tryParse(color!.replaceFirst("#", "").padLeft(8, "F").substring(0, 8), radix: 16) ?? 0xFF808080);

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags,
    "title": title,
    "order": order,
    "color": color,
    "storeId": storeId,
    "productCount": productCount,
    "adminUserIds": adminUserIds,
    "creator": creator?.toMap(),
    "creatorId": creatorId,
    "jsonData": jsonData.toMap(),
  };
}
