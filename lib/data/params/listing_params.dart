part of "../data.dart";

class UListingCreateParams {
  const UListingCreateParams({
    required this.publicId,
    required this.title,
    required this.tags,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.propertyId,
    this.transaction,
    this.amountMinor,
    this.currency,
    this.description = "",
  });

  final String publicId;
  final String title;
  final List<TagListing> tags;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String? propertyId;
  final ListingTransaction? transaction;
  final int? amountMinor;
  final CurrencyCode? currency;
  final String description;

  factory UListingCreateParams.fromMap(Map<String, dynamic> json) => UListingCreateParams(
    publicId: json["publicId"],
    propertyId: json["propertyId"],
    transaction: json["transaction"] == null ? null : ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    amountMinor: json["amountMinor"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    description: json["description"] ?? "",
    title: json["title"],
    tags: List<TagListing>.from(json["tags"].map((dynamic x) => TagListing.values.fromNumericIdOrThrow(x))),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "publicId": publicId,
    "title": title,
    if (propertyId != null) "propertyId": propertyId,
    if (transaction != null) "transaction": transaction?.number,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (currency != null) "currency": currency?.number,
    "description": description,
    "tags": tags.numbers,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
  };
}

class UListingReadParams {
  const UListingReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.ids = const <String>[],
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.publicId,
    this.propertyId,
    this.publishedOnly = false,
    this.selectorArgs = const UListingSelectorArgs(),
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final List<TagListing>? tags;
  final List<String> ids;
  final String? creatorId;
  final TagOrderBy orderBy;
  final String? publicId;
  final String? propertyId;
  final bool publishedOnly;
  final UListingSelectorArgs selectorArgs;

  factory UListingReadParams.fromMap(Map<String, dynamic> json) => UListingReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null
        ? null
        : List<TagListing>.from(json["tags"].map((dynamic x) => TagListing.values.fromNumericIdOrThrow(x))),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    publicId: json["publicId"],
    propertyId: json["propertyId"],
    publishedOnly: json["publishedOnly"] ?? false,
    selectorArgs: json["selectorArgs"] == null ? const UListingSelectorArgs() : UListingSelectorArgs.fromMap(json["selectorArgs"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toIso8601String(),
    if (tags != null) "tags": tags?.numbers,
    "ids": ids,
    if (creatorId != null) "creatorId": creatorId,
    "orderBy": orderBy.number,
    if (publicId != null) "publicId": publicId,
    if (propertyId != null) "propertyId": propertyId,
    "publishedOnly": publishedOnly,
    "selectorArgs": selectorArgs.toMap(),
  };
}

class UListingUpdateParams {
  const UListingUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.tags,
    this.addTags,
    this.removeTags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.title,
    this.propertyId,
    this.transaction,
    this.amountMinor,
    this.currency,
    this.description,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagListing>? tags;
  final List<TagListing>? addTags;
  final List<TagListing>? removeTags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final String? title;
  final String? propertyId;
  final ListingTransaction? transaction;
  final int? amountMinor;
  final CurrencyCode? currency;
  final String? description;

  factory UListingUpdateParams.fromMap(Map<String, dynamic> json) => UListingUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    tags: json["tags"] == null
        ? null
        : List<TagListing>.from(json["tags"].map((dynamic x) => TagListing.values.fromNumericIdOrThrow(x))),
    addTags: json["addTags"] == null
        ? null
        : List<TagListing>.from(json["addTags"].map((dynamic x) => TagListing.values.fromNumericIdOrThrow(x))),
    removeTags: json["removeTags"] == null
        ? null
        : List<TagListing>.from(json["removeTags"].map((dynamic x) => TagListing.values.fromNumericIdOrThrow(x))),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    title: json["title"],
    propertyId: json["propertyId"],
    transaction: json["transaction"] == null ? null : ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    amountMinor: json["amountMinor"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    description: json["description"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (tags != null) "tags": tags?.numbers,
    if (addTags != null) "addTags": addTags?.numbers,
    if (removeTags != null) "removeTags": removeTags?.numbers,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (title != null) "title": title,
    if (propertyId != null) "propertyId": propertyId,
    if (transaction != null) "transaction": transaction?.number,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (currency != null) "currency": currency?.number,
    if (description != null) "description": description,
  };
}
