part of "../data.dart";

class UListingResponse {
  const UListingResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.publicId,
    required this.title,
    required this.transaction,
    required this.country,
    required this.currency,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.amountMinor,
    this.regionId,
    this.latitude,
    this.longitude,
    this.organizationId,
    this.branchId,
    this.contact,
    this.organizationTitle,
    this.publishedAt,
    this.expiresAt,
    this.region,
    this.property,
    this.service,
    this.job,
    this.stats,
    this.rating,
    this.estimateMinor,
    this.calendar,
    this.quote,
    this.media,
    this.prices,
    this.units,
    this.progress,
    this.propertyId,
  });

  final UListingJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagListing> tags;
  final String publicId;
  final String title;
  final ListingTransaction transaction;
  final CountryCode country;
  final CurrencyCode currency;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? amountMinor;
  final String? regionId;
  final double? latitude;
  final double? longitude;
  final String? organizationId;
  final String? branchId;
  final UUserResponse? contact;
  final String? organizationTitle;
  final DateTime? publishedAt;
  final DateTime? expiresAt;
  final URegionResponse? region;
  final UPropertyResponse? property;
  final UServiceResponse? service;
  final UJobResponse? job;
  final UListingStatTotals? stats;
  final UListingRating? rating;
  final int? estimateMinor;
  final UListingCalendarResponse? calendar;
  final UBookingQuoteResponse? quote;
  final List<UMediaResponse>? media;
  final List<UListingPriceResponse>? prices;
  final List<UListingUnitResponse>? units;
  final List<UListingProgressResponse>? progress;
  final String? propertyId; // no longer in the server contract; kept (G24)

  factory UListingResponse.fromMap(Map<String, dynamic> json) => UListingResponse(
    jsonData: UListingJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagListing.values.fromNumbers(List<int>.from(json["tags"])),
    publicId: json["publicId"],
    title: json["title"],
    transaction: ListingTransaction.values.fromNumericIdOrThrow(json["transaction"]),
    country: CountryCode.values.fromNumericIdOrThrow(json["country"]),
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    amountMinor: json["amountMinor"],
    regionId: json["regionId"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    organizationId: json["organizationId"],
    branchId: json["branchId"],
    contact: json["contact"] == null ? null : UUserResponse.fromMap(json["contact"]),
    organizationTitle: json["organizationTitle"],
    publishedAt: json["publishedAt"] == null ? null : DateTime.parse(json["publishedAt"]),
    expiresAt: json["expiresAt"] == null ? null : DateTime.parse(json["expiresAt"]),
    region: json["region"] == null ? null : URegionResponse.fromMap(json["region"]),
    property: json["property"] == null ? null : UPropertyResponse.fromMap(json["property"]),
    service: json["service"] == null ? null : UServiceResponse.fromMap(json["service"]),
    job: json["job"] == null ? null : UJobResponse.fromMap(json["job"]),
    stats: json["stats"] == null ? null : UListingStatTotals.fromMap(json["stats"]),
    rating: json["rating"] == null ? null : UListingRating.fromMap(json["rating"]),
    estimateMinor: json["estimateMinor"],
    calendar: json["calendar"] == null ? null : UListingCalendarResponse.fromMap(json["calendar"]),
    quote: json["quote"] == null ? null : UBookingQuoteResponse.fromMap(json["quote"]),
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
    prices: json["prices"] == null ? null : <UListingPriceResponse>[for (final dynamic x in json["prices"]) UListingPriceResponse.fromMap(x)],
    units: json["units"] == null ? null : <UListingUnitResponse>[for (final dynamic x in json["units"]) UListingUnitResponse.fromMap(x)],
    progress: json["progress"] == null ? null : <UListingProgressResponse>[for (final dynamic x in json["progress"]) UListingProgressResponse.fromMap(x)],
    propertyId: json["propertyId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "publicId": publicId,
    "title": title,
    "transaction": transaction.number,
    "country": country.number,
    "currency": currency.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (regionId != null) "regionId": regionId,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (organizationId != null) "organizationId": organizationId,
    if (branchId != null) "branchId": branchId,
    if (contact != null) "contact": contact!.toMap(),
    if (organizationTitle != null) "organizationTitle": organizationTitle,
    if (publishedAt != null) "publishedAt": publishedAt!.toIso8601String(),
    if (expiresAt != null) "expiresAt": expiresAt!.toIso8601String(),
    if (region != null) "region": region!.toMap(),
    if (property != null) "property": property!.toMap(),
    if (service != null) "service": service!.toMap(),
    if (job != null) "job": job!.toMap(),
    if (stats != null) "stats": stats!.toMap(),
    if (rating != null) "rating": rating!.toMap(),
    if (estimateMinor != null) "estimateMinor": estimateMinor,
    if (calendar != null) "calendar": calendar!.toMap(),
    if (quote != null) "quote": quote!.toMap(),
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
    if (prices != null) "prices": <dynamic>[for (final UListingPriceResponse x in prices!) x.toMap()],
    if (units != null) "units": <dynamic>[for (final UListingUnitResponse x in units!) x.toMap()],
    if (progress != null) "progress": <dynamic>[for (final UListingProgressResponse x in progress!) x.toMap()],
    if (propertyId != null) "propertyId": propertyId,
  };
}

class UListingJson {
  const UListingJson({
    this.detail1 = "",
    this.detail2 = "",
    this.description = "",
    this.address,
    this.rejectionReason,
    this.depositMonths,
    this.minimumTermMonths,
    this.availability,
    this.availableFrom,
    this.included = const <ListingInclusion>[],
    this.fee,
    this.booking,
    this.faqs = const <UPlaceFaq>[],
    this.rules = const <String>[],
    this.requiredDocuments = const <String>[],
    this.announcements = const <UAnnouncement>[],
  });

  final String detail1;
  final String detail2;
  final String description;
  final String? address;
  final String? rejectionReason;
  final int? depositMonths;
  final int? minimumTermMonths;
  final ListingAvailability? availability;
  final DateTime? availableFrom;
  final List<ListingInclusion> included;
  final UWalletPayment? fee;
  final UBookingRules? booking;
  final List<UPlaceFaq> faqs;
  final List<String> rules;
  final List<String> requiredDocuments;
  final List<UAnnouncement> announcements;

  factory UListingJson.fromMap(Map<String, dynamic> json) => UListingJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    description: json["description"] ?? "",
    address: json["address"],
    rejectionReason: json["rejectionReason"],
    depositMonths: json["depositMonths"],
    minimumTermMonths: json["minimumTermMonths"],
    availability: json["availability"] == null ? null : ListingAvailability.values.fromNumericIdOrThrow(json["availability"]),
    availableFrom: json["availableFrom"] == null ? null : DateTime.parse(json["availableFrom"]),
    included: json["included"] == null ? const <ListingInclusion>[] : ListingInclusion.values.fromNumbers(List<int>.from(json["included"])),
    fee: json["fee"] == null ? null : UWalletPayment.fromMap(json["fee"]),
    booking: json["booking"] == null ? null : UBookingRules.fromMap(json["booking"]),
    faqs: json["faqs"] == null ? const <UPlaceFaq>[] : <UPlaceFaq>[for (final dynamic x in json["faqs"]) UPlaceFaq.fromMap(x)],
    rules: json["rules"] == null ? const <String>[] : List<String>.from(json["rules"]),
    requiredDocuments: json["requiredDocuments"] == null ? const <String>[] : List<String>.from(json["requiredDocuments"]),
    announcements: json["announcements"] == null ? const <UAnnouncement>[] : <UAnnouncement>[for (final dynamic x in json["announcements"]) UAnnouncement.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "description": description,
    if (address != null) "address": address,
    if (rejectionReason != null) "rejectionReason": rejectionReason,
    if (depositMonths != null) "depositMonths": depositMonths,
    if (minimumTermMonths != null) "minimumTermMonths": minimumTermMonths,
    if (availability != null) "availability": availability!.number,
    if (availableFrom != null) "availableFrom": availableFrom!.toIso8601String(),
    "included": included.numbers,
    if (fee != null) "fee": fee!.toMap(),
    if (booking != null) "booking": booking!.toMap(),
    "faqs": <dynamic>[for (final UPlaceFaq x in faqs) x.toMap()],
    "rules": rules,
    "requiredDocuments": requiredDocuments,
    "announcements": <dynamic>[for (final UAnnouncement x in announcements) x.toMap()],
  };
}

class UListingUnitJson {
  const UListingUnitJson({
    this.detail1 = "",
    this.detail2 = "",
    this.block,
    this.view,
    this.description,
    this.extraGuests,
    this.extraGuestMinor,
    this.depositMinor,
    this.booking,
    this.orientations = const <CompassDirection>[],
    this.rooms = const <UUnitRoom>[],
  });

  final String detail1;
  final String detail2;
  final String? block;
  final String? view;
  final String? description;
  final int? extraGuests;
  final int? extraGuestMinor;
  final int? depositMinor;
  final UBookingRules? booking;
  final List<CompassDirection> orientations;
  final List<UUnitRoom> rooms;

  factory UListingUnitJson.fromMap(Map<String, dynamic> json) => UListingUnitJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    block: json["block"],
    view: json["view"],
    description: json["description"],
    extraGuests: json["extraGuests"],
    extraGuestMinor: json["extraGuestMinor"],
    depositMinor: json["depositMinor"],
    booking: json["booking"] == null ? null : UBookingRules.fromMap(json["booking"]),
    orientations: json["orientations"] == null ? const <CompassDirection>[] : CompassDirection.values.fromNumbers(List<int>.from(json["orientations"])),
    rooms: json["rooms"] == null ? const <UUnitRoom>[] : <UUnitRoom>[for (final dynamic x in json["rooms"]) UUnitRoom.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (block != null) "block": block,
    if (view != null) "view": view,
    if (description != null) "description": description,
    if (extraGuests != null) "extraGuests": extraGuests,
    if (extraGuestMinor != null) "extraGuestMinor": extraGuestMinor,
    if (depositMinor != null) "depositMinor": depositMinor,
    if (booking != null) "booking": booking!.toMap(),
    "orientations": orientations.numbers,
    "rooms": <dynamic>[for (final UUnitRoom x in rooms) x.toMap()],
  };
}

class UListingProgressJson {
  const UListingProgressJson({
    this.detail1 = "",
    this.detail2 = "",
    this.note,
    this.supervisorNote,
    this.delayReason,
    this.stages = const <UProgressStage>[],
  });

  final String detail1;
  final String detail2;
  final String? note;
  final String? supervisorNote;
  final String? delayReason;
  final List<UProgressStage> stages;

  factory UListingProgressJson.fromMap(Map<String, dynamic> json) => UListingProgressJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    note: json["note"],
    supervisorNote: json["supervisorNote"],
    delayReason: json["delayReason"],
    stages: json["stages"] == null ? const <UProgressStage>[] : <UProgressStage>[for (final dynamic x in json["stages"]) UProgressStage.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (note != null) "note": note,
    if (supervisorNote != null) "supervisorNote": supervisorNote,
    if (delayReason != null) "delayReason": delayReason,
    "stages": <dynamic>[for (final UProgressStage x in stages) x.toMap()],
  };
}

class UServiceJson {
  const UServiceJson({
    this.detail1 = "",
    this.detail2 = "",
    this.options = const <UServiceOption>[],
  });

  final String detail1;
  final String detail2;
  final List<UServiceOption> options;

  factory UServiceJson.fromMap(Map<String, dynamic> json) => UServiceJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    options: json["options"] == null ? const <UServiceOption>[] : <UServiceOption>[for (final dynamic x in json["options"]) UServiceOption.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "options": <dynamic>[for (final UServiceOption x in options) x.toMap()],
  };
}

class UJobJson {
  const UJobJson({
    this.detail1 = "",
    this.detail2 = "",
    this.requirements = const <String>[],
    this.niceToHave = const <String>[],
    this.benefits = const <String>[],
    this.startAt,
  });

  final String detail1;
  final String detail2;
  final List<String> requirements;
  final List<String> niceToHave;
  final List<String> benefits;
  final DateTime? startAt;

  factory UJobJson.fromMap(Map<String, dynamic> json) => UJobJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    requirements: json["requirements"] == null ? const <String>[] : List<String>.from(json["requirements"]),
    niceToHave: json["niceToHave"] == null ? const <String>[] : List<String>.from(json["niceToHave"]),
    benefits: json["benefits"] == null ? const <String>[] : List<String>.from(json["benefits"]),
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "requirements": requirements,
    "niceToHave": niceToHave,
    "benefits": benefits,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
  };
}

