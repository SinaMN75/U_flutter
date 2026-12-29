part of "../data.dart";

class UStoreCreateParams {
  UStoreCreateParams({
    required this.title,
    required this.storeTypeId,
    this.tags = const <int>[],
    this.organizationId,
    this.description,
    this.address,
    this.phoneNumber,
    this.latitude,
    this.longitude,
    this.workingHours,
    this.closedUntil,
    this.cardNumber,
    this.iBan,
    this.accountOwner,
    this.links,
    this.adminUserIds,
    this.creatorId,
    this.detail1,
    this.detail2,
    this.id,
  });

  factory UStoreCreateParams.fromMap(Map<String, dynamic> json) => UStoreCreateParams(
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]),
    title: json["title"],
    storeTypeId: json["storeTypeId"],
    organizationId: json["organizationId"],
    description: json["description"],
    address: json["address"],
    phoneNumber: json["phoneNumber"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    workingHours: json["workingHours"] == null ? null : List<UStoreWorkingDay>.from(json["workingHours"].map((dynamic x) => UStoreWorkingDay.fromMap(x))),
    closedUntil: json["closedUntil"] == null ? null : DateTime.parse(json["closedUntil"]),
    cardNumber: json["cardNumber"],
    iBan: json["iBan"],
    accountOwner: json["accountOwner"],
    links: json["links"] == null ? null : List<UWebLink>.from(json["links"].map((dynamic x) => UWebLink.fromMap(x))),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final List<int> tags;
  final String title;
  final String storeTypeId;
  final String? organizationId;
  final String? description;
  final String? address;
  final String? phoneNumber;
  final double? latitude;
  final double? longitude;
  final List<UStoreWorkingDay>? workingHours;
  final DateTime? closedUntil;
  final String? cardNumber;
  final String? iBan;
  final String? accountOwner;
  final List<UWebLink>? links;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags,
    "title": title,
    "storeTypeId": storeTypeId,
    "organizationId": organizationId,
    "description": description,
    "address": address,
    "phoneNumber": phoneNumber,
    "latitude": latitude,
    "longitude": longitude,
    "workingHours": workingHours?.map((UStoreWorkingDay x) => x.toMap()).toList(),
    "closedUntil": closedUntil?.toUtc().toIso8601String(),
    "cardNumber": cardNumber,
    "iBan": iBan,
    "accountOwner": accountOwner,
    "links": links?.map((UWebLink x) => x.toMap()).toList(),
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class UStoreUpdateParams {
  UStoreUpdateParams({
    required this.id,
    this.title,
    this.storeTypeId,
    this.description,
    this.address,
    this.phoneNumber,
    this.latitude,
    this.longitude,
    this.workingHours,
    this.closedUntil,
    this.cardNumber,
    this.iBan,
    this.accountOwner,
    this.links,
    this.poster,
    this.addTags,
    this.removeTags,
    this.addAdminUserIds,
    this.adminUserIds,
    this.detail1,
    this.detail2,
    this.removeAdminUserIds,
    this.tags,
    this.ordering,
    this.reviewMessage,
    this.status,
  });

  factory UStoreUpdateParams.fromMap(Map<String, dynamic> json) => UStoreUpdateParams(
    status: json["status"] == null ? null : TagStore.values.fromNumericIdOrThrow(json["status"]),
    reviewMessage: json["reviewMessage"],
    id: json["id"],
    title: json["title"],
    storeTypeId: json["storeTypeId"],
    description: json["description"],
    address: json["address"],
    phoneNumber: json["phoneNumber"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    workingHours: json["workingHours"] == null ? null : List<UStoreWorkingDay>.from(json["workingHours"].map((dynamic x) => UStoreWorkingDay.fromMap(x))),
    closedUntil: json["closedUntil"] == null ? null : DateTime.parse(json["closedUntil"]),
    cardNumber: json["cardNumber"],
    iBan: json["iBan"],
    accountOwner: json["accountOwner"],
    links: json["links"] == null ? null : List<UWebLink>.from(json["links"].map((dynamic x) => UWebLink.fromMap(x))),
    poster: json["poster"] == null ? null : UStorePoster.fromMap(json["poster"]),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail1: json["detail1"],
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    ordering: json["ordering"] == null ? null : UStoreOrdering.fromMap(json["ordering"]),
  );

  /// Alone, by a reviewer: [TagStore.approved], [TagStore.rejected] with a [reviewMessage], or [TagStore.blocked].
  final TagStore? status;

  final String? reviewMessage;
  final String id;
  final UStorePoster? poster;
  final String? title;
  final String? storeTypeId;
  final String? description;
  final String? address;
  final String? phoneNumber;
  final double? latitude;
  final double? longitude;
  final List<UStoreWorkingDay>? workingHours;
  final DateTime? closedUntil;
  final String? cardNumber;
  final String? iBan;
  final String? accountOwner;
  final List<UWebLink>? links;
  final List<int>? addTags;
  final List<int>? removeTags;
  final List<String>? addAdminUserIds;
  final List<String>? adminUserIds;
  final String? detail1;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final List<int>? tags;
  final UStoreOrdering? ordering;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (status != null) "status": status?.number,
    if (reviewMessage != null) "reviewMessage": reviewMessage,
    "id": id,
    "title": title,
    "storeTypeId": storeTypeId,
    "description": description,
    "address": address,
    "phoneNumber": phoneNumber,
    "latitude": latitude,
    "longitude": longitude,
    "workingHours": workingHours?.map((UStoreWorkingDay x) => x.toMap()).toList(),
    "closedUntil": closedUntil?.toUtc().toIso8601String(),
    "cardNumber": cardNumber,
    "iBan": iBan,
    "accountOwner": accountOwner,
    "links": links?.map((UWebLink x) => x.toMap()).toList(),
    "poster": poster?.toMap(),
    "addTags": addTags,
    "removeTags": removeTags,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (tags != null) "tags": tags,
    if (ordering != null) "ordering": ordering!.toMap(),
  };
}

class UStoreReadParams {
  UStoreReadParams({
    this.manage,
    this.title,
    this.storeTypeId,
    this.organizationId,
    this.tags,
    this.ids,
    this.pageSize,
    this.pageNumber,
    this.selectorArgs,
    this.creatorId,
    this.fromCreatedAt,
    this.orderBy,
    this.toCreatedAt,
  });

  factory UStoreReadParams.fromMap(Map<String, dynamic> json) => UStoreReadParams(
    manage: json["manage"],
    title: json["title"],
    storeTypeId: json["storeTypeId"],
    organizationId: json["organizationId"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    selectorArgs: json["selectorArgs"] == null ? null : UStoreSelectorArgs.fromMap(json["selectorArgs"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final bool? manage;
  final String? title;
  final String? storeTypeId;
  final String? organizationId;
  final List<int>? tags;
  final List<String>? ids;
  final int? pageSize;
  final int? pageNumber;
  final UStoreSelectorArgs? selectorArgs;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "manage": manage ?? false,
    "title": title,
    "storeTypeId": storeTypeId,
    "organizationId": organizationId,
    "tags": tags,
    "ids": ids ?? <String>[],
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "selectorArgs": selectorArgs?.toMap(),
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}

/// Filters shared by the public store and product searches.
class UPlaceSearchParams {
  UPlaceSearchParams({
    this.query,
    this.storeTypeIds = const <String>[],
    this.latitude,
    this.longitude,
    this.maxDistanceKm,
    this.openNow = false,
    int? utcOffsetMinutes,
    this.sort = TagSearchSort.nearest,
    this.pageSize = 20,
    this.pageNumber = 1,
    this.automotive,
    this.materials,
  }) : utcOffsetMinutes = utcOffsetMinutes ?? DateTime.now().timeZoneOffset.inMinutes;

  factory UPlaceSearchParams.fromMap(Map<String, dynamic> json) => UPlaceSearchParams(
    query: json["query"],
    storeTypeIds: json["storeTypeIds"] == null ? <String>[] : List<String>.from(json["storeTypeIds"]),
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    maxDistanceKm: json["maxDistanceKm"] == null ? null : (json["maxDistanceKm"] as num).toDouble(),
    openNow: json["openNow"] ?? false,
    utcOffsetMinutes: json["utcOffsetMinutes"],
    sort: json["sort"] == null ? TagSearchSort.nearest : TagSearchSort.values.fromNumericIdOrThrow(json["sort"]),
    pageSize: json["pageSize"] ?? 20,
    pageNumber: json["pageNumber"] ?? 1,
    automotive: json["automotive"],
    materials: json["materials"],
  );

  final String? query;
  final List<String> storeTypeIds;
  final double? latitude;
  final double? longitude;
  final double? maxDistanceKm;

  /// Only places open now, in the caller's time zone.
  final bool openNow;
  final int utcOffsetMinutes;
  final TagSearchSort sort;
  final int pageSize;
  final int pageNumber;

  /// Only the stores of vehicle businesses, like a parts seller or a garage; false leaves them out, and null keeps every store.
  final bool? automotive;

  /// Only the stores that sell building materials; false leaves them out, and null keeps every store.
  final bool? materials;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "query": query,
    "storeTypeIds": storeTypeIds,
    "latitude": latitude,
    "longitude": longitude,
    "maxDistanceKm": maxDistanceKm,
    "openNow": openNow,
    "utcOffsetMinutes": utcOffsetMinutes,
    "sort": sort.number,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "automotive": automotive,
    "materials": materials,
  }..removeWhere((String _, dynamic v) => v == null);
}

class UStoreExploreParams extends UPlaceSearchParams {
  UStoreExploreParams({
    super.query,
    super.storeTypeIds,
    super.latitude,
    super.longitude,
    super.maxDistanceKm,
    super.openNow,
    super.utcOffsetMinutes,
    super.sort,
    super.pageSize,
    super.pageNumber,
    super.automotive,
    super.materials,
    this.selectorArgs,
  });

  factory UStoreExploreParams.fromMap(Map<String, dynamic> json) {
    final UPlaceSearchParams p = UPlaceSearchParams.fromMap(json);
    return UStoreExploreParams(
      query: p.query,
      storeTypeIds: p.storeTypeIds,
      latitude: p.latitude,
      longitude: p.longitude,
      maxDistanceKm: p.maxDistanceKm,
      openNow: p.openNow,
      utcOffsetMinutes: p.utcOffsetMinutes,
      sort: p.sort,
      pageSize: p.pageSize,
      pageNumber: p.pageNumber,
      automotive: p.automotive,
      materials: p.materials,
      selectorArgs: json["selectorArgs"] == null ? null : UStoreSelectorArgs.fromMap(json["selectorArgs"]),
    );
  }

  final UStoreSelectorArgs? selectorArgs;

  @override
  Map<String, dynamic> toMap() => <String, dynamic>{...super.toMap(), "selectorArgs": selectorArgs?.toMap()}..removeWhere((String _, dynamic v) => v == null);
}

class UProductSearchParams extends UPlaceSearchParams {
  UProductSearchParams({
    super.query,
    super.storeTypeIds,
    super.latitude,
    super.longitude,
    super.maxDistanceKm,
    super.openNow,
    super.utcOffsetMinutes,
    super.sort,
    super.pageSize,
    super.pageNumber,
    super.automotive,
    super.materials,
    this.minPrice,
    this.maxPrice,
    this.inStock = false,
    this.hasModel = false,
    this.selectorArgs,
    this.fits,
  });

  factory UProductSearchParams.fromMap(Map<String, dynamic> json) {
    final UPlaceSearchParams p = UPlaceSearchParams.fromMap(json);
    return UProductSearchParams(
      query: p.query,
      storeTypeIds: p.storeTypeIds,
      latitude: p.latitude,
      longitude: p.longitude,
      maxDistanceKm: p.maxDistanceKm,
      openNow: p.openNow,
      utcOffsetMinutes: p.utcOffsetMinutes,
      sort: p.sort,
      pageSize: p.pageSize,
      pageNumber: p.pageNumber,
      automotive: p.automotive,
      materials: p.materials,
      minPrice: json["minPrice"],
      maxPrice: json["maxPrice"],
      inStock: json["inStock"] ?? false,
      hasModel: json["hasModel"] ?? false,
      selectorArgs: json["selectorArgs"] == null ? null : UProductSelectorArgs.fromMap(json["selectorArgs"]),
      fits: json["fits"] == null ? null : UProductFitment.fromMap(json["fits"]),
    );
  }

  final num? minPrice;
  final num? maxPrice;
  final bool inStock;

  /// Only products with a 3D model, which can be shown in AR.
  final bool hasModel;
  final UProductSelectorArgs? selectorArgs;

  /// Only parts known to fit this vehicle; its year goes in `fromYear`.
  final UProductFitment? fits;

  @override
  Map<String, dynamic> toMap() => <String, dynamic>{
    ...super.toMap(),
    "minPrice": minPrice,
    "maxPrice": maxPrice,
    "inStock": inStock,
    "hasModel": hasModel,
    "selectorArgs": selectorArgs?.toMap(),
    if (fits != null) "fits": fits!.toMap(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UStoreCodeParams {
  UStoreCodeParams({required this.code, this.scanned = false, this.skipView = false, this.selectorArgs});

  factory UStoreCodeParams.fromMap(Map<String, dynamic> json) => UStoreCodeParams(
    code: json["code"],
    scanned: json["scanned"] ?? false,
    skipView: json["skipView"] ?? false,
    selectorArgs: json["selectorArgs"] == null ? null : UStoreSelectorArgs.fromMap(json["selectorArgs"]),
  );

  final String code;

  /// This read comes from a scanned QR, so the server counts a scan and not a page view.
  final bool scanned;

  /// The scan that led here was already counted, so the server does not count a page view.
  final bool skipView;
  final UStoreSelectorArgs? selectorArgs;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "code": code,
    "scanned": scanned,
    "skipView": skipView,
    "selectorArgs": selectorArgs?.toMap(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UStoreOpenAlertParams {
  UStoreOpenAlertParams({required this.storeId, this.on = true, int? utcOffsetMinutes}) : utcOffsetMinutes = utcOffsetMinutes ?? DateTime.now().timeZoneOffset.inMinutes;

  factory UStoreOpenAlertParams.fromMap(Map<String, dynamic> json) => UStoreOpenAlertParams(
    storeId: json["storeId"],
    on: json["on"] ?? true,
    utcOffsetMinutes: json["utcOffsetMinutes"],
  );

  final String storeId;

  /// False takes the alert back.
  final bool on;

  /// The caller's clock, on which the store's hours are read; the device's by default.
  final int utcOffsetMinutes;

  Map<String, dynamic> toMap() => <String, dynamic>{"storeId": storeId, "on": on, "utcOffsetMinutes": utcOffsetMinutes};
}

class UStoreSelectorArgs {
  const UStoreSelectorArgs({this.creator, this.media});

  factory UStoreSelectorArgs.fromMap(Map<String, dynamic> json) => UStoreSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  final UUserSelectorArgs? creator;
  final UMediaSelectorArgs? media;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "media": media?.toMap(),
  };
}

class UStoreTypeCreateParams {
  UStoreTypeCreateParams({
    required this.tags,
    required this.title,
    required this.color,
    required this.icon,
    this.order = 0,
    this.hint,
    this.adminUserIds,
    this.creatorId,
    this.detail1,
    this.detail2,
    this.id,
  });

  factory UStoreTypeCreateParams.fromMap(Map<String, dynamic> json) => UStoreTypeCreateParams(
    tags: List<int>.from(json["tags"]),
    title: json["title"],
    color: json["color"],
    icon: json["icon"],
    order: json["order"] ?? 0,
    hint: json["hint"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final List<int> tags;
  final String title;
  final String color;
  final String icon;
  final int order;
  final String? hint;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags,
    "title": title,
    "color": color,
    "icon": icon,
    "order": order,
    "hint": hint,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class UStoreTypeUpdateParams {
  UStoreTypeUpdateParams({
    required this.id,
    this.title,
    this.color,
    this.icon,
    this.order,
    this.hint,
    this.tags,
    this.addAdminUserIds,
    this.addTags,
    this.adminUserIds,
    this.detail1,
    this.detail2,
    this.removeAdminUserIds,
    this.removeTags,
  });

  factory UStoreTypeUpdateParams.fromMap(Map<String, dynamic> json) => UStoreTypeUpdateParams(
    id: json["id"],
    title: json["title"],
    color: json["color"],
    icon: json["icon"],
    order: json["order"],
    hint: json["hint"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail1: json["detail1"],
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
  );

  final String id;
  final String? title;
  final String? color;
  final String? icon;
  final int? order;
  final String? hint;
  final List<int>? tags;
  final List<String>? addAdminUserIds;
  final List<int>? addTags;
  final List<String>? adminUserIds;
  final String? detail1;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final List<int>? removeTags;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "color": color,
    "icon": icon,
    "order": order,
    "hint": hint,
    "tags": tags,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (addTags != null) "addTags": addTags,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (removeTags != null) "removeTags": removeTags,
  };
}

class UStoreTypeReadParams {
  UStoreTypeReadParams({this.title, this.tags, this.pageSize, this.pageNumber, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.toCreatedAt});

  factory UStoreTypeReadParams.fromMap(Map<String, dynamic> json) => UStoreTypeReadParams(
    title: json["title"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String? title;
  final List<int>? tags;
  final int? pageSize;
  final int? pageNumber;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "tags": tags,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UProductCreateParams {
  UProductCreateParams({
    required this.storeId,
    required this.title,
    required this.price,
    this.tags,
    this.categoryId,
    this.description,
    this.purchasePrice,
    this.stock = 0,
    this.lowStockAlert,
    this.lengthCm,
    this.widthCm,
    this.heightCm,
    this.measure,
    this.specs,
    this.links,
    this.adminUserIds,
    this.creatorId,
    this.detail1,
    this.detail2,
    this.id,
    this.material,
    this.country,
    this.currency,
    this.partNumber,
    this.fitments,
    this.warrantyMonths,
  });

  factory UProductCreateParams.fromMap(Map<String, dynamic> json) => UProductCreateParams(
    storeId: json["storeId"],
    title: json["title"],
    price: json["price"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    categoryId: json["categoryId"],
    description: json["description"],
    purchasePrice: json["purchasePrice"],
    stock: json["stock"] ?? 0,
    lowStockAlert: json["lowStockAlert"],
    lengthCm: json["lengthCm"] == null ? null : (json["lengthCm"] as num).toDouble(),
    widthCm: json["widthCm"] == null ? null : (json["widthCm"] as num).toDouble(),
    heightCm: json["heightCm"] == null ? null : (json["heightCm"] as num).toDouble(),
    specs: json["specs"] == null ? null : List<UKeyValueData>.from(json["specs"].map((dynamic x) => UKeyValueData.fromMap(x))),
    links: json["links"] == null ? null : List<UWebLink>.from(json["links"].map((dynamic x) => UWebLink.fromMap(x))),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
    material: json["material"] == null ? null : TagMaterial.values.fromNumericIdOrThrow(json["material"]),
    country: json["country"] == null ? null : TagCountry.values.fromNumericIdOrThrow(json["country"]),
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    partNumber: json["partNumber"],
    fitments: json["fitments"] == null ? null : <UProductFitment>[for (final dynamic x in json["fitments"]) UProductFitment.fromMap(x)],
    warrantyMonths: json["warrantyMonths"],
  );

  final String storeId;
  final String title;
  final num price;
  final List<int>? tags;
  final String? categoryId;
  final String? description;
  final num? purchasePrice;
  final int stock;
  final int? lowStockAlert;

  /// 0 clears a size.
  final double? lengthCm;
  final double? widthCm;
  final double? heightCm;
  /// The unit of measure, a 6xx [TagProduct]; stored in the product's tags.
  final TagProduct? measure;
  final List<UKeyValueData>? specs;
  final List<UWebLink>? links;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;
  final TagMaterial? material;
  final TagCountry? country;
  final TagCurrency? currency;
  final String? partNumber;
  final List<UProductFitment>? fitments;
  final int? warrantyMonths;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "storeId": storeId,
    "title": title,
    "price": price,
    "tags": <int>[...tags ?? <int>[TagProduct.product.number, TagProduct.released.number], ?measure?.number],
    "categoryId": categoryId,
    "description": description,
    "purchasePrice": purchasePrice,
    "stock": stock,
    "lowStockAlert": lowStockAlert,
    "lengthCm": lengthCm,
    "widthCm": widthCm,
    "heightCm": heightCm,
    "specs": specs?.map((UKeyValueData x) => x.toMap()).toList(),
    "links": links?.map((UWebLink x) => x.toMap()).toList(),
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
    if (material != null) "material": material!.number,
    if (country != null) "country": country!.number,
    if (currency != null) "currency": currency!.number,
    if (partNumber != null) "partNumber": partNumber,
    if (fitments != null) "fitments": <dynamic>[for (final UProductFitment x in fitments!) x.toMap()],
    if (warrantyMonths != null) "warrantyMonths": warrantyMonths,
  };
}

class UProductUpdateParams {
  UProductUpdateParams({
    required this.id,
    this.title,
    this.price,
    this.categoryId,
    this.clearCategory = false,
    this.description,
    this.purchasePrice,
    this.stock,
    this.lowStockAlert,
    this.lengthCm,
    this.widthCm,
    this.heightCm,
    this.measure,
    this.specs,
    this.links,
    this.addTags,
    this.removeTags,
    this.addAdminUserIds,
    this.adminUserIds,
    this.detail1,
    this.detail2,
    this.removeAdminUserIds,
    this.tags,
    this.material,
    this.clearMaterial = false,
    this.country,
    this.currency,
    this.partNumber,
    this.fitments,
    this.warrantyMonths,
  });

  factory UProductUpdateParams.fromMap(Map<String, dynamic> json) => UProductUpdateParams(
    id: json["id"],
    title: json["title"],
    price: json["price"],
    categoryId: json["categoryId"],
    clearCategory: json["clearCategory"] ?? false,
    description: json["description"],
    purchasePrice: json["purchasePrice"],
    stock: json["stock"],
    lowStockAlert: json["lowStockAlert"],
    lengthCm: json["lengthCm"] == null ? null : (json["lengthCm"] as num).toDouble(),
    widthCm: json["widthCm"] == null ? null : (json["widthCm"] as num).toDouble(),
    heightCm: json["heightCm"] == null ? null : (json["heightCm"] as num).toDouble(),
    specs: json["specs"] == null ? null : List<UKeyValueData>.from(json["specs"].map((dynamic x) => UKeyValueData.fromMap(x))),
    links: json["links"] == null ? null : List<UWebLink>.from(json["links"].map((dynamic x) => UWebLink.fromMap(x))),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail1: json["detail1"],
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    material: json["material"] == null ? null : TagMaterial.values.fromNumericIdOrThrow(json["material"]),
    clearMaterial: json["clearMaterial"] ?? false,
    country: json["country"] == null ? null : TagCountry.values.fromNumericIdOrThrow(json["country"]),
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    partNumber: json["partNumber"],
    fitments: json["fitments"] == null ? null : <UProductFitment>[for (final dynamic x in json["fitments"]) UProductFitment.fromMap(x)],
    warrantyMonths: json["warrantyMonths"],
  );

  final String id;
  final String? title;
  final num? price;
  final String? categoryId;

  /// Takes the product out of its category; wins over [categoryId].
  final bool clearCategory;
  final String? description;
  final num? purchasePrice;
  final int? stock;
  final int? lowStockAlert;

  /// 0 clears a size.
  final double? lengthCm;
  final double? widthCm;
  final double? heightCm;
  /// The unit of measure, a 6xx [TagProduct]; stored in the product's tags.
  final TagProduct? measure;
  final List<UKeyValueData>? specs;
  final List<UWebLink>? links;
  final List<int>? addTags;
  final List<int>? removeTags;
  final List<String>? addAdminUserIds;
  final List<String>? adminUserIds;
  final String? detail1;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final List<int>? tags;
  final TagMaterial? material;
  final bool clearMaterial;
  final TagCountry? country;
  final TagCurrency? currency;
  final String? partNumber;
  final List<UProductFitment>? fitments;
  final int? warrantyMonths;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "price": price,
    "categoryId": categoryId,
    "clearCategory": clearCategory,
    "description": description,
    "purchasePrice": purchasePrice,
    "stock": stock,
    "lowStockAlert": lowStockAlert,
    "lengthCm": lengthCm,
    "widthCm": widthCm,
    "heightCm": heightCm,
    "specs": specs?.map((UKeyValueData x) => x.toMap()).toList(),
    "links": links?.map((UWebLink x) => x.toMap()).toList(),
    "addTags": <int>[...?addTags, ?measure?.number],
    "removeTags": <int>[...?removeTags, if (measure != null) ...TagProduct.units.where((TagProduct x) => x != measure).map((TagProduct x) => x.number)],
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (tags != null) "tags": tags,
    if (material != null) "material": material!.number,
    "clearMaterial": clearMaterial,
    if (country != null) "country": country!.number,
    if (currency != null) "currency": currency!.number,
    if (partNumber != null) "partNumber": partNumber,
    if (fitments != null) "fitments": <dynamic>[for (final UProductFitment x in fitments!) x.toMap()],
    if (warrantyMonths != null) "warrantyMonths": warrantyMonths,
  };
}

class UProductReadParams {
  UProductReadParams({
    this.storeId,
    this.title,
    this.categoryId,
    this.tags,
    this.pageSize,
    this.pageNumber,
    this.selectorArgs,
    this.creatorId,
    this.fromCreatedAt,
    this.ids,
    this.orderBy,
    this.toCreatedAt,
  });

  factory UProductReadParams.fromMap(Map<String, dynamic> json) => UProductReadParams(
    storeId: json["storeId"],
    title: json["title"],
    categoryId: json["categoryId"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    selectorArgs: json["selectorArgs"] == null ? null : UProductSelectorArgs.fromMap(json["selectorArgs"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String? storeId;
  final String? title;
  final String? categoryId;
  final List<int>? tags;
  final int? pageSize;
  final int? pageNumber;
  final UProductSelectorArgs? selectorArgs;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "storeId": storeId,
    "title": title,
    "categoryId": categoryId,
    "tags": tags,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "selectorArgs": selectorArgs?.toMap(),
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UProductSelectorArgs {
  const UProductSelectorArgs({this.creator, this.media});

  factory UProductSelectorArgs.fromMap(Map<String, dynamic> json) => UProductSelectorArgs(
    creator: json["creator"] == null ? null : UUserSelectorArgs.fromMap(json["creator"]),
    media: json["media"] == null ? null : UMediaSelectorArgs.fromMap(json["media"]),
  );

  final UUserSelectorArgs? creator;
  final UMediaSelectorArgs? media;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "creator": creator?.toMap(),
    "media": media?.toMap(),
  };
}

class UStoreSaleLineParams {
  UStoreSaleLineParams({required this.productId, required this.quantity, this.unitPrice});

  factory UStoreSaleLineParams.fromMap(Map<String, dynamic> json) => UStoreSaleLineParams(
    productId: json["productId"],
    quantity: json["quantity"],
    unitPrice: json["unitPrice"],
  );

  final String productId;
  final int quantity;

  /// Rial. Null keeps the product's current price.
  final num? unitPrice;

  Map<String, dynamic> toMap() => <String, dynamic>{"productId": productId, "quantity": quantity, "unitPrice": unitPrice}..removeWhere((String _, dynamic v) => v == null);
}

class UStoreSaleCreateParams {
  UStoreSaleCreateParams({required this.storeId, required this.paymentMethod, required this.lines});

  factory UStoreSaleCreateParams.fromMap(Map<String, dynamic> json) => UStoreSaleCreateParams(
    storeId: json["storeId"],
    paymentMethod: json["paymentMethod"],
    lines: List<UStoreSaleLineParams>.from(json["lines"].map((dynamic x) => UStoreSaleLineParams.fromMap(x))),
  );

  final String storeId;

  /// A [TagStoreSale] number.
  final int paymentMethod;
  final List<UStoreSaleLineParams> lines;

  Map<String, dynamic> toMap() => <String, dynamic>{"storeId": storeId, "paymentMethod": paymentMethod, "lines": lines.map((UStoreSaleLineParams x) => x.toMap()).toList()};
}

class UStoreSaleReadParams {
  UStoreSaleReadParams({required this.storeId, this.pageSize, this.pageNumber, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.tags, this.toCreatedAt});

  factory UStoreSaleReadParams.fromMap(Map<String, dynamic> json) => UStoreSaleReadParams(
    storeId: json["storeId"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String storeId;
  final int? pageSize;
  final int? pageNumber;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final List<int>? tags;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "storeId": storeId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (tags != null) "tags": tags,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UStockMoveCreateParams {
  UStockMoveCreateParams({required this.productId, required this.kind, required this.quantity, this.unitPrice, this.note});

  factory UStockMoveCreateParams.fromMap(Map<String, dynamic> json) => UStockMoveCreateParams(
    productId: json["productId"],
    kind: json["kind"],
    quantity: json["quantity"],
    unitPrice: json["unitPrice"],
    note: json["note"],
  );

  final String productId;

  /// Any [TagStockMove] but [TagStockMove.sale] and [TagStockMove.adjust], as a number.
  final int kind;
  final int quantity;
  final num? unitPrice;
  final String? note;

  Map<String, dynamic> toMap() => <String, dynamic>{"productId": productId, "kind": kind, "quantity": quantity, "unitPrice": unitPrice, "note": note}..removeWhere((String _, dynamic v) => v == null);
}

class UStockMoveReadParams {
  UStockMoveReadParams({required this.storeId, this.productId, this.pageSize, this.pageNumber, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.tags, this.toCreatedAt});

  factory UStockMoveReadParams.fromMap(Map<String, dynamic> json) => UStockMoveReadParams(
    storeId: json["storeId"],
    productId: json["productId"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String storeId;
  final String? productId;
  final int? pageSize;
  final int? pageNumber;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final List<int>? tags;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "storeId": storeId,
    "productId": productId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (tags != null) "tags": tags,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  }..removeWhere((String _, dynamic v) => v == null);
}

class UStoreReportParams {
  UStoreReportParams({required this.storeId, this.days = 7, int? utcOffsetMinutes}) : utcOffsetMinutes = utcOffsetMinutes ?? DateTime.now().timeZoneOffset.inMinutes;

  factory UStoreReportParams.fromMap(Map<String, dynamic> json) => UStoreReportParams(
    storeId: json["storeId"],
    days: json["days"] ?? 7,
    utcOffsetMinutes: json["utcOffsetMinutes"],
  );

  final String storeId;

  /// 7, 30 or 365: the length of the chart, top sellers and period totals.
  final int days;
  final int utcOffsetMinutes;

  Map<String, dynamic> toMap() => <String, dynamic>{"storeId": storeId, "days": days, "utcOffsetMinutes": utcOffsetMinutes};
}

class UMaterialPricesParams {
  const UMaterialPricesParams({
    required this.country,
    required this.currency,
    this.materials,
    this.days = 30,
  });

  final TagCountry country;
  final TagCurrency currency;
  final List<TagMaterial>? materials;
  final int days;

  factory UMaterialPricesParams.fromMap(Map<String, dynamic> json) => UMaterialPricesParams(
    country: TagCountry.values.fromNumericIdOrThrow(json["country"]),
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    materials: json["materials"] == null ? null : TagMaterial.values.fromNumbers(List<int>.from(json["materials"])),
    days: json["days"] ?? 30,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "country": country.number,
    "currency": currency.number,
    if (materials != null) "materials": materials!.numbers,
    "days": days,
  };
}

class UProductFitment {
  const UProductFitment({
    required this.brand,
    this.model,
    this.fromYear,
    this.toYear,
  });

  final String brand;
  final String? model;
  final int? fromYear;
  final int? toYear;

  factory UProductFitment.fromMap(Map<String, dynamic> json) => UProductFitment(
    brand: json["brand"],
    model: json["model"],
    fromYear: json["fromYear"],
    toYear: json["toYear"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "brand": brand,
    if (model != null) "model": model,
    if (fromYear != null) "fromYear": fromYear,
    if (toYear != null) "toYear": toYear,
  };
}

class UStoreOrdering {
  const UStoreOrdering({
    this.enabled = false,
    this.delivery = false,
    this.pickUp = false,
    this.currency,
    this.feeMinor = 0,
    this.freeFromMinor,
    this.days = 2,
    this.returnDays = 14,
  });

  final bool enabled;
  final bool delivery;
  final bool pickUp;
  final TagCurrency? currency;
  final int feeMinor;
  final int? freeFromMinor;
  final int days;
  final int returnDays;

  factory UStoreOrdering.fromMap(Map<String, dynamic> json) => UStoreOrdering(
    enabled: json["enabled"] ?? false,
    delivery: json["delivery"] ?? false,
    pickUp: json["pickUp"] ?? false,
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    feeMinor: json["feeMinor"] ?? 0,
    freeFromMinor: json["freeFromMinor"],
    days: json["days"] ?? 2,
    returnDays: json["returnDays"] ?? 14,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "enabled": enabled,
    "delivery": delivery,
    "pickUp": pickUp,
    if (currency != null) "currency": currency!.number,
    "feeMinor": feeMinor,
    if (freeFromMinor != null) "freeFromMinor": freeFromMinor,
    "days": days,
    "returnDays": returnDays,
  };
}
