part of "../data.dart";

class UPromotionCreateParams {
  const UPromotionCreateParams({
    required this.tags,
    required this.startsAt,
    required this.endsAt,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.country,
    this.regionIds,
    this.listingId,
    this.organizationId,
    this.title,
    this.subtitle,
    this.buttonText,
    this.link,
    this.mediaIds,
    this.automotive = false,
  });

  final List<TagPromotion> tags;
  final DateTime startsAt;
  final DateTime endsAt;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final CountryCode? country;
  final List<String>? regionIds;
  final String? listingId;
  final String? organizationId;
  final String? title;
  final String? subtitle;
  final String? buttonText;
  final String? link;
  final List<String>? mediaIds;
  final bool automotive;

  factory UPromotionCreateParams.fromMap(Map<String, dynamic> json) => UPromotionCreateParams(
    tags: TagPromotion.values.fromNumbers(List<int>.from(json["tags"])),
    startsAt: DateTime.parse(json["startsAt"]),
    endsAt: DateTime.parse(json["endsAt"]),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    regionIds: json["regionIds"] == null ? null : List<String>.from(json["regionIds"]),
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    title: json["title"],
    subtitle: json["subtitle"],
    buttonText: json["buttonText"],
    link: json["link"],
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    automotive: json["automotive"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "startsAt": startsAt.toIso8601String(),
    "endsAt": endsAt.toIso8601String(),
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (country != null) "country": country!.number,
    if (regionIds != null) "regionIds": regionIds,
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    if (title != null) "title": title,
    if (subtitle != null) "subtitle": subtitle,
    if (buttonText != null) "buttonText": buttonText,
    if (link != null) "link": link,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (automotive) "automotive": automotive,
  };
}

class UPromotionReadParams {
  const UPromotionReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.country,
    this.regionId,
    this.listingId,
    this.organizationId,
    this.manage = false,
    this.selectorArgs = const UPromotionSelectorArgs(),
    this.automotive,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagPromotion>? tags;
  final List<String> ids;
  final CountryCode? country;
  final String? regionId;
  final String? listingId;
  final String? organizationId;
  final bool manage;
  final UPromotionSelectorArgs selectorArgs;
  final bool? automotive;

  factory UPromotionReadParams.fromMap(Map<String, dynamic> json) => UPromotionReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagPromotion.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    regionId: json["regionId"],
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    manage: json["manage"] ?? false,
    selectorArgs: json["selectorArgs"] == null ? const UPromotionSelectorArgs() : UPromotionSelectorArgs.fromMap(json["selectorArgs"]),
    automotive: json["automotive"],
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
    if (country != null) "country": country!.number,
    if (regionId != null) "regionId": regionId,
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    "manage": manage,
    "selectorArgs": selectorArgs.toMap(),
    if (automotive != null) "automotive": automotive,
  };
}

class UPromotionUpdateParams {
  const UPromotionUpdateParams({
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
    this.subtitle,
    this.buttonText,
    this.link,
    this.mediaIds,
    this.reviewNote,
    this.status,
    this.click = false,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagPromotion>? addTags;
  final List<TagPromotion>? removeTags;
  final List<TagPromotion>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final String? title;
  final String? subtitle;
  final String? buttonText;
  final String? link;
  final List<String>? mediaIds;
  final String? reviewNote;
  final TagPromotion? status;
  final bool click;

  factory UPromotionUpdateParams.fromMap(Map<String, dynamic> json) => UPromotionUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagPromotion.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagPromotion.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagPromotion.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    title: json["title"],
    subtitle: json["subtitle"],
    buttonText: json["buttonText"],
    link: json["link"],
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    reviewNote: json["reviewNote"],
    status: json["status"] == null ? null : TagPromotion.values.fromNumericIdOrThrow(json["status"]),
    click: json["click"] ?? false,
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
    if (subtitle != null) "subtitle": subtitle,
    if (buttonText != null) "buttonText": buttonText,
    if (link != null) "link": link,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (reviewNote != null) "reviewNote": reviewNote,
    if (status != null) "status": status!.number,
    "click": click,
  };
}