class UJobApplicationJson {
  const UJobApplicationJson({
    this.detail1 = "",
    this.detail2 = "",
    this.message = "",
    this.employerNote,
  });

  final String detail1;
  final String detail2;
  final String message;
  final String? employerNote;

  factory UJobApplicationJson.fromMap(Map<String, dynamic> json) => UJobApplicationJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    message: json["message"] ?? "",
    employerNote: json["employerNote"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "message": message,
    if (employerNote != null) "employerNote": employerNote,
  };
}

class UOfferJson {
  const UOfferJson({
    this.detail1 = "",
    this.detail2 = "",
    this.rounds = const <UOfferRound>[],
  });

  final String detail1;
  final String detail2;
  final List<UOfferRound> rounds;

  factory UOfferJson.fromMap(Map<String, dynamic> json) => UOfferJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    rounds: json["rounds"] == null ? const <UOfferRound>[] : <UOfferRound>[for (final dynamic x in json["rounds"]) UOfferRound.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "rounds": <dynamic>[for (final UOfferRound x in rounds) x.toMap()],
  };
}

class UOfferRound {
  const UOfferRound({
    required this.fromSeller,
    required this.amountMinor,
    required this.createdAt,
    required this.expiresAt,
    this.terms = const <TagOffer>[],
    this.message,
  });

