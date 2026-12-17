part of "../data.dart";

class UPromotionJson {
  const UPromotionJson({
    this.detail1 = "",
    this.detail2 = "",
    this.title,
    this.subtitle,
    this.buttonText,
    this.link,
    this.payment,
    this.refunded,
    this.reviewNote,
  });

  final String detail1;
  final String detail2;
  final String? title;
  final String? subtitle;
  final String? buttonText;
  final String? link;
  final UWalletPayment? payment;
  final double? refunded;
  final String? reviewNote;

  factory UPromotionJson.fromMap(Map<String, dynamic> json) => UPromotionJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    title: json["title"],
    subtitle: json["subtitle"],
    buttonText: json["buttonText"],
    link: json["link"],
    payment: json["payment"] == null ? null : UWalletPayment.fromMap(json["payment"]),
    refunded: json["refunded"] == null ? null : (json["refunded"] as num).toDouble(),
    reviewNote: json["reviewNote"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (title != null) "title": title,
    if (subtitle != null) "subtitle": subtitle,
    if (buttonText != null) "buttonText": buttonText,
    if (link != null) "link": link,
    if (payment != null) "payment": payment!.toMap(),
    if (refunded != null) "refunded": refunded,
    if (reviewNote != null) "reviewNote": reviewNote,
  };
}

class UPromotionResponse {
  const UPromotionResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.startsAt,
    required this.endsAt,
    required this.country,
    required this.advertiser,
    required this.regionIds,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.listingId,
    this.organizationId,
    this.impressions,
    this.clicks,
    this.listing,
    this.media,
  });

  final UPromotionJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagPromotion> tags;
  final DateTime startsAt;
  final DateTime endsAt;
  final CountryCode country;
  final String advertiser;
  final List<String> regionIds;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? listingId;
  final String? organizationId;
  final int? impressions;
  final int? clicks;
  final UListingResponse? listing;
  final List<UMediaResponse>? media;

  factory UPromotionResponse.fromMap(Map<String, dynamic> json) => UPromotionResponse(
    jsonData: UPromotionJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagPromotion.values.fromNumbers(List<int>.from(json["tags"])),
    startsAt: DateTime.parse(json["startsAt"]),
    endsAt: DateTime.parse(json["endsAt"]),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    advertiser: json["advertiser"],
    regionIds: List<String>.from(json["regionIds"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    impressions: json["impressions"],
    clicks: json["clicks"],
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "startsAt": startsAt.toIso8601String(),
    "endsAt": endsAt.toIso8601String(),
    "country": country.number,
    "advertiser": advertiser,
    "regionIds": regionIds,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    if (impressions != null) "impressions": impressions,
    if (clicks != null) "clicks": clicks,
    if (listing != null) "listing": listing!.toMap(),
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}
