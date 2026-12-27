part of "../data.dart";

class UListingCreateParams {
  const UListingCreateParams({
    required this.tags,
    required this.transaction,
    required this.country,
    required this.currency,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.title,
    this.description,
    this.amountMinor,
    this.regionId,
    this.latitude,
    this.longitude,
    this.address,
    this.depositMonths,
    this.minimumTermMonths,
    this.availability,
    this.availableFrom,
    this.included,
    this.organizationId,
    this.branchId,
    this.property,
    this.service,
    this.job,
    this.units,
    this.booking,
    this.faqs,
    this.rules,
    this.requiredDocuments,
    this.publicId,
    this.propertyId,
    this.vehicle,
    this.leaseTerms,
  });

  final List<TagListing> tags;
  final ListingTransaction transaction;
  final CountryCode country;
  final CurrencyCode currency;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String? title;
  final String? description;
  final int? amountMinor;
  final String? regionId;
  final double? latitude;
  final double? longitude;
  final String? address;
  final int? depositMonths;
  final int? minimumTermMonths;
  final ListingAvailability? availability;
  final DateTime? availableFrom;
  final List<ListingInclusion>? included;
  final String? organizationId;
  final String? branchId;
  final UPropertyParams? property;
  final UServiceParams? service;
  final UJobParams? job;
  final List<UListingUnitParams>? units;
  final UBookingRules? booking;
  final List<UPlaceFaq>? faqs;
  final List<String>? rules;
  final List<String>? requiredDocuments;
  final UListingVehicleParams? vehicle;
  final List<ULeaseTerm>? leaseTerms;
  final String? publicId; // no longer in the server contract; kept (G24)
  final String? propertyId; // no longer in the server contract; kept (G24)

  factory UListingCreateParams.fromMap(Map<String, dynamic> json) => UListingCreateParams(
    tags: TagListing.values.fromNumbers(List<int>.from(json["tags"])),
    transaction: ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    title: json["title"],
    description: json["description"],
    amountMinor: json["amountMinor"],
    regionId: json["regionId"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    address: json["address"],
    depositMonths: json["depositMonths"],
    minimumTermMonths: json["minimumTermMonths"],
    availability: json["availability"] == null ? null : ListingAvailability.values.fromNumericIdOrThrow(json["availability"]),
    availableFrom: json["availableFrom"] == null ? null : DateTime.parse(json["availableFrom"]),
    included: json["included"] == null ? null : ListingInclusion.values.fromNumbers(List<int>.from(json["included"])),
    organizationId: json["organizationId"],
    branchId: json["branchId"],
    property: json["property"] == null ? null : UPropertyParams.fromMap(json["property"]),
    service: json["service"] == null ? null : UServiceParams.fromMap(json["service"]),
    job: json["job"] == null ? null : UJobParams.fromMap(json["job"]),
    units: json["units"] == null ? null : <UListingUnitParams>[for (final dynamic x in json["units"]) UListingUnitParams.fromMap(x)],
    booking: json["booking"] == null ? null : UBookingRules.fromMap(json["booking"]),
    faqs: json["faqs"] == null ? null : <UPlaceFaq>[for (final dynamic x in json["faqs"]) UPlaceFaq.fromMap(x)],
    rules: json["rules"] == null ? null : List<String>.from(json["rules"]),
    requiredDocuments: json["requiredDocuments"] == null ? null : List<String>.from(json["requiredDocuments"]),
    publicId: json["publicId"],
    propertyId: json["propertyId"],
    vehicle: json["vehicle"] == null ? null : UListingVehicleParams.fromMap(json["vehicle"]),
    leaseTerms: json["leaseTerms"] == null ? null : <ULeaseTerm>[for (final dynamic x in json["leaseTerms"]) ULeaseTerm.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "transaction": transaction.number,
    "country": country.number,
    "currency": currency.number,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (title != null) "title": title,
    if (description != null) "description": description,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (regionId != null) "regionId": regionId,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (address != null) "address": address,
    if (depositMonths != null) "depositMonths": depositMonths,
    if (minimumTermMonths != null) "minimumTermMonths": minimumTermMonths,
    if (availability != null) "availability": availability!.number,
    if (availableFrom != null) "availableFrom": availableFrom!.toIso8601String(),
    if (included != null) "included": included!.numbers,
    if (organizationId != null) "organizationId": organizationId,
    if (branchId != null) "branchId": branchId,
    if (property != null) "property": property!.toMap(),
    if (service != null) "service": service!.toMap(),
    if (job != null) "job": job!.toMap(),
    if (units != null) "units": <dynamic>[for (final UListingUnitParams x in units!) x.toMap()],
    if (booking != null) "booking": booking!.toMap(),
    if (faqs != null) "faqs": <dynamic>[for (final UPlaceFaq x in faqs!) x.toMap()],
    if (rules != null) "rules": rules,
    if (requiredDocuments != null) "requiredDocuments": requiredDocuments,
    if (publicId != null) "publicId": publicId,
    if (propertyId != null) "propertyId": propertyId,
    if (vehicle != null) "vehicle": vehicle!.toMap(),
    if (leaseTerms != null) "leaseTerms": <dynamic>[for (final ULeaseTerm x in leaseTerms!) x.toMap()],
  };
}

class UListingReadParams {
  const UListingReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.publicId,
    this.organizationId,
    this.branchId,
    this.publishedOnly = false,
    this.filter,
    this.selectorArgs = const UListingSelectorArgs(),
    this.propertyId,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagListing>? tags;
  final List<String> ids;
  final String? publicId;
  final String? organizationId;
  final String? branchId;
  final bool publishedOnly;
  final UListingFilter? filter;
  final UListingSelectorArgs selectorArgs;
  final String? propertyId; // no longer in the server contract; kept (G24)

  factory UListingReadParams.fromMap(Map<String, dynamic> json) => UListingReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagListing.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    publicId: json["publicId"],
    organizationId: json["organizationId"],
    branchId: json["branchId"],
    publishedOnly: json["publishedOnly"] ?? false,
    filter: json["filter"] == null ? null : UListingFilter.fromMap(json["filter"]),
    selectorArgs: json["selectorArgs"] == null ? const UListingSelectorArgs() : UListingSelectorArgs.fromMap(json["selectorArgs"]),
    propertyId: json["propertyId"],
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
    if (publicId != null) "publicId": publicId,
    if (organizationId != null) "organizationId": organizationId,
    if (branchId != null) "branchId": branchId,
    "publishedOnly": publishedOnly,
    if (filter != null) "filter": filter!.toMap(),
    "selectorArgs": selectorArgs.toMap(),
    if (propertyId != null) "propertyId": propertyId,
  };
}

class UListingUpdateParams {
  const UListingUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.status,
    this.rejectionReason,
    this.branchId,
    this.renew = false,
    this.alsoIds,
    this.transaction,
    this.country,
    this.currency,
    this.title,
    this.description,
    this.amountMinor,
    this.regionId,
    this.latitude,
    this.longitude,
    this.address,
    this.depositMonths,
    this.minimumTermMonths,
    this.availability,
    this.availableFrom,
    this.included,
    this.mediaIds,
    this.payFee,
    this.property,
    this.service,
    this.job,
    this.units,
    this.removeUnitIds,
    this.days,
    this.booking,
    this.faqs,
    this.rules,
    this.requiredDocuments,
    this.announcement,
    this.removeAnnouncementId,
    this.reply,
    this.progress,
    this.propertyId,
    this.vehicle,
    this.leaseTerms,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagListing>? addTags;
  final List<TagListing>? removeTags;
  final List<TagListing>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final TagListing? status;
  final String? rejectionReason;
  final String? branchId;
  final bool renew;
  final List<String>? alsoIds;
  final ListingTransaction? transaction;
  final CountryCode? country;
  final CurrencyCode? currency;
  final String? title;
  final String? description;
  final int? amountMinor;
  final String? regionId;
  final double? latitude;
  final double? longitude;
  final String? address;
  final int? depositMonths;
  final int? minimumTermMonths;
  final ListingAvailability? availability;
  final DateTime? availableFrom;
  final List<ListingInclusion>? included;
  final List<String>? mediaIds;
  final bool? payFee;
  final UPropertyParams? property;
  final UServiceParams? service;
  final UJobParams? job;
  final List<UListingUnitParams>? units;
  final List<String>? removeUnitIds;
  final List<UListingDayRange>? days;
  final UBookingRules? booking;
  final List<UPlaceFaq>? faqs;
  final List<String>? rules;
  final List<String>? requiredDocuments;
  final UAnnouncementParams? announcement;
  final String? removeAnnouncementId;
  final UAnnouncementReplyParams? reply;
  final UListingProgressParams? progress;
  final UListingVehicleParams? vehicle;
  final List<ULeaseTerm>? leaseTerms;
  final String? propertyId; // no longer in the server contract; kept (G24)

