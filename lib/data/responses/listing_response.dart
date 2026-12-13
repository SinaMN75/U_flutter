part of "../data.dart";

class UListingResponse {
  const UListingResponse({
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.jsonData,
    required this.adminUserIds,
    required this.publicId,
    required this.title,
    this.creatorId,
    this.creator,
    this.propertyId,
    this.transaction,
    this.amountMinor,
    this.currency,
    this.publishedAt,
    this.property,
    this.media,
  });

  final String id;
  final DateTime createdAt;
  final List<TagListing> tags;
  final UListingJson jsonData;
  final List<String> adminUserIds;
  final String publicId;
  final String title;
  final String? creatorId;
  final UUserResponse? creator;
  final String? propertyId;
  final ListingTransaction? transaction;
  final int? amountMinor;
  final CurrencyCode? currency;
  final DateTime? publishedAt;
  final UPropertyResponse? property;
  final List<UMediaResponse>? media;

  factory UListingResponse.fromMap(Map<String, dynamic> json) => UListingResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: List<TagListing>.from(json["tags"].map((dynamic x) => TagListing.values.fromNumericIdOrThrow(x))),
    jsonData: UListingJson.fromMap(json["jsonData"]),
    adminUserIds: List<String>.from(json["adminUserIds"]),
    publicId: json["publicId"],
    title: json["title"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    propertyId: json["propertyId"],
    transaction: json["transaction"] == null ? null : ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    amountMinor: json["amountMinor"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    publishedAt: json["publishedAt"] == null ? null : DateTime.parse(json["publishedAt"]),
    property: json["property"] == null ? null : UPropertyResponse.fromMap(json["property"]),
    media: json["media"] == null ? null : List<UMediaResponse>.from(json["media"].map((dynamic x) => UMediaResponse.fromMap(x))),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "jsonData": jsonData.toMap(),
    "adminUserIds": adminUserIds,
    "publicId": publicId,
    "title": title,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator?.toMap(),
    if (propertyId != null) "propertyId": propertyId,
    if (transaction != null) "transaction": transaction?.number,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (currency != null) "currency": currency?.number,
    if (publishedAt != null) "publishedAt": publishedAt?.toIso8601String(),
    if (property != null) "property": property?.toMap(),
    if (media != null) "media": media?.map((UMediaResponse item) => item.toMap()).toList(),
  };
}

class UListingJson {
  const UListingJson({required this.detail1, required this.detail2, required this.description});

  final String detail1;
  final String detail2;
  final String description;

  factory UListingJson.fromMap(Map<String, dynamic> json) => UListingJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
    description: json["description"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "description": description,
  };
}