  final bool fromSeller;
  final int amountMinor;
  final DateTime createdAt;
  final DateTime expiresAt;
  final List<TagOffer> terms;
  final String? message;

  factory UOfferRound.fromMap(Map<String, dynamic> json) => UOfferRound(
    fromSeller: json["fromSeller"],
    amountMinor: json["amountMinor"],
    createdAt: DateTime.parse(json["createdAt"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    terms: json["terms"] == null ? const <TagOffer>[] : TagOffer.values.fromNumbers(List<int>.from(json["terms"])),
    message: json["message"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "fromSeller": fromSeller,
    "amountMinor": amountMinor,
    "createdAt": createdAt.toIso8601String(),
    "expiresAt": expiresAt.toIso8601String(),
    "terms": terms.numbers,
    if (message != null) "message": message,
  };
}

class UListingCalendarResponse {
  const UListingCalendarResponse({
    required this.days,
    required this.busy,
    this.slots,
    this.timeZone,
  });

  final List<UListingDayResponse> days;
  final List<UBusyRange> busy;
  final List<UBookingSlot>? slots;
  final String? timeZone;

  factory UListingCalendarResponse.fromMap(Map<String, dynamic> json) => UListingCalendarResponse(
    days: <UListingDayResponse>[for (final dynamic x in json["days"]) UListingDayResponse.fromMap(x)],
    busy: <UBusyRange>[for (final dynamic x in json["busy"]) UBusyRange.fromMap(x)],
    slots: json["slots"] == null ? null : <UBookingSlot>[for (final dynamic x in json["slots"]) UBookingSlot.fromMap(x)],
    timeZone: json["timeZone"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "days": <dynamic>[for (final UListingDayResponse x in days) x.toMap()],
    "busy": <dynamic>[for (final UBusyRange x in busy) x.toMap()],
    if (slots != null) "slots": <dynamic>[for (final UBookingSlot x in slots!) x.toMap()],
    if (timeZone != null) "timeZone": timeZone,
  };
}

class UListingDayResponse {
  const UListingDayResponse({
    required this.day,
    required this.tags,
    this.unitId,
    this.amountMinor,
    this.minCount,
    this.capacity,
    this.title,
  });

  final DateTime day;
  final List<TagListingDay> tags;
  final String? unitId;
  final int? amountMinor;
  final int? minCount;
  final int? capacity;
  final String? title;

  factory UListingDayResponse.fromMap(Map<String, dynamic> json) => UListingDayResponse(
    day: DateTime.parse(json["day"]),
    tags: TagListingDay.values.fromNumbers(List<int>.from(json["tags"])),
    unitId: json["unitId"],
    amountMinor: json["amountMinor"],
    minCount: json["minCount"],
    capacity: json["capacity"],
    title: json["title"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "day": day.toIso8601String(),
    "tags": tags.numbers,
    if (unitId != null) "unitId": unitId,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (minCount != null) "minCount": minCount,
    if (capacity != null) "capacity": capacity,
    if (title != null) "title": title,
  };
}

class UBookingQuoteResponse {
  const UBookingQuoteResponse({
    required this.startAt,
    required this.endAt,
    required this.count,
    required this.lines,
    required this.totalMinor,
    this.unitId,
  });

  final DateTime startAt;
  final DateTime endAt;
  final int count;
  final List<UDealLine> lines;
  final int totalMinor;
  final String? unitId;

  factory UBookingQuoteResponse.fromMap(Map<String, dynamic> json) => UBookingQuoteResponse(
    startAt: DateTime.parse(json["startAt"]),
    endAt: DateTime.parse(json["endAt"]),
    count: json["count"],
    lines: <UDealLine>[for (final dynamic x in json["lines"]) UDealLine.fromMap(x)],
    totalMinor: json["totalMinor"],
    unitId: json["unitId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "startAt": startAt.toIso8601String(),
    "endAt": endAt.toIso8601String(),
    "count": count,
    "lines": <dynamic>[for (final UDealLine x in lines) x.toMap()],
    "totalMinor": totalMinor,
    if (unitId != null) "unitId": unitId,
  };
}

class UListingUnitResponse {
  const UListingUnitResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.code,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.title,
    this.quantity = 0,
    this.capacity,
    this.floor,
    this.bedrooms,
    this.areaM2,
    this.amountMinor,
    this.parentId,
    this.quote,
    this.media,
  });

  final UListingUnitJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagListingUnit> tags;
  final String code;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? title;
  final int quantity;
  final int? capacity;
  final int? floor;
  final int? bedrooms;
  final double? areaM2;
  final int? amountMinor;
  final String? parentId;
  final UBookingQuoteResponse? quote;
  final List<UMediaResponse>? media;

  factory UListingUnitResponse.fromMap(Map<String, dynamic> json) => UListingUnitResponse(
    jsonData: UListingUnitJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagListingUnit.values.fromNumbers(List<int>.from(json["tags"])),
    code: json["code"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    title: json["title"],
    quantity: json["quantity"] ?? 0,
    capacity: json["capacity"],
    floor: json["floor"],
    bedrooms: json["bedrooms"],
    areaM2: json["areaM2"] == null ? null : (json["areaM2"] as num).toDouble(),
    amountMinor: json["amountMinor"],
    parentId: json["parentId"],
    quote: json["quote"] == null ? null : UBookingQuoteResponse.fromMap(json["quote"]),
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "code": code,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (title != null) "title": title,
    "quantity": quantity,
    if (capacity != null) "capacity": capacity,
    if (floor != null) "floor": floor,
    if (bedrooms != null) "bedrooms": bedrooms,
    if (areaM2 != null) "areaM2": areaM2,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (parentId != null) "parentId": parentId,
    if (quote != null) "quote": quote!.toMap(),
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UListingProgressResponse {
  const UListingProgressResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.percent,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.approvedAt,
    this.approverId,
    this.media,
  });

  final UListingProgressJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagListingProgress> tags;
  final int percent;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final DateTime? approvedAt;
  final String? approverId;
  final List<UMediaResponse>? media;

  factory UListingProgressResponse.fromMap(Map<String, dynamic> json) => UListingProgressResponse(
    jsonData: UListingProgressJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagListingProgress.values.fromNumbers(List<int>.from(json["tags"])),
    percent: json["percent"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    approvedAt: json["approvedAt"] == null ? null : DateTime.parse(json["approvedAt"]),
    approverId: json["approverId"],
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "percent": percent,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (approvedAt != null) "approvedAt": approvedAt!.toIso8601String(),
    if (approverId != null) "approverId": approverId,
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UListingPriceResponse {
  const UListingPriceResponse({
    required this.tags,
    required this.amountMinor,
    required this.currency,
    required this.createdAt,
  });

  final List<TagListingPrice> tags;
  final int amountMinor;
  final CurrencyCode currency;
  final DateTime createdAt;

  factory UListingPriceResponse.fromMap(Map<String, dynamic> json) => UListingPriceResponse(
    tags: TagListingPrice.values.fromNumbers(List<int>.from(json["tags"])),
    amountMinor: json["amountMinor"],
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    createdAt: DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "amountMinor": amountMinor,
    "currency": currency.number,
    "createdAt": createdAt.toIso8601String(),
  };
}

class UListingInsightsResponse {
  const UListingInsightsResponse({
    this.days,
    this.total,
    this.previousTotal,
    this.similar,
    this.market,
  });

  final List<UListingStatDay>? days;
  final UListingStatTotals? total;
  final UListingStatTotals? previousTotal;
  final UListingSimilarStats? similar;
  final UListingMarketRange? market;

  factory UListingInsightsResponse.fromMap(Map<String, dynamic> json) => UListingInsightsResponse(
    days: json["days"] == null ? null : <UListingStatDay>[for (final dynamic x in json["days"]) UListingStatDay.fromMap(x)],
    total: json["total"] == null ? null : UListingStatTotals.fromMap(json["total"]),
    previousTotal: json["previousTotal"] == null ? null : UListingStatTotals.fromMap(json["previousTotal"]),
    similar: json["similar"] == null ? null : UListingSimilarStats.fromMap(json["similar"]),
    market: json["market"] == null ? null : UListingMarketRange.fromMap(json["market"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (days != null) "days": <dynamic>[for (final UListingStatDay x in days!) x.toMap()],
    if (total != null) "total": total!.toMap(),
    if (previousTotal != null) "previousTotal": previousTotal!.toMap(),
    if (similar != null) "similar": similar!.toMap(),
    if (market != null) "market": market!.toMap(),
  };
}

class UListingSummaryResponse {
  const UListingSummaryResponse({
    this.count = 0,
    this.prices,
    this.market,
    this.cells,
  });

  final int count;
  final UListingPriceSpread? prices;
  final UListingMarketRange? market;
  final List<UListingMapCell>? cells;

  factory UListingSummaryResponse.fromMap(Map<String, dynamic> json) => UListingSummaryResponse(
    count: json["count"] ?? 0,
    prices: json["prices"] == null ? null : UListingPriceSpread.fromMap(json["prices"]),
    market: json["market"] == null ? null : UListingMarketRange.fromMap(json["market"]),
    cells: json["cells"] == null ? null : <UListingMapCell>[for (final dynamic x in json["cells"]) UListingMapCell.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "count": count,
    if (prices != null) "prices": prices!.toMap(),
    if (market != null) "market": market!.toMap(),
    if (cells != null) "cells": <dynamic>[for (final UListingMapCell x in cells!) x.toMap()],
  };
}

class UServiceResponse {
  const UServiceResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.category,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
  });

  final UServiceJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagService> tags;
  final ServiceCategory category;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;

  factory UServiceResponse.fromMap(Map<String, dynamic> json) => UServiceResponse(
    jsonData: UServiceJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagService.values.fromNumbers(List<int>.from(json["tags"])),
    category: ServiceCategory.values.fromNumericIdOrThrow(json["category"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "category": category.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
  };
}

class UJobResponse {
  const UJobResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.field,
    required this.languages,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.salaryToMinor,
    this.experienceYears,
    this.applicants = 0,
  });

  final UJobJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagJob> tags;
  final JobField field;
  final List<LanguageCode> languages;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? salaryToMinor;
  final int? experienceYears;

  /// How many applied, withdrawn ones left out.
  final int applicants;

  factory UJobResponse.fromMap(Map<String, dynamic> json) => UJobResponse(
    jsonData: UJobJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagJob.values.fromNumbers(List<int>.from(json["tags"])),
    field: JobField.values.fromNumericIdOrThrow(json["field"]),
    languages: LanguageCode.values.fromNumbers(List<int>.from(json["languages"])),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    salaryToMinor: json["salaryToMinor"],
    experienceYears: json["experienceYears"],
    applicants: json["applicants"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "field": field.number,
    "languages": languages.numbers,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (salaryToMinor != null) "salaryToMinor": salaryToMinor,
    if (experienceYears != null) "experienceYears": experienceYears,
    "applicants": applicants,
  };
}

class UJobApplicationResponse {
  const UJobApplicationResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.listingId,
    required this.languages,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.expectedSalaryMinor,
    this.startAt,
    this.experienceYears,
    this.matchPercent,
    this.job,
    this.applicant,
    this.listing,
    this.media,
  });

  final UJobApplicationJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagJobApplication> tags;
  final String listingId;
  final List<LanguageCode> languages;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? expectedSalaryMinor;
  final DateTime? startAt;
  final int? experienceYears;
  final int? matchPercent;
  final UJobResponse? job;
  final UUserResponse? applicant;
  final UListingResponse? listing;
  final List<UMediaResponse>? media;

  factory UJobApplicationResponse.fromMap(Map<String, dynamic> json) => UJobApplicationResponse(
    jsonData: UJobApplicationJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagJobApplication.values.fromNumbers(List<int>.from(json["tags"])),
    listingId: json["listingId"],
    languages: LanguageCode.values.fromNumbers(List<int>.from(json["languages"])),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    expectedSalaryMinor: json["expectedSalaryMinor"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    experienceYears: json["experienceYears"],
    matchPercent: json["matchPercent"],
    job: json["job"] == null ? null : UJobResponse.fromMap(json["job"]),
    applicant: json["applicant"] == null ? null : UUserResponse.fromMap(json["applicant"]),
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "listingId": listingId,
    "languages": languages.numbers,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (expectedSalaryMinor != null) "expectedSalaryMinor": expectedSalaryMinor,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (experienceYears != null) "experienceYears": experienceYears,
    if (matchPercent != null) "matchPercent": matchPercent,
    if (job != null) "job": job!.toMap(),
    if (applicant != null) "applicant": applicant!.toMap(),
    if (listing != null) "listing": listing!.toMap(),
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UOfferResponse {
  const UOfferResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.listingId,
    required this.sellerId,
    required this.amountMinor,
    required this.currency,
    required this.expiresAt,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.listing,
    this.buyer,
    this.seller,
  });

  final UOfferJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagOffer> tags;
  final String listingId;
  final String sellerId;
  final int amountMinor;
  final CurrencyCode currency;
  final DateTime expiresAt;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final UListingResponse? listing;
  final UUserResponse? buyer;
  final UUserResponse? seller;

  factory UOfferResponse.fromMap(Map<String, dynamic> json) => UOfferResponse(
    jsonData: UOfferJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagOffer.values.fromNumbers(List<int>.from(json["tags"])),
    listingId: json["listingId"],
    sellerId: json["sellerId"],
    amountMinor: json["amountMinor"],
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
    buyer: json["buyer"] == null ? null : UUserResponse.fromMap(json["buyer"]),
    seller: json["seller"] == null ? null : UUserResponse.fromMap(json["seller"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "listingId": listingId,
    "sellerId": sellerId,
    "amountMinor": amountMinor,
    "currency": currency.number,
    "expiresAt": expiresAt.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (listing != null) "listing": listing!.toMap(),
    if (buyer != null) "buyer": buyer!.toMap(),
    if (seller != null) "seller": seller!.toMap(),
  };
}

class UListingStatTotals {
  const UListingStatTotals({
    this.views = 0,
    this.saves = 0,
    this.messages = 0,
    this.visitRequests = 0,
    this.phoneViews = 0,
  });

  final int views;
  final int saves;
  final int messages;
  final int visitRequests;
  final int phoneViews;

  factory UListingStatTotals.fromMap(Map<String, dynamic> json) => UListingStatTotals(
    views: json["views"] ?? 0,
    saves: json["saves"] ?? 0,
    messages: json["messages"] ?? 0,
    visitRequests: json["visitRequests"] ?? 0,
    phoneViews: json["phoneViews"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "views": views,
    "saves": saves,
    "messages": messages,
    "visitRequests": visitRequests,
    "phoneViews": phoneViews,
  };
}

class UListingRating {
  const UListingRating({
    this.average,
    this.count = 0,
  });

  final double? average;
  final int count;

  factory UListingRating.fromMap(Map<String, dynamic> json) => UListingRating(
    average: json["average"] == null ? null : (json["average"] as num).toDouble(),
    count: json["count"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (average != null) "average": average,
    "count": count,
  };
}

class UBusyRange {
  const UBusyRange({
    this.startAt,
    this.endAt,
    this.unitId,
    this.quantity = 0,
  });

  final DateTime? startAt;
  final DateTime? endAt;
  final String? unitId;
  final int quantity;

  factory UBusyRange.fromMap(Map<String, dynamic> json) => UBusyRange(
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    unitId: json["unitId"],
    quantity: json["quantity"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (endAt != null) "endAt": endAt!.toIso8601String(),
    if (unitId != null) "unitId": unitId,
    "quantity": quantity,
  };
}

class UBookingSlot {
  const UBookingSlot({
    required this.startAt,
    required this.endAt,
    required this.free,
  });

  final DateTime startAt;
  final DateTime endAt;
  final int free;

  factory UBookingSlot.fromMap(Map<String, dynamic> json) => UBookingSlot(
    startAt: DateTime.parse(json["startAt"]),
    endAt: DateTime.parse(json["endAt"]),
    free: json["free"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "startAt": startAt.toIso8601String(),
    "endAt": endAt.toIso8601String(),
    "free": free,
  };
}

class UListingStatDay {
  const UListingStatDay({
    required this.day,
    this.views = 0,
    this.saves = 0,
    this.messages = 0,
    this.visitRequests = 0,
    this.phoneViews = 0,
  });

  final DateTime day;
  final int views;
  final int saves;
  final int messages;
  final int visitRequests;
  final int phoneViews;

  factory UListingStatDay.fromMap(Map<String, dynamic> json) => UListingStatDay(
    day: DateTime.parse(json["day"]),
    views: json["views"] ?? 0,
    saves: json["saves"] ?? 0,
    messages: json["messages"] ?? 0,
    visitRequests: json["visitRequests"] ?? 0,
    phoneViews: json["phoneViews"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "day": day.toIso8601String(),
    "views": views,
    "saves": saves,
    "messages": messages,
    "visitRequests": visitRequests,
    "phoneViews": phoneViews,
  };
}

class UListingSimilarStats {
  const UListingSimilarStats({
    this.count = 0,
    this.averageAmountMinor,
    this.averageDailyViews = 0.0,
    this.averagePhotos = 0.0,
  });

  final int count;
  final int? averageAmountMinor;
  final double averageDailyViews;
  final double averagePhotos;

  factory UListingSimilarStats.fromMap(Map<String, dynamic> json) => UListingSimilarStats(
    count: json["count"] ?? 0,
    averageAmountMinor: json["averageAmountMinor"],
    averageDailyViews: json["averageDailyViews"] == null ? 0.0 : (json["averageDailyViews"] as num).toDouble(),
    averagePhotos: json["averagePhotos"] == null ? 0.0 : (json["averagePhotos"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "count": count,
    if (averageAmountMinor != null) "averageAmountMinor": averageAmountMinor,
    "averageDailyViews": averageDailyViews,
    "averagePhotos": averagePhotos,
  };
}

class UListingMarketRange {
  const UListingMarketRange({
    this.sampleCount = 0,
    this.medianAmountMinor = 0,
    this.areaSampleCount = 0,
    this.lowPerSquareMeterMinor,
    this.medianPerSquareMeterMinor,
    this.highPerSquareMeterMinor,
    this.months = const <UListingMarketMonth>[],
  });

  final int sampleCount;
  final int medianAmountMinor;
  final int areaSampleCount;
  final int? lowPerSquareMeterMinor;
  final int? medianPerSquareMeterMinor;
  final int? highPerSquareMeterMinor;
  final List<UListingMarketMonth> months;

  factory UListingMarketRange.fromMap(Map<String, dynamic> json) => UListingMarketRange(
    sampleCount: json["sampleCount"] ?? 0,
    medianAmountMinor: json["medianAmountMinor"] ?? 0,
    areaSampleCount: json["areaSampleCount"] ?? 0,
    lowPerSquareMeterMinor: json["lowPerSquareMeterMinor"],
    medianPerSquareMeterMinor: json["medianPerSquareMeterMinor"],
    highPerSquareMeterMinor: json["highPerSquareMeterMinor"],
    months: json["months"] == null ? const <UListingMarketMonth>[] : <UListingMarketMonth>[for (final dynamic x in json["months"]) UListingMarketMonth.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "sampleCount": sampleCount,
    "medianAmountMinor": medianAmountMinor,
    "areaSampleCount": areaSampleCount,
    if (lowPerSquareMeterMinor != null) "lowPerSquareMeterMinor": lowPerSquareMeterMinor,
    if (medianPerSquareMeterMinor != null) "medianPerSquareMeterMinor": medianPerSquareMeterMinor,
    if (highPerSquareMeterMinor != null) "highPerSquareMeterMinor": highPerSquareMeterMinor,
    "months": <dynamic>[for (final UListingMarketMonth x in months) x.toMap()],
  };
}

class UListingPriceSpread {
  const UListingPriceSpread({
    required this.currency,
    this.minAmountMinor = 0,
    this.maxAmountMinor = 0,
    this.steps = const <UListingPriceStep>[],
  });

  final CurrencyCode currency;
  final int minAmountMinor;
  final int maxAmountMinor;
  final List<UListingPriceStep> steps;

  factory UListingPriceSpread.fromMap(Map<String, dynamic> json) => UListingPriceSpread(
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    minAmountMinor: json["minAmountMinor"] ?? 0,
    maxAmountMinor: json["maxAmountMinor"] ?? 0,
    steps: json["steps"] == null ? const <UListingPriceStep>[] : <UListingPriceStep>[for (final dynamic x in json["steps"]) UListingPriceStep.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "currency": currency.number,
    "minAmountMinor": minAmountMinor,
    "maxAmountMinor": maxAmountMinor,
    "steps": <dynamic>[for (final UListingPriceStep x in steps) x.toMap()],
  };
}

class UListingMapCell {
  const UListingMapCell({
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.count = 0,
    this.minAmountMinor,
    this.publicId,
  });

  final double latitude;
  final double longitude;
  final int count;
  final int? minAmountMinor;
  final String? publicId;

  factory UListingMapCell.fromMap(Map<String, dynamic> json) => UListingMapCell(
    latitude: json["latitude"] == null ? 0.0 : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? 0.0 : (json["longitude"] as num).toDouble(),
    count: json["count"] ?? 0,
    minAmountMinor: json["minAmountMinor"],
    publicId: json["publicId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "latitude": latitude,
    "longitude": longitude,
    "count": count,
    if (minAmountMinor != null) "minAmountMinor": minAmountMinor,
    if (publicId != null) "publicId": publicId,
  };
}

class UListingMarketMonth {
  const UListingMarketMonth({
    required this.month,
    this.count = 0,
    this.medianAmountMinor,
    this.medianPerSquareMeterMinor,
  });

  final DateTime month;
  final int count;
  final int? medianAmountMinor;
  final int? medianPerSquareMeterMinor;

  factory UListingMarketMonth.fromMap(Map<String, dynamic> json) => UListingMarketMonth(
    month: DateTime.parse(json["month"]),
    count: json["count"] ?? 0,
    medianAmountMinor: json["medianAmountMinor"],
    medianPerSquareMeterMinor: json["medianPerSquareMeterMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "month": month.toIso8601String(),
    "count": count,
    if (medianAmountMinor != null) "medianAmountMinor": medianAmountMinor,
    if (medianPerSquareMeterMinor != null) "medianPerSquareMeterMinor": medianPerSquareMeterMinor,
  };
}

class UListingPriceStep {
  const UListingPriceStep({
    this.fromMinor = 0,
    this.toMinor = 0,
    this.count = 0,
  });

  final int fromMinor;
  final int toMinor;
  final int count;

  factory UListingPriceStep.fromMap(Map<String, dynamic> json) => UListingPriceStep(
    fromMinor: json["fromMinor"] ?? 0,
    toMinor: json["toMinor"] ?? 0,
    count: json["count"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "fromMinor": fromMinor,
    "toMinor": toMinor,
    "count": count,
  };
}