  factory UListingUpdateParams.fromMap(Map<String, dynamic> json) => UListingUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagListing.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagListing.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagListing.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    status: json["status"] == null ? null : TagListing.values.fromNumericIdOrThrow(json["status"]),
    rejectionReason: json["rejectionReason"],
    branchId: json["branchId"],
    renew: json["renew"] ?? false,
    alsoIds: json["alsoIds"] == null ? null : List<String>.from(json["alsoIds"]),
    transaction: json["transaction"] == null ? null : ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    title: json["title"],
    description: json["description"],
    amountMinor: json["amountMinor"],
    regionId: json["regionId"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    address: json["address"],
    depositMonths: json["depositMonths"],
    minimumTermMonths: json["minimumTermMonths"],
    availability: json["availability"] == null ? null : ListingAvailability.values.fromNumericIdOrThrow(json["availability"]),
    availableFrom: json["availableFrom"] == null ? null : DateTime.parse(json["availableFrom"]),
    included: json["included"] == null ? null : ListingInclusion.values.fromNumbers(List<int>.from(json["included"])),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    payFee: json["payFee"],
    property: json["property"] == null ? null : UPropertyParams.fromMap(json["property"]),
    service: json["service"] == null ? null : UServiceParams.fromMap(json["service"]),
    job: json["job"] == null ? null : UJobParams.fromMap(json["job"]),
    units: json["units"] == null ? null : <UListingUnitParams>[for (final dynamic x in json["units"]) UListingUnitParams.fromMap(x)],
    removeUnitIds: json["removeUnitIds"] == null ? null : List<String>.from(json["removeUnitIds"]),
    days: json["days"] == null ? null : <UListingDayRange>[for (final dynamic x in json["days"]) UListingDayRange.fromMap(x)],
    booking: json["booking"] == null ? null : UBookingRules.fromMap(json["booking"]),
    faqs: json["faqs"] == null ? null : <UPlaceFaq>[for (final dynamic x in json["faqs"]) UPlaceFaq.fromMap(x)],
    rules: json["rules"] == null ? null : List<String>.from(json["rules"]),
    requiredDocuments: json["requiredDocuments"] == null ? null : List<String>.from(json["requiredDocuments"]),
    announcement: json["announcement"] == null ? null : UAnnouncementParams.fromMap(json["announcement"]),
    removeAnnouncementId: json["removeAnnouncementId"],
    reply: json["reply"] == null ? null : UAnnouncementReplyParams.fromMap(json["reply"]),
    progress: json["progress"] == null ? null : UListingProgressParams.fromMap(json["progress"]),
    propertyId: json["propertyId"],
    vehicle: json["vehicle"] == null ? null : UListingVehicleParams.fromMap(json["vehicle"]),
    leaseTerms: json["leaseTerms"] == null ? null : <ULeaseTerm>[for (final dynamic x in json["leaseTerms"]) ULeaseTerm.fromMap(x)],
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
    if (status != null) "status": status!.number,
    if (rejectionReason != null) "rejectionReason": rejectionReason,
    if (branchId != null) "branchId": branchId,
    "renew": renew,
    if (alsoIds != null) "alsoIds": alsoIds,
    if (transaction != null) "transaction": transaction!.number,
    if (country != null) "country": country!.number,
    if (currency != null) "currency": currency!.number,
    if (title != null) "title": title,
    if (description != null) "description": description,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (regionId != null) "regionId": regionId,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (address != null) "address": address,
    if (depositMonths != null) "depositMonths": depositMonths,
    if (minimumTermMonths != null) "minimumTermMonths": minimumTermMonths,
    if (availability != null) "availability": availability!.number,
    if (availableFrom != null) "availableFrom": availableFrom!.toIso8601String(),
    if (included != null) "included": included!.numbers,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (payFee != null) "payFee": payFee,
    if (property != null) "property": property!.toMap(),
    if (service != null) "service": service!.toMap(),
    if (job != null) "job": job!.toMap(),
    if (units != null) "units": <dynamic>[for (final UListingUnitParams x in units!) x.toMap()],
    if (removeUnitIds != null) "removeUnitIds": removeUnitIds,
    if (days != null) "days": <dynamic>[for (final UListingDayRange x in days!) x.toMap()],
    if (booking != null) "booking": booking!.toMap(),
    if (faqs != null) "faqs": <dynamic>[for (final UPlaceFaq x in faqs!) x.toMap()],
    if (rules != null) "rules": rules,
    if (requiredDocuments != null) "requiredDocuments": requiredDocuments,
    if (announcement != null) "announcement": announcement!.toMap(),
    if (removeAnnouncementId != null) "removeAnnouncementId": removeAnnouncementId,
    if (reply != null) "reply": reply!.toMap(),
    if (progress != null) "progress": progress!.toMap(),
    if (propertyId != null) "propertyId": propertyId,
    if (vehicle != null) "vehicle": vehicle!.toMap(),
    if (leaseTerms != null) "leaseTerms": <dynamic>[for (final ULeaseTerm x in leaseTerms!) x.toMap()],
  };
}

class UListingFilter {
  const UListingFilter({
    this.query,
    this.transaction,
    this.country,
    this.currency,
    this.minAmountMinor,
    this.maxAmountMinor,
    this.regionId,
    this.regionIds,
    this.virtualTour,
    this.tags,
    this.bounds,
    this.area,
    this.near,
    this.property,
    this.booking,
    this.job,
    this.serviceCategories,
    this.automotive,
    this.vehicle,
    this.serviceTags,
    this.period,
  });

  final String? query;
  final ListingTransaction? transaction;
  final CountryCode? country;
  final CurrencyCode? currency;
  final int? minAmountMinor;
  final int? maxAmountMinor;
  final String? regionId;
  final List<String>? regionIds;
  final bool? virtualTour;
  final List<TagListing>? tags;
  final UGeoBounds? bounds;
  final List<UGeoPointData>? area;
  final UGeoCircle? near;
  final UPropertyFilter? property;
  final UBookingFilter? booking;
  final UJobFilter? job;
  final List<ServiceCategory>? serviceCategories;
  final bool? automotive;
  final UVehicleFilter? vehicle;
  final List<TagService>? serviceTags;

  /// Only listings booked by this period, like vehicles rented by the day and not by the minute.
  final BookingPeriod? period;

  factory UListingFilter.fromMap(Map<String, dynamic> json) => UListingFilter(
    query: json["query"],
    transaction: json["transaction"] == null ? null : ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: json["currency"] == null ? null : CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    minAmountMinor: json["minAmountMinor"],
    maxAmountMinor: json["maxAmountMinor"],
    regionId: json["regionId"],
    regionIds: json["regionIds"] == null ? null : List<String>.from(json["regionIds"]),
    virtualTour: json["virtualTour"],
    tags: json["tags"] == null ? null : TagListing.values.fromNumbers(List<int>.from(json["tags"])),
    bounds: json["bounds"] == null ? null : UGeoBounds.fromMap(json["bounds"]),
    area: json["area"] == null ? null : <UGeoPointData>[for (final dynamic x in json["area"]) UGeoPointData.fromMap(x)],
    near: json["near"] == null ? null : UGeoCircle.fromMap(json["near"]),
    property: json["property"] == null ? null : UPropertyFilter.fromMap(json["property"]),
    booking: json["booking"] == null ? null : UBookingFilter.fromMap(json["booking"]),
    job: json["job"] == null ? null : UJobFilter.fromMap(json["job"]),
    serviceCategories: json["serviceCategories"] == null ? null : ServiceCategory.values.fromNumbers(List<int>.from(json["serviceCategories"])),
    automotive: json["automotive"],
    vehicle: json["vehicle"] == null ? null : UVehicleFilter.fromMap(json["vehicle"]),
    serviceTags: json["serviceTags"] == null ? null : TagService.values.fromNumbers(List<int>.from(json["serviceTags"])),
    period: json["period"] == null ? null : BookingPeriod.values.fromNumber(json["period"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (query != null) "query": query,
    if (transaction != null) "transaction": transaction!.number,
    if (country != null) "country": country!.number,
    if (currency != null) "currency": currency!.number,
    if (minAmountMinor != null) "minAmountMinor": minAmountMinor,
    if (maxAmountMinor != null) "maxAmountMinor": maxAmountMinor,
    if (regionId != null) "regionId": regionId,
    if (regionIds != null) "regionIds": regionIds,
    if (virtualTour != null) "virtualTour": virtualTour,
    if (tags != null) "tags": tags!.numbers,
    if (bounds != null) "bounds": bounds!.toMap(),
    if (area != null) "area": <dynamic>[for (final UGeoPointData x in area!) x.toMap()],
    if (near != null) "near": near!.toMap(),
    if (property != null) "property": property!.toMap(),
    if (booking != null) "booking": booking!.toMap(),
    if (job != null) "job": job!.toMap(),
    if (serviceCategories != null) "serviceCategories": serviceCategories!.numbers,
    if (automotive != null) "automotive": automotive,
    if (vehicle != null) "vehicle": vehicle!.toMap(),
    if (serviceTags != null) "serviceTags": serviceTags!.numbers,
    if (period != null) "period": period!.number,
  };
}

class UBookingFilter {
  const UBookingFilter({
    required this.startAt,
    this.endAt,
    this.adults = 1,
    this.children = 0,
    this.quantity = 1,
  });

  final DateTime startAt;
  final DateTime? endAt;
  final int adults;
  final int children;
  final int quantity;

  factory UBookingFilter.fromMap(Map<String, dynamic> json) => UBookingFilter(
    startAt: DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    adults: json["adults"] ?? 1,
    children: json["children"] ?? 0,
    quantity: json["quantity"] ?? 1,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "startAt": startAt.toIso8601String(),
    if (endAt != null) "endAt": endAt!.toIso8601String(),
    "adults": adults,
    "children": children,
    "quantity": quantity,
  };
}

class UListingCalendarArgs {
  const UListingCalendarArgs({
    this.from,
    this.unitId,
    this.days = 60,
  });

  final DateTime? from;
  final String? unitId;
  final int days;

  factory UListingCalendarArgs.fromMap(Map<String, dynamic> json) => UListingCalendarArgs(
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
    unitId: json["unitId"],
    days: json["days"] ?? 60,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (from != null) "from": from!.toIso8601String(),
    if (unitId != null) "unitId": unitId,
    "days": days,
  };
}

class UPropertyFilter {
  const UPropertyFilter({
    this.tags,
    this.minAreaM2,
    this.maxAreaM2,
    this.minBedrooms,
    this.maxBedrooms,
    this.minBathrooms,
    this.minYearBuilt,
    this.completionBefore,
    this.features,
    this.landUses,
  });

  final List<TagProperty>? tags;
  final double? minAreaM2;
  final double? maxAreaM2;
  final int? minBedrooms;
  final int? maxBedrooms;
  final int? minBathrooms;
  final int? minYearBuilt;
  final DateTime? completionBefore;
  final List<PropertyFeature>? features;
  final List<LandUse>? landUses;

  factory UPropertyFilter.fromMap(Map<String, dynamic> json) => UPropertyFilter(
    tags: json["tags"] == null ? null : TagProperty.values.fromNumbers(List<int>.from(json["tags"])),
    minAreaM2: json["minAreaM2"] == null ? null : (json["minAreaM2"] as num).toDouble(),
    maxAreaM2: json["maxAreaM2"] == null ? null : (json["maxAreaM2"] as num).toDouble(),
    minBedrooms: json["minBedrooms"],
    maxBedrooms: json["maxBedrooms"],
    minBathrooms: json["minBathrooms"],
    minYearBuilt: json["minYearBuilt"],
    completionBefore: json["completionBefore"] == null ? null : DateTime.parse(json["completionBefore"]),
    features: json["features"] == null ? null : PropertyFeature.values.fromNumbers(List<int>.from(json["features"])),
    landUses: json["landUses"] == null ? null : LandUse.values.fromNumbers(List<int>.from(json["landUses"])),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (tags != null) "tags": tags!.numbers,
    if (minAreaM2 != null) "minAreaM2": minAreaM2,
    if (maxAreaM2 != null) "maxAreaM2": maxAreaM2,
    if (minBedrooms != null) "minBedrooms": minBedrooms,
    if (maxBedrooms != null) "maxBedrooms": maxBedrooms,
    if (minBathrooms != null) "minBathrooms": minBathrooms,
    if (minYearBuilt != null) "minYearBuilt": minYearBuilt,
    if (completionBefore != null) "completionBefore": completionBefore!.toIso8601String(),
    if (features != null) "features": features!.numbers,
    if (landUses != null) "landUses": landUses!.numbers,
  };
}

class UJobFilter {
  const UJobFilter({
    this.fields,
    this.tags,
    this.languages,
    this.experienceYears,
    this.minSalaryMinor,
  });

  final List<JobField>? fields;
  final List<TagJob>? tags;
  final List<LanguageCode>? languages;
  final int? experienceYears;
  final int? minSalaryMinor;

  factory UJobFilter.fromMap(Map<String, dynamic> json) => UJobFilter(
    fields: json["fields"] == null ? null : JobField.values.fromNumbers(List<int>.from(json["fields"])),
    tags: json["tags"] == null ? null : TagJob.values.fromNumbers(List<int>.from(json["tags"])),
    languages: json["languages"] == null ? null : LanguageCode.values.fromNumbers(List<int>.from(json["languages"])),
    experienceYears: json["experienceYears"],
    minSalaryMinor: json["minSalaryMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (fields != null) "fields": fields!.numbers,
    if (tags != null) "tags": tags!.numbers,
    if (languages != null) "languages": languages!.numbers,
    if (experienceYears != null) "experienceYears": experienceYears,
    if (minSalaryMinor != null) "minSalaryMinor": minSalaryMinor,
  };
}

class UBookingRules {
  const UBookingRules({
    this.period = BookingPeriod.night,
    this.minCount = 1,
    this.maxCount,
    this.slotMinutes = 60,
    this.leadHours = 0,
    this.capacity = 1,
    this.checkInMinute,
    this.checkOutMinute,
    this.cleaningFeeMinor,
    this.damageDepositMinor,
    this.weeklyDiscountPercent,
    this.hours = const <UWeeklyHours>[],
    this.cancellation = const <UCancellationRule>[],
    this.extras = const <UBookingExtra>[],
    this.driving,
    this.ride,
    this.busyPercent,
  });

  final BookingPeriod period;
  final int minCount;
  final int? maxCount;
  final int slotMinutes;
  final int leadHours;
  final int capacity;
  final int? checkInMinute;
  final int? checkOutMinute;
  final int? cleaningFeeMinor;
  final int? damageDepositMinor;
  final int? weeklyDiscountPercent;
  final List<UWeeklyHours> hours;
  final List<UCancellationRule> cancellation;
  final List<UBookingExtra> extras;
  final UDrivingRules? driving;
  final URideRules? ride;
  final int? busyPercent;

  factory UBookingRules.fromMap(Map<String, dynamic> json) => UBookingRules(
    period: json["period"] == null ? BookingPeriod.night : BookingPeriod.values.fromNumericIdOrThrow(json["period"]),
    minCount: json["minCount"] ?? 1,
    maxCount: json["maxCount"],
    slotMinutes: json["slotMinutes"] ?? 60,
    leadHours: json["leadHours"] ?? 0,
    capacity: json["capacity"] ?? 1,
    checkInMinute: json["checkInMinute"],
    checkOutMinute: json["checkOutMinute"],
    cleaningFeeMinor: json["cleaningFeeMinor"],
    damageDepositMinor: json["damageDepositMinor"],
    weeklyDiscountPercent: json["weeklyDiscountPercent"],
    hours: json["hours"] == null ? const <UWeeklyHours>[] : <UWeeklyHours>[for (final dynamic x in json["hours"]) UWeeklyHours.fromMap(x)],
    cancellation: json["cancellation"] == null ? const <UCancellationRule>[] : <UCancellationRule>[for (final dynamic x in json["cancellation"]) UCancellationRule.fromMap(x)],
    extras: json["extras"] == null ? const <UBookingExtra>[] : <UBookingExtra>[for (final dynamic x in json["extras"]) UBookingExtra.fromMap(x)],
    driving: json["driving"] == null ? null : UDrivingRules.fromMap(json["driving"]),
    ride: json["ride"] == null ? null : URideRules.fromMap(json["ride"]),
    busyPercent: json["busyPercent"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "period": period.number,
    "minCount": minCount,
    if (maxCount != null) "maxCount": maxCount,
    "slotMinutes": slotMinutes,
    "leadHours": leadHours,
    "capacity": capacity,
    if (checkInMinute != null) "checkInMinute": checkInMinute,
    if (checkOutMinute != null) "checkOutMinute": checkOutMinute,
    if (cleaningFeeMinor != null) "cleaningFeeMinor": cleaningFeeMinor,
    if (damageDepositMinor != null) "damageDepositMinor": damageDepositMinor,
    if (weeklyDiscountPercent != null) "weeklyDiscountPercent": weeklyDiscountPercent,
    "hours": <dynamic>[for (final UWeeklyHours x in hours) x.toMap()],
    "cancellation": <dynamic>[for (final UCancellationRule x in cancellation) x.toMap()],
    if (extras.isNotEmpty) "extras": <dynamic>[for (final UBookingExtra x in extras) x.toMap()],
    if (driving != null) "driving": driving!.toMap(),
    if (ride != null) "ride": ride!.toMap(),
    if (busyPercent != null) "busyPercent": busyPercent,
  };
}

class UUnitRoom {
  const UUnitRoom({
    this.number = "",
    this.condition = UnitCondition.clean,
    this.note,
    this.updatedAt,
    this.updatedBy,
  });

  final String number;
  final UnitCondition condition;
  final String? note;
  final DateTime? updatedAt;
  final String? updatedBy;

  factory UUnitRoom.fromMap(Map<String, dynamic> json) => UUnitRoom(
    number: json["number"] ?? "",
    condition: json["condition"] == null ? UnitCondition.clean : UnitCondition.values.fromNumericIdOrThrow(json["condition"]),
    note: json["note"],
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    updatedBy: json["updatedBy"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "number": number,
    "condition": condition.number,
    if (note != null) "note": note,
    if (updatedAt != null) "updatedAt": updatedAt!.toIso8601String(),
    if (updatedBy != null) "updatedBy": updatedBy,
  };
}

class UProgressStage {
  const UProgressStage({
    required this.stage,
    this.percent = 0,
  });

  final BuildStage stage;
  final int percent;

  factory UProgressStage.fromMap(Map<String, dynamic> json) => UProgressStage(
    stage: BuildStage.values.fromNumericIdOrThrow(json["stage"]),
    percent: json["percent"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "stage": stage.number,
    "percent": percent,
  };
}

class UPaymentPlan {
  const UPaymentPlan({
    required this.kind,
    this.discountPercent,
    this.installments = const <UPlanInstallment>[],
  });

  final PaymentPlanKind kind;
  final double? discountPercent;
  final List<UPlanInstallment> installments;

  factory UPaymentPlan.fromMap(Map<String, dynamic> json) => UPaymentPlan(
    kind: PaymentPlanKind.values.fromNumericIdOrThrow(json["kind"]),
    discountPercent: json["discountPercent"] == null ? null : (json["discountPercent"] as num).toDouble(),
    installments: json["installments"] == null ? const <UPlanInstallment>[] : <UPlanInstallment>[for (final dynamic x in json["installments"]) UPlanInstallment.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "kind": kind.number,
    if (discountPercent != null) "discountPercent": discountPercent,
    "installments": <dynamic>[for (final UPlanInstallment x in installments) x.toMap()],
  };
}

class UServiceOption {
  const UServiceOption({
    this.title = "",
    this.amountMinor = 0,
    this.minutes = 60,
    this.description,
    this.work,
    this.sessions = 1,
    this.validMonths = 3,
    this.perKmMinor,
    this.includedKm = 0,
  });

  final String title;
  final int amountMinor;
  final int minutes;
  final String? description;
  final ServiceWork? work;
  final int sessions;
  final int validMonths;
  final int? perKmMinor;
  final int includedKm;

  factory UServiceOption.fromMap(Map<String, dynamic> json) => UServiceOption(
    title: json["title"] ?? "",
    amountMinor: json["amountMinor"] ?? 0,
    minutes: json["minutes"] ?? 60,
    description: json["description"],
    work: json["work"] == null ? null : ServiceWork.values.fromNumericIdOrThrow(json["work"]),
    sessions: json["sessions"] ?? 1,
    validMonths: json["validMonths"] ?? 3,
    perKmMinor: json["perKmMinor"],
    includedKm: json["includedKm"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "amountMinor": amountMinor,
    "minutes": minutes,
    if (description != null) "description": description,
    if (work != null) "work": work!.number,
    "sessions": sessions,
    "validMonths": validMonths,
    if (perKmMinor != null) "perKmMinor": perKmMinor,
    "includedKm": includedKm,
  };
}

class UPlanInstallment {
  const UPlanInstallment({
    required this.event,
    this.percent = 0.0,
    this.stage,
    this.approxAt,
  });

  final InstallmentEvent event;
  final double percent;
  final BuildStage? stage;
  final DateTime? approxAt;

  factory UPlanInstallment.fromMap(Map<String, dynamic> json) => UPlanInstallment(
    event: InstallmentEvent.values.fromNumericIdOrThrow(json["event"]),
    percent: json["percent"] == null ? 0.0 : (json["percent"] as num).toDouble(),
    stage: json["stage"] == null ? null : BuildStage.values.fromNumericIdOrThrow(json["stage"]),
    approxAt: json["approxAt"] == null ? null : DateTime.parse(json["approxAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "event": event.number,
    "percent": percent,
    if (stage != null) "stage": stage!.number,
    if (approxAt != null) "approxAt": approxAt!.toIso8601String(),
  };
}

class UListingSummaryParams {
  const UListingSummaryParams({
    this.filter = const UListingFilter(),
    this.prices = false,
    this.market = false,
    this.months = 12,
    this.zoom,
  });

  final UListingFilter filter;
  final bool prices;
  final bool market;
  final int months;
  final int? zoom;

  factory UListingSummaryParams.fromMap(Map<String, dynamic> json) => UListingSummaryParams(
    filter: json["filter"] == null ? const UListingFilter() : UListingFilter.fromMap(json["filter"]),
    prices: json["prices"] ?? false,
    market: json["market"] ?? false,
    months: json["months"] ?? 12,
    zoom: json["zoom"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "filter": filter.toMap(),
    "prices": prices,
    "market": market,
    "months": months,
    if (zoom != null) "zoom": zoom,
  };
}

class UListingInsightsParams {
  const UListingInsightsParams({
    required this.id,
    this.days,
  });

  final String id;
  final int? days;

  factory UListingInsightsParams.fromMap(Map<String, dynamic> json) => UListingInsightsParams(
    id: json["id"],
    days: json["days"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (days != null) "days": days,
  };
}

class UListingUnitParams {
  const UListingUnitParams({
    this.id,
    this.code = "",
    this.parentCode,
    this.title,
    this.quantity,
    this.capacity,
    this.floor,
    this.bedrooms,
    this.areaM2,
    this.amountMinor,
    this.block,
    this.view,
    this.description,
    this.extraGuests,
    this.extraGuestMinor,
    this.depositMinor,
    this.orientations,
    this.tags,
    this.status,
    this.booking,
    this.rooms,
    this.removeRooms,
    this.mileageKm,
    this.nextServiceKm,
    this.batteryPercent,
  });

  final String? id;
  final String code;
  final String? parentCode;
  final String? title;
  final int? quantity;
  final int? capacity;
  final int? floor;
  final int? bedrooms;
  final double? areaM2;
  final int? amountMinor;
  final String? block;
  final String? view;
  final String? description;
  final int? extraGuests;
  final int? extraGuestMinor;
  final int? depositMinor;
  final List<CompassDirection>? orientations;
  final List<TagListingUnit>? tags;
  final TagListingUnit? status;
  final UBookingRules? booking;
  final List<UUnitRoom>? rooms;
  final List<String>? removeRooms;
  final int? mileageKm;
  final int? nextServiceKm;
  final int? batteryPercent;

  factory UListingUnitParams.fromMap(Map<String, dynamic> json) => UListingUnitParams(
    id: json["id"],
    code: json["code"] ?? "",
    parentCode: json["parentCode"],
    title: json["title"],
    quantity: json["quantity"],
    capacity: json["capacity"],
    floor: json["floor"],
    bedrooms: json["bedrooms"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    amountMinor: json["amountMinor"],
    block: json["block"],
    view: json["view"],
    description: json["description"],
    extraGuests: json["extraGuests"],
    extraGuestMinor: json["extraGuestMinor"],
    depositMinor: json["depositMinor"],
    orientations: json["orientations"] == null ? null : CompassDirection.values.fromNumbers(List<int>.from(json["orientations"])),
    tags: json["tags"] == null ? null : TagListingUnit.values.fromNumbers(List<int>.from(json["tags"])),
    status: json["status"] == null ? null : TagListingUnit.values.fromNumericIdOrThrow(json["status"]),
    booking: json["booking"] == null ? null : UBookingRules.fromMap(json["booking"]),
    rooms: json["rooms"] == null ? null : <UUnitRoom>[for (final dynamic x in json["rooms"]) UUnitRoom.fromMap(x)],
    removeRooms: json["removeRooms"] == null ? null : List<String>.from(json["removeRooms"]),
    mileageKm: json["mileageKm"],
    nextServiceKm: json["nextServiceKm"],
    batteryPercent: json["batteryPercent"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (id != null) "id": id,
    "code": code,
    if (parentCode != null) "parentCode": parentCode,
    if (title != null) "title": title,
    if (quantity != null) "quantity": quantity,
    if (capacity != null) "capacity": capacity,
    if (floor != null) "floor": floor,
    if (bedrooms != null) "bedrooms": bedrooms,
    if (areaM2 != null) "areaM2": areaM2,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (block != null) "block": block,
    if (view != null) "view": view,
    if (description != null) "description": description,
    if (extraGuests != null) "extraGuests": extraGuests,
    if (extraGuestMinor != null) "extraGuestMinor": extraGuestMinor,
    if (depositMinor != null) "depositMinor": depositMinor,
    if (orientations != null) "orientations": orientations!.numbers,
    if (tags != null) "tags": tags!.numbers,
    if (status != null) "status": status!.number,
    if (booking != null) "booking": booking!.toMap(),
    if (rooms != null) "rooms": <dynamic>[for (final UUnitRoom x in rooms!) x.toMap()],
    if (removeRooms != null) "removeRooms": removeRooms,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (nextServiceKm != null) "nextServiceKm": nextServiceKm,
    if (batteryPercent != null) "batteryPercent": batteryPercent,
  };
}

class UListingProgressParams {
  const UListingProgressParams({
    this.id,
    this.approve,
    this.supervisorNote,
    this.percent,
    this.stages,
    this.note,
    this.delayed = false,
    this.delayReason,
    this.mediaIds,
  });

  final String? id;
  final bool? approve;
  final String? supervisorNote;
  final int? percent;
  final List<UProgressStage>? stages;
  final String? note;
  final bool delayed;
  final String? delayReason;
  final List<String>? mediaIds;

  factory UListingProgressParams.fromMap(Map<String, dynamic> json) => UListingProgressParams(
    id: json["id"],
    approve: json["approve"],
    supervisorNote: json["supervisorNote"],
    percent: json["percent"],
    stages: json["stages"] == null ? null : <UProgressStage>[for (final dynamic x in json["stages"]) UProgressStage.fromMap(x)],
    note: json["note"],
    delayed: json["delayed"] ?? false,
    delayReason: json["delayReason"],
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (id != null) "id": id,
    if (approve != null) "approve": approve,
    if (supervisorNote != null) "supervisorNote": supervisorNote,
    if (percent != null) "percent": percent,
    if (stages != null) "stages": <dynamic>[for (final UProgressStage x in stages!) x.toMap()],
    if (note != null) "note": note,
    "delayed": delayed,
    if (delayReason != null) "delayReason": delayReason,
    if (mediaIds != null) "mediaIds": mediaIds,
  };
}

class UPropertyParams {
  const UPropertyParams({
    this.tags,
    this.areaM2,
    this.netAreaM2,
    this.bedrooms,
    this.bathrooms,
    this.floor,
    this.totalFloors,
    this.yearBuilt,
    this.serviceChargeMinor,
    this.annualFeeMinor,
    this.landUse,
    this.buildingDensityPercent,
    this.titleNumber,
    this.features,
    this.orientations,
    this.nearby,
    this.maxGuests,
    this.minNights,
    this.stars,
    this.completionAt,
    this.deliveredAt,
    this.supervisorId,
    this.paymentPlans,
  });

  final List<TagProperty>? tags;
  final double? areaM2;
  final double? netAreaM2;
  final int? bedrooms;
  final int? bathrooms;
  final int? floor;
  final int? totalFloors;
  final int? yearBuilt;
  final int? serviceChargeMinor;
  final int? annualFeeMinor;
  final LandUse? landUse;
  final double? buildingDensityPercent;
  final String? titleNumber;
  final List<PropertyFeature>? features;
  final List<CompassDirection>? orientations;
  final List<UPlaceNearby>? nearby;
  final int? maxGuests;
  final int? minNights;
  final int? stars;
  final DateTime? completionAt;
  final DateTime? deliveredAt;
  final String? supervisorId;
  final List<UPaymentPlan>? paymentPlans;

  factory UPropertyParams.fromMap(Map<String, dynamic> json) => UPropertyParams(
    tags: json["tags"] == null ? null : TagProperty.values.fromNumbers(List<int>.from(json["tags"])),
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    netAreaM2: json["netAreaM2"] == null ? null : (json["netAreaM2"] as num).toDouble(),
    bedrooms: json["bedrooms"],
    bathrooms: json["bathrooms"],
    floor: json["floor"],
    totalFloors: json["totalFloors"],
    yearBuilt: json["yearBuilt"],
    serviceChargeMinor: json["serviceChargeMinor"],
    annualFeeMinor: json["annualFeeMinor"],
    landUse: json["landUse"] == null ? null : LandUse.values.fromNumericIdOrThrow(json["landUse"]),
    buildingDensityPercent: json["buildingDensityPercent"] == null ? null : (json["buildingDensityPercent"] as num).toDouble(),
    titleNumber: json["titleNumber"],
    features: json["features"] == null ? null : PropertyFeature.values.fromNumbers(List<int>.from(json["features"])),
    orientations: json["orientations"] == null ? null : CompassDirection.values.fromNumbers(List<int>.from(json["orientations"])),
    nearby: json["nearby"] == null ? null : <UPlaceNearby>[for (final dynamic x in json["nearby"]) UPlaceNearby.fromMap(x)],
    maxGuests: json["maxGuests"],
    minNights: json["minNights"],
    stars: json["stars"],
    completionAt: json["completionAt"] == null ? null : DateTime.parse(json["completionAt"]),
    deliveredAt: json["deliveredAt"] == null ? null : DateTime.parse(json["deliveredAt"]),
    supervisorId: json["supervisorId"],
    paymentPlans: json["paymentPlans"] == null ? null : <UPaymentPlan>[for (final dynamic x in json["paymentPlans"]) UPaymentPlan.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (tags != null) "tags": tags!.numbers,
    if (areaM2 != null) "areaM2": areaM2,
    if (netAreaM2 != null) "netAreaM2": netAreaM2,
    if (bedrooms != null) "bedrooms": bedrooms,
    if (bathrooms != null) "bathrooms": bathrooms,
    if (floor != null) "floor": floor,
    if (totalFloors != null) "totalFloors": totalFloors,
    if (yearBuilt != null) "yearBuilt": yearBuilt,
    if (serviceChargeMinor != null) "serviceChargeMinor": serviceChargeMinor,
    if (annualFeeMinor != null) "annualFeeMinor": annualFeeMinor,
    if (landUse != null) "landUse": landUse!.number,
    if (buildingDensityPercent != null) "buildingDensityPercent": buildingDensityPercent,
    if (titleNumber != null) "titleNumber": titleNumber,
    if (features != null) "features": features!.numbers,
    if (orientations != null) "orientations": orientations!.numbers,
    if (nearby != null) "nearby": <dynamic>[for (final UPlaceNearby x in nearby!) x.toMap()],
    if (maxGuests != null) "maxGuests": maxGuests,
    if (minNights != null) "minNights": minNights,
    if (stars != null) "stars": stars,
    if (completionAt != null) "completionAt": completionAt!.toIso8601String(),
    if (deliveredAt != null) "deliveredAt": deliveredAt!.toIso8601String(),
    if (supervisorId != null) "supervisorId": supervisorId,
    if (paymentPlans != null) "paymentPlans": <dynamic>[for (final UPaymentPlan x in paymentPlans!) x.toMap()],
  };
}

class UServiceParams {
  const UServiceParams({
    this.category,
    this.tags,
    this.options,
    this.warrantyMonths,
    this.waitMinutes,
    this.radiusKm,
  });

  final ServiceCategory? category;
  final List<TagService>? tags;
  final List<UServiceOption>? options;
  final int? warrantyMonths;
  final int? waitMinutes;
  final int? radiusKm;

  factory UServiceParams.fromMap(Map<String, dynamic> json) => UServiceParams(
    category: json["category"] == null ? null : ServiceCategory.values.fromNumericIdOrThrow(json["category"]),
    tags: json["tags"] == null ? null : TagService.values.fromNumbers(List<int>.from(json["tags"])),
    options: json["options"] == null ? null : <UServiceOption>[for (final dynamic x in json["options"]) UServiceOption.fromMap(x)],
    warrantyMonths: json["warrantyMonths"],
    waitMinutes: json["waitMinutes"],
    radiusKm: json["radiusKm"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (category != null) "category": category!.number,
    if (tags != null) "tags": tags!.numbers,
    if (options != null) "options": <dynamic>[for (final UServiceOption x in options!) x.toMap()],
    if (warrantyMonths != null) "warrantyMonths": warrantyMonths,
    if (waitMinutes != null) "waitMinutes": waitMinutes,
    if (radiusKm != null) "radiusKm": radiusKm,
  };
}

class UJobParams {
  const UJobParams({
    this.field,
    this.tags,
    this.salaryFromMinor,
    this.salaryToMinor,
    this.experienceYears,
    this.languages,
    this.requirements,
    this.niceToHave,
    this.benefits,
    this.startAt,
  });

  final JobField? field;
  final List<TagJob>? tags;
  final int? salaryFromMinor;
  final int? salaryToMinor;
  final int? experienceYears;
  final List<LanguageCode>? languages;
  final List<String>? requirements;
  final List<String>? niceToHave;
  final List<String>? benefits;
  final DateTime? startAt;

  factory UJobParams.fromMap(Map<String, dynamic> json) => UJobParams(
    field: json["field"] == null ? null : JobField.values.fromNumericIdOrThrow(json["field"]),
    tags: json["tags"] == null ? null : TagJob.values.fromNumbers(List<int>.from(json["tags"])),
    salaryFromMinor: json["salaryFromMinor"],
    salaryToMinor: json["salaryToMinor"],
    experienceYears: json["experienceYears"],
    languages: json["languages"] == null ? null : LanguageCode.values.fromNumbers(List<int>.from(json["languages"])),
    requirements: json["requirements"] == null ? null : List<String>.from(json["requirements"]),
    niceToHave: json["niceToHave"] == null ? null : List<String>.from(json["niceToHave"]),
    benefits: json["benefits"] == null ? null : List<String>.from(json["benefits"]),
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (field != null) "field": field!.number,
    if (tags != null) "tags": tags!.numbers,
    if (salaryFromMinor != null) "salaryFromMinor": salaryFromMinor,
    if (salaryToMinor != null) "salaryToMinor": salaryToMinor,
    if (experienceYears != null) "experienceYears": experienceYears,
    if (languages != null) "languages": languages!.numbers,
    if (requirements != null) "requirements": requirements,
    if (niceToHave != null) "niceToHave": niceToHave,
    if (benefits != null) "benefits": benefits,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
  };
}

class UJobApplicationCreateParams {
  const UJobApplicationCreateParams({
    required this.listingId,
    this.message = "",
    this.expectedSalaryMinor,
    this.startAt,
    this.experienceYears,
    this.languages,
    this.workPermit = false,
    this.mediaIds,
  });

  final String listingId;
  final String message;
  final int? expectedSalaryMinor;
  final DateTime? startAt;
  final int? experienceYears;
  final List<LanguageCode>? languages;
  final bool workPermit;
  final List<String>? mediaIds;

  factory UJobApplicationCreateParams.fromMap(Map<String, dynamic> json) => UJobApplicationCreateParams(
    listingId: json["listingId"],
    message: json["message"] ?? "",
    expectedSalaryMinor: json["expectedSalaryMinor"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    experienceYears: json["experienceYears"],
    languages: json["languages"] == null ? null : LanguageCode.values.fromNumbers(List<int>.from(json["languages"])),
    workPermit: json["workPermit"] ?? false,
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "listingId": listingId,
    "message": message,
    if (expectedSalaryMinor != null) "expectedSalaryMinor": expectedSalaryMinor,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (experienceYears != null) "experienceYears": experienceYears,
    if (languages != null) "languages": languages!.numbers,
    "workPermit": workPermit,
    if (mediaIds != null) "mediaIds": mediaIds,
  };
}

class UJobApplicationReadParams {
  const UJobApplicationReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.listingId,
    this.organizationId,
    this.received = false,
    this.selectorArgs = const UJobApplicationSelectorArgs(),
    this.automotive,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagJobApplication>? tags;
  final List<String> ids;
  final String? listingId;
  final String? organizationId;
  final bool received;
  final UJobApplicationSelectorArgs selectorArgs;
  final bool? automotive;

  factory UJobApplicationReadParams.fromMap(Map<String, dynamic> json) => UJobApplicationReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagJobApplication.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    received: json["received"] ?? false,
    selectorArgs: json["selectorArgs"] == null ? const UJobApplicationSelectorArgs() : UJobApplicationSelectorArgs.fromMap(json["selectorArgs"]),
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
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    "received": received,
    "selectorArgs": selectorArgs.toMap(),
    if (automotive != null) "automotive": automotive,
  };
}

class UJobApplicationUpdateParams {
  const UJobApplicationUpdateParams({
    required this.id,
    this.status,
    this.employerNote,
  });

  final String id;
  final TagJobApplication? status;
  final String? employerNote;

  factory UJobApplicationUpdateParams.fromMap(Map<String, dynamic> json) => UJobApplicationUpdateParams(
    id: json["id"],
    status: json["status"] == null ? null : TagJobApplication.values.fromNumericIdOrThrow(json["status"]),
    employerNote: json["employerNote"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (status != null) "status": status!.number,
    if (employerNote != null) "employerNote": employerNote,
  };
}

class UOfferCreateParams {
  const UOfferCreateParams({
    required this.tags,
    required this.listingId,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.amountMinor = 0,
    this.validHours = 48,
    this.message,
    this.swapListingId,
    this.swapValueMinor,
  });

  final List<TagOffer> tags;
  final String listingId;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final int amountMinor;
  final int validHours;
  final String? message;
  final String? swapListingId;
  final int? swapValueMinor;

  factory UOfferCreateParams.fromMap(Map<String, dynamic> json) => UOfferCreateParams(
    tags: TagOffer.values.fromNumbers(List<int>.from(json["tags"])),
    listingId: json["listingId"],
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    amountMinor: json["amountMinor"] ?? 0,
    validHours: json["validHours"] ?? 48,
    message: json["message"],
    swapListingId: json["swapListingId"],
    swapValueMinor: json["swapValueMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "listingId": listingId,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    "amountMinor": amountMinor,
    "validHours": validHours,
    if (message != null) "message": message,
    if (swapListingId != null) "swapListingId": swapListingId,
    if (swapValueMinor != null) "swapValueMinor": swapValueMinor,
  };
}

class UOfferReadParams {
  const UOfferReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.listingId,
    this.selling = false,
    this.selectorArgs = const UOfferSelectorArgs(),
    this.automotive,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagOffer>? tags;
  final List<String> ids;
  final String? listingId;
  final bool selling;
  final UOfferSelectorArgs selectorArgs;
  final bool? automotive;

  factory UOfferReadParams.fromMap(Map<String, dynamic> json) => UOfferReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagOffer.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    listingId: json["listingId"],
    selling: json["selling"] ?? false,
    selectorArgs: json["selectorArgs"] == null ? const UOfferSelectorArgs() : UOfferSelectorArgs.fromMap(json["selectorArgs"]),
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
    if (listingId != null) "listingId": listingId,
    "selling": selling,
    "selectorArgs": selectorArgs.toMap(),
    if (automotive != null) "automotive": automotive,
  };
}

class UOfferUpdateParams {
  const UOfferUpdateParams({
    required this.id,
    this.detail1,
    this.detail2,
    this.addTags,
    this.removeTags,
    this.tags,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.status,
    this.amountMinor,
    this.validHours = 48,
    this.message,
    this.swapValueMinor,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagOffer>? addTags;
  final List<TagOffer>? removeTags;
  final List<TagOffer>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final TagOffer? status;
  final int? amountMinor;
  final int validHours;
  final String? message;
  final int? swapValueMinor;

  factory UOfferUpdateParams.fromMap(Map<String, dynamic> json) => UOfferUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagOffer.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagOffer.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagOffer.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    status: json["status"] == null ? null : TagOffer.values.fromNumericIdOrThrow(json["status"]),
    amountMinor: json["amountMinor"],
    validHours: json["validHours"] ?? 48,
    message: json["message"],
    swapValueMinor: json["swapValueMinor"],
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
    if (status != null) "status": status!.number,
    if (amountMinor != null) "amountMinor": amountMinor,
    "validHours": validHours,
    if (message != null) "message": message,
    if (swapValueMinor != null) "swapValueMinor": swapValueMinor,
  };
}

class UListingDayRange {
  const UListingDayRange({
    required this.from,
    required this.to,
    this.unitId,
    this.weekdays,
    this.status,
    this.amountMinor,
    this.percent,
    this.minCount,
    this.capacity,
    this.title,
    this.reset = false,
  });

  final DateTime from;
  final DateTime to;
  final String? unitId;
  final List<int>? weekdays;
  final TagListingDay? status;
  final int? amountMinor;
  final int? percent;
  final int? minCount;
  final int? capacity;
  final String? title;
  final bool reset;

  factory UListingDayRange.fromMap(Map<String, dynamic> json) => UListingDayRange(
    from: DateTime.parse(json["from"]),
    to: DateTime.parse(json["to"]),
    unitId: json["unitId"],
    weekdays: json["weekdays"] == null ? null : List<int>.from(json["weekdays"]),
    status: json["status"] == null ? null : TagListingDay.values.fromNumericIdOrThrow(json["status"]),
    amountMinor: json["amountMinor"],
    percent: json["percent"],
    minCount: json["minCount"],
    capacity: json["capacity"],
    title: json["title"],
    reset: json["reset"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "from": from.toIso8601String(),
    "to": to.toIso8601String(),
    if (unitId != null) "unitId": unitId,
    if (weekdays != null) "weekdays": weekdays,
    if (status != null) "status": status!.number,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (percent != null) "percent": percent,
    if (minCount != null) "minCount": minCount,
    if (capacity != null) "capacity": capacity,
    if (title != null) "title": title,
    "reset": reset,
  };
}

class ULeaseTerm {
  const ULeaseTerm({
    required this.amountMinor,
    this.months = 1,
  });

  final int amountMinor;
  final int months;

  factory ULeaseTerm.fromMap(Map<String, dynamic> json) => ULeaseTerm(
    amountMinor: json["amountMinor"],
    months: json["months"] ?? 1,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "amountMinor": amountMinor,
    "months": months,
  };
}

class UBookingExtra {
  const UBookingExtra({
    required this.code,
    required this.title,
    this.kind = BookingExtraKind.equipment,
    this.amountMinor = 0,
    this.perPeriod = false,
    this.maxCount = 1,
    this.deductibleMinor,
    this.description,
  });

  final String code;
  final String title;
  final BookingExtraKind kind;
  final int amountMinor;
  final bool perPeriod;
  final int maxCount;
  final int? deductibleMinor;
  final String? description;

  factory UBookingExtra.fromMap(Map<String, dynamic> json) => UBookingExtra(
    code: json["code"],
    title: json["title"],
    kind: json["kind"] == null ? BookingExtraKind.equipment : BookingExtraKind.values.fromNumericIdOrThrow(json["kind"]),
    amountMinor: json["amountMinor"] ?? 0,
    perPeriod: json["perPeriod"] ?? false,
    maxCount: json["maxCount"] ?? 1,
    deductibleMinor: json["deductibleMinor"],
    description: json["description"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "code": code,
    "title": title,
    "kind": kind.number,
    "amountMinor": amountMinor,
    "perPeriod": perPeriod,
    "maxCount": maxCount,
    if (deductibleMinor != null) "deductibleMinor": deductibleMinor,
    if (description != null) "description": description,
  };
}

class UDrivingRules {
  const UDrivingRules({
    this.licenceRequired = false,
    this.minAge,
    this.minLicenceMonths,
    this.includedKm,
    this.extraKmMinor,
    this.graceMinutes = 60,
    this.fineFeeMinor,
    this.fuel,
  });

  final bool licenceRequired;
  final int? minAge;
  final int? minLicenceMonths;
  final int? includedKm;
  final int? extraKmMinor;
  final int graceMinutes;
  final int? fineFeeMinor;
  final FuelPolicy? fuel;

  factory UDrivingRules.fromMap(Map<String, dynamic> json) => UDrivingRules(
    licenceRequired: json["licenceRequired"] ?? false,
    minAge: json["minAge"],
    minLicenceMonths: json["minLicenceMonths"],
    includedKm: json["includedKm"],
    extraKmMinor: json["extraKmMinor"],
    graceMinutes: json["graceMinutes"] ?? 60,
    fineFeeMinor: json["fineFeeMinor"],
    fuel: json["fuel"] == null ? null : FuelPolicy.values.fromNumericIdOrThrow(json["fuel"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "licenceRequired": licenceRequired,
    if (minAge != null) "minAge": minAge,
    if (minLicenceMonths != null) "minLicenceMonths": minLicenceMonths,
    if (includedKm != null) "includedKm": includedKm,
    if (extraKmMinor != null) "extraKmMinor": extraKmMinor,
    "graceMinutes": graceMinutes,
    if (fineFeeMinor != null) "fineFeeMinor": fineFeeMinor,
    if (fuel != null) "fuel": fuel!.number,
  };
}

class URideSpot {
  const URideSpot({
    required this.title,
    required this.latitude,
    required this.longitude,
  });

  final String title;
  final double latitude;
  final double longitude;

  factory URideSpot.fromMap(Map<String, dynamic> json) => URideSpot(
    title: json["title"],
    latitude: (json["latitude"] as num).toDouble(),
    longitude: (json["longitude"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "latitude": latitude,
    "longitude": longitude,
  };
}

class URideRules {
  const URideRules({
    this.unlockMinor = 0,
    this.pauseMinuteMinor = 0,
    this.dayCapMinor,
    this.holdMinutes = 15,
    this.zone = const <UGeoPointData>[],
    this.spots = const <URideSpot>[],
  });

  final int unlockMinor;
  final int pauseMinuteMinor;
  final int? dayCapMinor;
  final int holdMinutes;
  final List<UGeoPointData> zone;
  final List<URideSpot> spots;

  factory URideRules.fromMap(Map<String, dynamic> json) => URideRules(
    unlockMinor: json["unlockMinor"] ?? 0,
    pauseMinuteMinor: json["pauseMinuteMinor"] ?? 0,
    dayCapMinor: json["dayCapMinor"],
    holdMinutes: json["holdMinutes"] ?? 15,
    zone: json["zone"] == null ? const <UGeoPointData>[] : <UGeoPointData>[for (final dynamic x in json["zone"]) UGeoPointData.fromMap(x)],
    spots: json["spots"] == null ? const <URideSpot>[] : <URideSpot>[for (final dynamic x in json["spots"]) URideSpot.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "unlockMinor": unlockMinor,
    "pauseMinuteMinor": pauseMinuteMinor,
    if (dayCapMinor != null) "dayCapMinor": dayCapMinor,
    "holdMinutes": holdMinutes,
    "zone": <dynamic>[for (final UGeoPointData x in zone) x.toMap()],
    "spots": <dynamic>[for (final URideSpot x in spots) x.toMap()],
  };
}

class UVehicleEvent {
  const UVehicleEvent({
    required this.at,
    this.kind = VehicleEventKind.service,
    this.mileageKm,
    this.note,
    this.fromApp = false,
  });

  final DateTime at;
  final VehicleEventKind kind;
  final int? mileageKm;
  final String? note;
  final bool fromApp;

  factory UVehicleEvent.fromMap(Map<String, dynamic> json) => UVehicleEvent(
    at: DateTime.parse(json["at"]),
    kind: json["kind"] == null ? VehicleEventKind.service : VehicleEventKind.values.fromNumericIdOrThrow(json["kind"]),
    mileageKm: json["mileageKm"],
    note: json["note"],
    fromApp: json["fromApp"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "at": at.toIso8601String(),
    "kind": kind.number,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (note != null) "note": note,
    "fromApp": fromApp,
  };
}

class UVehicleFilter {
  const UVehicleFilter({
    this.tags,
    this.brand,
    this.model,
    this.minYear,
    this.maxYear,
    this.minMileageKm,
    this.maxMileageKm,
    this.minSeats,
    this.inspected = false,
    this.noDeposit = false,
    this.features,
  });

  final List<TagVehicle>? tags;
  final String? brand;
  final String? model;
  final int? minYear;
  final int? maxYear;
  final int? minMileageKm;
  final int? maxMileageKm;
  final int? minSeats;
  final bool inspected;
  final bool noDeposit;
  final List<VehicleFeature>? features;

  factory UVehicleFilter.fromMap(Map<String, dynamic> json) => UVehicleFilter(
    tags: json["tags"] == null ? null : TagVehicle.values.fromNumbers(List<int>.from(json["tags"])),
    brand: json["brand"],
    model: json["model"],
    minYear: json["minYear"],
    maxYear: json["maxYear"],
    minMileageKm: json["minMileageKm"],
    maxMileageKm: json["maxMileageKm"],
    minSeats: json["minSeats"],
    inspected: json["inspected"] ?? false,
    noDeposit: json["noDeposit"] ?? false,
    features: json["features"] == null ? null : VehicleFeature.values.fromNumbers(List<int>.from(json["features"])),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (tags != null) "tags": tags!.numbers,
    if (brand != null) "brand": brand,
    if (model != null) "model": model,
    if (minYear != null) "minYear": minYear,
    if (maxYear != null) "maxYear": maxYear,
    if (minMileageKm != null) "minMileageKm": minMileageKm,
    if (maxMileageKm != null) "maxMileageKm": maxMileageKm,
    if (minSeats != null) "minSeats": minSeats,
    "inspected": inspected,
    "noDeposit": noDeposit,
    if (features != null) "features": features!.numbers,
  };
}

class UListingVehicleParams {
  const UListingVehicleParams({
    this.vehicleId,
    this.tags,
    this.brand,
    this.model,
    this.trim,
    this.color,
    this.year,
    this.mileageKm,
    this.seats,
    this.doors,
    this.powerHp,
    this.engineCc,
    this.rangeKm,
    this.luggage,
    this.consumption,
    this.licencePlate,
    this.vin,
    this.yearlyTaxMinor,
    this.yearlyInsuranceMinor,
    this.yearlyServiceMinor,
    this.features,
    this.history,
  });

  final String? vehicleId;
  final List<TagVehicle>? tags;
  final String? brand;
  final String? model;
  final String? trim;
  final String? color;
  final int? year;
  final int? mileageKm;
  final int? seats;
  final int? doors;
  final int? powerHp;
  final int? engineCc;
  final int? rangeKm;
  final int? luggage;
  final double? consumption;
  final String? licencePlate;
  final String? vin;
  final int? yearlyTaxMinor;
  final int? yearlyInsuranceMinor;
  final int? yearlyServiceMinor;
  final List<VehicleFeature>? features;
  final List<UVehicleEvent>? history;

  factory UListingVehicleParams.fromMap(Map<String, dynamic> json) => UListingVehicleParams(
    vehicleId: json["vehicleId"],
    tags: json["tags"] == null ? null : TagVehicle.values.fromNumbers(List<int>.from(json["tags"])),
    brand: json["brand"],
    model: json["model"],
    trim: json["trim"],
    color: json["color"],
    year: json["year"],
    mileageKm: json["mileageKm"],
    seats: json["seats"],
    doors: json["doors"],
    powerHp: json["powerHp"],
    engineCc: json["engineCc"],
    rangeKm: json["rangeKm"],
    luggage: json["luggage"],
    consumption: json["consumption"] == null ? null : (json["consumption"] as num).toDouble(),
    licencePlate: json["licencePlate"],
    vin: json["vin"],
    yearlyTaxMinor: json["yearlyTaxMinor"],
    yearlyInsuranceMinor: json["yearlyInsuranceMinor"],
    yearlyServiceMinor: json["yearlyServiceMinor"],
    features: json["features"] == null ? null : VehicleFeature.values.fromNumbers(List<int>.from(json["features"])),
    history: json["history"] == null ? null : <UVehicleEvent>[for (final dynamic x in json["history"]) UVehicleEvent.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (vehicleId != null) "vehicleId": vehicleId,
    if (tags != null) "tags": tags!.numbers,
    if (brand != null) "brand": brand,
    if (model != null) "model": model,
    if (trim != null) "trim": trim,
    if (color != null) "color": color,
    if (year != null) "year": year,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (seats != null) "seats": seats,
    if (doors != null) "doors": doors,
    if (powerHp != null) "powerHp": powerHp,
    if (engineCc != null) "engineCc": engineCc,
    if (rangeKm != null) "rangeKm": rangeKm,
    if (luggage != null) "luggage": luggage,
    if (consumption != null) "consumption": consumption,
    if (licencePlate != null) "licencePlate": licencePlate,
    if (vin != null) "vin": vin,
    if (yearlyTaxMinor != null) "yearlyTaxMinor": yearlyTaxMinor,
    if (yearlyInsuranceMinor != null) "yearlyInsuranceMinor": yearlyInsuranceMinor,
    if (yearlyServiceMinor != null) "yearlyServiceMinor": yearlyServiceMinor,
    if (features != null) "features": features!.numbers,
    if (history != null) "history": <dynamic>[for (final UVehicleEvent x in history!) x.toMap()],
  };
}

class UAuctionCreateParams {
  const UAuctionCreateParams({
    required this.listingId,
    required this.startMinor,
    this.startAt,
    this.days = 7,
    this.stepMinor,
    this.reserveMinor,
  });

  final String listingId;
  final int startMinor;
  final DateTime? startAt;
  final int days;
  final int? stepMinor;
  final int? reserveMinor;

  factory UAuctionCreateParams.fromMap(Map<String, dynamic> json) => UAuctionCreateParams(
    listingId: json["listingId"],
    startMinor: json["startMinor"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    days: json["days"] ?? 7,
    stepMinor: json["stepMinor"],
    reserveMinor: json["reserveMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "listingId": listingId,
    "startMinor": startMinor,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    "days": days,
    if (stepMinor != null) "stepMinor": stepMinor,
    if (reserveMinor != null) "reserveMinor": reserveMinor,
  };
}

class UAuctionReadParams {
  const UAuctionReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.listingId,
    this.country,
    this.mine = false,
    this.selling = false,
    this.upcoming = false,
    this.bids = false,
    this.listing,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagAuction>? tags;
  final List<String> ids;
  final String? listingId;
  final CountryCode? country;
  final bool mine;
  final bool selling;
  final bool upcoming;
  final bool bids;
  final UListingSelectorArgs? listing;

  factory UAuctionReadParams.fromMap(Map<String, dynamic> json) => UAuctionReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagAuction.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    listingId: json["listingId"],
    country: json["country"] == null ? null : CountryCode.values.fromNumericIdOrThrow(json["country"]),
    mine: json["mine"] ?? false,
    selling: json["selling"] ?? false,
    upcoming: json["upcoming"] ?? false,
    bids: json["bids"] ?? false,
    listing: json["listing"] == null ? null : UListingSelectorArgs.fromMap(json["listing"]),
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
    if (listingId != null) "listingId": listingId,
    if (country != null) "country": country!.number,
    "mine": mine,
    "selling": selling,
    "upcoming": upcoming,
    "bids": bids,
    if (listing != null) "listing": listing!.toMap(),
  };
}

class UAuctionUpdateParams {
  const UAuctionUpdateParams({
    required this.id,
    this.amountMinor,
    this.automatic = false,
    this.cancel,
  });

  final String id;
  final int? amountMinor;
  final bool automatic;
  final bool? cancel;

  factory UAuctionUpdateParams.fromMap(Map<String, dynamic> json) => UAuctionUpdateParams(
    id: json["id"],
    amountMinor: json["amountMinor"],
    automatic: json["automatic"] ?? false,
    cancel: json["cancel"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (amountMinor != null) "amountMinor": amountMinor,
    "automatic": automatic,
    if (cancel != null) "cancel": cancel,
  };
}
