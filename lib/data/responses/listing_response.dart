part of "../data.dart";

class UListingResponse {
  const UListingResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.publicId,
    required this.title,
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
    this.vehicle,
    this.inspection,
    this.auction,
  });

  final UListingJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagListing> tags;
  final String publicId;
  final String title;
  final TagCountry country;
  final TagCurrency currency;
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
  final UListingVehicleResponse? vehicle;
  final UInspectionReportResponse? inspection;
  final UAuctionResponse? auction;
  final String? propertyId; // no longer in the server contract; kept (G24)

  /// What it offers: a sale, a rent, a stay, ...
  TagListing get transaction => tags.where(TagListing.transactions.contains).firstOrNull ?? TagListing.sale;

  TagListing? get availability => tags.where(TagListing.availabilities.contains).firstOrNull;

  /// The costs the rent covers.
  List<TagListing> get included => tags.where(TagListing.inclusions.contains).toList();

  factory UListingResponse.fromMap(Map<String, dynamic> json) => UListingResponse(
    jsonData: UListingJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagListing.values.fromNumbers(List<int>.from(json["tags"])),
    publicId: json["publicId"],
    title: json["title"],
    country: TagCountry.values.fromNumericIdOrThrow(json["country"]),
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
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
    vehicle: json["vehicle"] == null ? null : UListingVehicleResponse.fromMap(json["vehicle"]),
    inspection: json["inspection"] == null ? null : UInspectionReportResponse.fromMap(json["inspection"]),
    auction: json["auction"] == null ? null : UAuctionResponse.fromMap(json["auction"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "publicId": publicId,
    "title": title,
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
    if (vehicle != null) "vehicle": vehicle!.toMap(),
    if (inspection != null) "inspection": inspection!.toMap(),
    if (auction != null) "auction": auction!.toMap(),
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
    this.availableFrom,
    this.fee,
    this.booking,
    this.faqs = const <UPlaceFaq>[],
    this.place,
    this.rules = const <String>[],
    this.requiredDocuments = const <String>[],
    this.announcements = const <UAnnouncement>[],
    this.leaseTerms = const <ULeaseTerm>[],
  });

  final String detail1;
  final String detail2;
  final String description;
  final String? address;
  final String? rejectionReason;
  final int? depositMonths;
  final int? minimumTermMonths;
  final DateTime? availableFrom;
  final UWalletPayment? fee;
  final UBookingRules? booking;
  final List<UPlaceFaq> faqs;
  final UPlaceInfo? place;
  final List<String> rules;
  final List<String> requiredDocuments;
  final List<UAnnouncement> announcements;
  final List<ULeaseTerm> leaseTerms;

  factory UListingJson.fromMap(Map<String, dynamic> json) => UListingJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    description: json["description"] ?? "",
    address: json["address"],
    rejectionReason: json["rejectionReason"],
    depositMonths: json["depositMonths"],
    minimumTermMonths: json["minimumTermMonths"],
    availableFrom: json["availableFrom"] == null ? null : DateTime.parse(json["availableFrom"]),
    fee: json["fee"] == null ? null : UWalletPayment.fromMap(json["fee"]),
    booking: json["booking"] == null ? null : UBookingRules.fromMap(json["booking"]),
    place: json["place"] == null ? null : UPlaceInfo.fromMap(json["place"]),
    faqs: json["faqs"] == null ? const <UPlaceFaq>[] : <UPlaceFaq>[for (final dynamic x in json["faqs"]) UPlaceFaq.fromMap(x)],
    rules: json["rules"] == null ? const <String>[] : List<String>.from(json["rules"]),
    requiredDocuments: json["requiredDocuments"] == null ? const <String>[] : List<String>.from(json["requiredDocuments"]),
    announcements: json["announcements"] == null ? const <UAnnouncement>[] : <UAnnouncement>[for (final dynamic x in json["announcements"]) UAnnouncement.fromMap(x)],
    leaseTerms: json["leaseTerms"] == null ? const <ULeaseTerm>[] : <ULeaseTerm>[for (final dynamic x in json["leaseTerms"]) ULeaseTerm.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "description": description,
    if (address != null) "address": address,
    if (rejectionReason != null) "rejectionReason": rejectionReason,
    if (depositMonths != null) "depositMonths": depositMonths,
    if (minimumTermMonths != null) "minimumTermMonths": minimumTermMonths,
    if (availableFrom != null) "availableFrom": availableFrom!.toIso8601String(),
    if (fee != null) "fee": fee!.toMap(),
    if (booking != null) "booking": booking!.toMap(),
    "place": place?.toMap(),
    "faqs": <dynamic>[for (final UPlaceFaq x in faqs) x.toMap()],
    "rules": rules,
    "requiredDocuments": requiredDocuments,
    "announcements": <dynamic>[for (final UAnnouncement x in announcements) x.toMap()],
    if (leaseTerms.isNotEmpty) "leaseTerms": <dynamic>[for (final ULeaseTerm x in leaseTerms) x.toMap()],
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
    this.rooms = const <UUnitRoom>[],
    this.mileageKm,
    this.nextServiceKm,
    this.batteryPercent,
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
  final List<UUnitRoom> rooms;
  final int? mileageKm;
  final int? nextServiceKm;
  final int? batteryPercent;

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
    rooms: json["rooms"] == null ? const <UUnitRoom>[] : <UUnitRoom>[for (final dynamic x in json["rooms"]) UUnitRoom.fromMap(x)],
    mileageKm: json["mileageKm"],
    nextServiceKm: json["nextServiceKm"],
    batteryPercent: json["batteryPercent"],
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
    "rooms": <dynamic>[for (final UUnitRoom x in rooms) x.toMap()],
    if (mileageKm != null) "mileageKm": mileageKm,
    if (nextServiceKm != null) "nextServiceKm": nextServiceKm,
    if (batteryPercent != null) "batteryPercent": batteryPercent,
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
    this.warrantyMonths,
    this.waitMinutes,
    this.radiusKm,
  });

  final String detail1;
  final String detail2;
  final List<UServiceOption> options;
  final int? warrantyMonths;
  final int? waitMinutes;
  final int? radiusKm;

  factory UServiceJson.fromMap(Map<String, dynamic> json) => UServiceJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    options: json["options"] == null ? const <UServiceOption>[] : <UServiceOption>[for (final dynamic x in json["options"]) UServiceOption.fromMap(x)],
    warrantyMonths: json["warrantyMonths"],
    waitMinutes: json["waitMinutes"],
    radiusKm: json["radiusKm"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "options": <dynamic>[for (final UServiceOption x in options) x.toMap()],
    if (warrantyMonths != null) "warrantyMonths": warrantyMonths,
    if (waitMinutes != null) "waitMinutes": waitMinutes,
    if (radiusKm != null) "radiusKm": radiusKm,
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
    this.swapValueMinor,
  });

  final bool fromSeller;
  final int amountMinor;
  final DateTime createdAt;
  final DateTime expiresAt;
  final List<TagOffer> terms;
  final String? message;
  final int? swapValueMinor;

  factory UOfferRound.fromMap(Map<String, dynamic> json) => UOfferRound(
    fromSeller: json["fromSeller"],
    amountMinor: json["amountMinor"],
    createdAt: DateTime.parse(json["createdAt"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    terms: json["terms"] == null ? const <TagOffer>[] : TagOffer.values.fromNumbers(List<int>.from(json["terms"])),
    message: json["message"],
    swapValueMinor: json["swapValueMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "fromSeller": fromSeller,
    "amountMinor": amountMinor,
    "createdAt": createdAt.toIso8601String(),
    "expiresAt": expiresAt.toIso8601String(),
    "terms": terms.numbers,
    if (message != null) "message": message,
    if (swapValueMinor != null) "swapValueMinor": swapValueMinor,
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

  /// The way its main windows face.
  List<TagListingUnit> get orientations => tags.where(TagListingUnit.facings.contains).toList();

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
  final TagCurrency currency;
  final DateTime createdAt;

  factory UListingPriceResponse.fromMap(Map<String, dynamic> json) => UListingPriceResponse(
    tags: TagListingPrice.values.fromNumbers(List<int>.from(json["tags"])),
    amountMinor: json["amountMinor"],
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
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
    this.works,
  });

  final List<UListingStatDay>? days;
  final UListingStatTotals? total;
  final UListingStatTotals? previousTotal;
  final UListingSimilarStats? similar;
  final UListingMarketRange? market;
  final List<UServiceWorkPrice>? works;

  factory UListingInsightsResponse.fromMap(Map<String, dynamic> json) => UListingInsightsResponse(
    days: json["days"] == null ? null : <UListingStatDay>[for (final dynamic x in json["days"]) UListingStatDay.fromMap(x)],
    total: json["total"] == null ? null : UListingStatTotals.fromMap(json["total"]),
    previousTotal: json["previousTotal"] == null ? null : UListingStatTotals.fromMap(json["previousTotal"]),
    similar: json["similar"] == null ? null : UListingSimilarStats.fromMap(json["similar"]),
    market: json["market"] == null ? null : UListingMarketRange.fromMap(json["market"]),
    works: json["works"] == null ? null : <UServiceWorkPrice>[for (final dynamic x in json["works"]) UServiceWorkPrice.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (days != null) "days": <dynamic>[for (final UListingStatDay x in days!) x.toMap()],
    if (total != null) "total": total!.toMap(),
    if (previousTotal != null) "previousTotal": previousTotal!.toMap(),
    if (similar != null) "similar": similar!.toMap(),
    if (market != null) "market": market!.toMap(),
    if (works != null) "works": <dynamic>[for (final UServiceWorkPrice x in works!) x.toMap()],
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
  final TagServiceCategory category;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;

  factory UServiceResponse.fromMap(Map<String, dynamic> json) => UServiceResponse(
    jsonData: UServiceJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagService.values.fromNumbers(List<int>.from(json["tags"])),
    category: TagServiceCategory.values.fromNumericIdOrThrow(json["category"]),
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
  final List<TagLanguage> languages;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? salaryToMinor;
  final int? experienceYears;

  /// How many applied, withdrawn ones left out.
  final int applicants;

  TagJob get field => tags.where(TagJob.fields.contains).firstOrNull ?? TagJob.otherField;

  factory UJobResponse.fromMap(Map<String, dynamic> json) => UJobResponse(
    jsonData: UJobJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagJob.values.fromNumbers(List<int>.from(json["tags"])),
    languages: TagLanguage.values.fromNumbers(List<int>.from(json["languages"])),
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
  final List<TagLanguage> languages;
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
    languages: TagLanguage.values.fromNumbers(List<int>.from(json["languages"])),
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
    this.swapListingId,
    this.swapValueMinor,
    this.swapListing,
  });

  final UOfferJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagOffer> tags;
  final String listingId;
  final String sellerId;
  final int amountMinor;
  final TagCurrency currency;
  final DateTime expiresAt;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final UListingResponse? listing;
  final UUserResponse? buyer;
  final UUserResponse? seller;
  final String? swapListingId;
  final int? swapValueMinor;
  final UListingResponse? swapListing;

  factory UOfferResponse.fromMap(Map<String, dynamic> json) => UOfferResponse(
    jsonData: UOfferJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagOffer.values.fromNumbers(List<int>.from(json["tags"])),
    listingId: json["listingId"],
    sellerId: json["sellerId"],
    amountMinor: json["amountMinor"],
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
    buyer: json["buyer"] == null ? null : UUserResponse.fromMap(json["buyer"]),
    seller: json["seller"] == null ? null : UUserResponse.fromMap(json["seller"]),
    swapListingId: json["swapListingId"],
    swapValueMinor: json["swapValueMinor"],
    swapListing: json["swapListing"] == null ? null : UListingResponse.fromMap(json["swapListing"]),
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
    if (swapListingId != null) "swapListingId": swapListingId,
    if (swapValueMinor != null) "swapValueMinor": swapValueMinor,
    if (swapListing != null) "swapListing": swapListing!.toMap(),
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
    this.lowAmountMinor = 0,
    this.highAmountMinor = 0,
  });

  final int sampleCount;
  final int medianAmountMinor;
  final int areaSampleCount;
  final int? lowPerSquareMeterMinor;
  final int? medianPerSquareMeterMinor;
  final int? highPerSquareMeterMinor;
  final List<UListingMarketMonth> months;
  final int lowAmountMinor;
  final int highAmountMinor;

  factory UListingMarketRange.fromMap(Map<String, dynamic> json) => UListingMarketRange(
    sampleCount: json["sampleCount"] ?? 0,
    medianAmountMinor: json["medianAmountMinor"] ?? 0,
    areaSampleCount: json["areaSampleCount"] ?? 0,
    lowPerSquareMeterMinor: json["lowPerSquareMeterMinor"],
    medianPerSquareMeterMinor: json["medianPerSquareMeterMinor"],
    highPerSquareMeterMinor: json["highPerSquareMeterMinor"],
    months: json["months"] == null ? const <UListingMarketMonth>[] : <UListingMarketMonth>[for (final dynamic x in json["months"]) UListingMarketMonth.fromMap(x)],
    lowAmountMinor: json["lowAmountMinor"] ?? 0,
    highAmountMinor: json["highAmountMinor"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "sampleCount": sampleCount,
    "medianAmountMinor": medianAmountMinor,
    "areaSampleCount": areaSampleCount,
    if (lowPerSquareMeterMinor != null) "lowPerSquareMeterMinor": lowPerSquareMeterMinor,
    if (medianPerSquareMeterMinor != null) "medianPerSquareMeterMinor": medianPerSquareMeterMinor,
    if (highPerSquareMeterMinor != null) "highPerSquareMeterMinor": highPerSquareMeterMinor,
    "months": <dynamic>[for (final UListingMarketMonth x in months) x.toMap()],
    "lowAmountMinor": lowAmountMinor,
    "highAmountMinor": highAmountMinor,
  };
}

class UListingPriceSpread {
  const UListingPriceSpread({
    required this.currency,
    this.minAmountMinor = 0,
    this.maxAmountMinor = 0,
    this.steps = const <UListingPriceStep>[],
  });

  final TagCurrency currency;
  final int minAmountMinor;
  final int maxAmountMinor;
  final List<UListingPriceStep> steps;

  factory UListingPriceSpread.fromMap(Map<String, dynamic> json) => UListingPriceSpread(
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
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

class UServiceWorkPrice {
  const UServiceWorkPrice({
    required this.work,
    required this.averageMinor,
    required this.count,
  });

  final TagService work;
  final int averageMinor;
  final int count;

  factory UServiceWorkPrice.fromMap(Map<String, dynamic> json) => UServiceWorkPrice(
    work: TagService.values.fromNumericIdOrThrow(json["work"]),
    averageMinor: json["averageMinor"],
    count: json["count"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "work": work.number,
    "averageMinor": averageMinor,
    "count": count,
  };
}

class UListingVehicleJson {
  const UListingVehicleJson({
    this.detail1 = "",
    this.detail2 = "",
    this.trim,
    this.licencePlate,
    this.vin,
    this.luggage,
    this.consumption,
    this.yearlyTaxMinor,
    this.yearlyInsuranceMinor,
    this.yearlyServiceMinor,
    this.history = const <UVehicleEvent>[],
  });

  final String detail1;
  final String detail2;
  final String? trim;
  final String? licencePlate;
  final String? vin;
  final int? luggage;
  final double? consumption;
  final int? yearlyTaxMinor;
  final int? yearlyInsuranceMinor;
  final int? yearlyServiceMinor;
  final List<UVehicleEvent> history;

  factory UListingVehicleJson.fromMap(Map<String, dynamic> json) => UListingVehicleJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    trim: json["trim"],
    licencePlate: json["licencePlate"],
    vin: json["vin"],
    luggage: json["luggage"],
    consumption: json["consumption"] == null ? null : (json["consumption"] as num).toDouble(),
    yearlyTaxMinor: json["yearlyTaxMinor"],
    yearlyInsuranceMinor: json["yearlyInsuranceMinor"],
    yearlyServiceMinor: json["yearlyServiceMinor"],
    history: json["history"] == null ? const <UVehicleEvent>[] : <UVehicleEvent>[for (final dynamic x in json["history"]) UVehicleEvent.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (trim != null) "trim": trim,
    if (licencePlate != null) "licencePlate": licencePlate,
    if (vin != null) "vin": vin,
    if (luggage != null) "luggage": luggage,
    if (consumption != null) "consumption": consumption,
    if (yearlyTaxMinor != null) "yearlyTaxMinor": yearlyTaxMinor,
    if (yearlyInsuranceMinor != null) "yearlyInsuranceMinor": yearlyInsuranceMinor,
    if (yearlyServiceMinor != null) "yearlyServiceMinor": yearlyServiceMinor,
    "history": <dynamic>[for (final UVehicleEvent x in history) x.toMap()],
  };
}

class UListingVehicleResponse {
  const UListingVehicleResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.brand,
    this.model,
    this.color,
    this.year,
    this.mileageKm,
    this.seats,
    this.doors,
    this.powerHp,
    this.engineCc,
    this.rangeKm,
    this.vehicleId,
  });

  final UListingVehicleJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagVehicle> tags;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? brand;
  final String? model;
  final String? color;
  final int? year;
  final int? mileageKm;
  final int? seats;
  final int? doors;
  final int? powerHp;
  final int? engineCc;
  final int? rangeKm;
  final String? vehicleId;

  List<TagVehicle> get features => tags.where(TagVehicle.features.contains).toList();

  factory UListingVehicleResponse.fromMap(Map<String, dynamic> json) => UListingVehicleResponse(
    jsonData: UListingVehicleJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagVehicle.values.fromNumbers(List<int>.from(json["tags"])),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    brand: json["brand"],
    model: json["model"],
    color: json["color"],
    year: json["year"],
    mileageKm: json["mileageKm"],
    seats: json["seats"],
    doors: json["doors"],
    powerHp: json["powerHp"],
    engineCc: json["engineCc"],
    rangeKm: json["rangeKm"],
    vehicleId: json["vehicleId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (brand != null) "brand": brand,
    if (model != null) "model": model,
    if (color != null) "color": color,
    if (year != null) "year": year,
    if (mileageKm != null) "mileageKm": mileageKm,
    if (seats != null) "seats": seats,
    if (doors != null) "doors": doors,
    if (powerHp != null) "powerHp": powerHp,
    if (engineCc != null) "engineCc": engineCc,
    if (rangeKm != null) "rangeKm": rangeKm,
    if (vehicleId != null) "vehicleId": vehicleId,
  };
}

class UAuctionBidResponse {
  const UAuctionBidResponse({
    required this.createdAt,
    required this.amountMinor,
    required this.bidder,
    required this.tags,
  });

  final DateTime createdAt;
  final int amountMinor;
  final int bidder;
  final List<TagAuctionBid> tags;

  factory UAuctionBidResponse.fromMap(Map<String, dynamic> json) => UAuctionBidResponse(
    createdAt: DateTime.parse(json["createdAt"]),
    amountMinor: json["amountMinor"],
    bidder: json["bidder"],
    tags: TagAuctionBid.values.fromNumbers(List<int>.from(json["tags"])),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "createdAt": createdAt.toIso8601String(),
    "amountMinor": amountMinor,
    "bidder": bidder,
    "tags": tags.numbers,
  };
}

class UAuctionResponse {
  const UAuctionResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.listingId,
    required this.startAt,
    required this.endAt,
    required this.currency,
    required this.startMinor,
    required this.stepMinor,
    required this.bidCount,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.reserveMinor,
    this.reserveReached = false,
    this.highestMinor,
    this.offerId,
    this.leading = false,
    this.myMaxMinor,
    this.myNumber,
    this.listing,
    this.bids,
  });

  final UBaseJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagAuction> tags;
  final String listingId;
  final DateTime startAt;
  final DateTime endAt;
  final TagCurrency currency;
  final int startMinor;
  final int stepMinor;
  final int bidCount;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int? reserveMinor;
  final bool reserveReached;
  final int? highestMinor;
  final String? offerId;
  final bool leading;
  final int? myMaxMinor;
  final int? myNumber;
  final UListingResponse? listing;
  final List<UAuctionBidResponse>? bids;

  factory UAuctionResponse.fromMap(Map<String, dynamic> json) => UAuctionResponse(
    jsonData: UBaseJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagAuction.values.fromNumbers(List<int>.from(json["tags"])),
    listingId: json["listingId"],
    startAt: DateTime.parse(json["startAt"]),
    endAt: DateTime.parse(json["endAt"]),
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    startMinor: json["startMinor"],
    stepMinor: json["stepMinor"],
    bidCount: json["bidCount"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    reserveMinor: json["reserveMinor"],
    reserveReached: json["reserveReached"] ?? false,
    highestMinor: json["highestMinor"],
    offerId: json["offerId"],
    leading: json["leading"] ?? false,
    myMaxMinor: json["myMaxMinor"],
    myNumber: json["myNumber"],
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
    bids: json["bids"] == null ? null : <UAuctionBidResponse>[for (final dynamic x in json["bids"]) UAuctionBidResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "listingId": listingId,
    "startAt": startAt.toIso8601String(),
    "endAt": endAt.toIso8601String(),
    "currency": currency.number,
    "startMinor": startMinor,
    "stepMinor": stepMinor,
    "bidCount": bidCount,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (reserveMinor != null) "reserveMinor": reserveMinor,
    "reserveReached": reserveReached,
    if (highestMinor != null) "highestMinor": highestMinor,
    if (offerId != null) "offerId": offerId,
    "leading": leading,
    if (myMaxMinor != null) "myMaxMinor": myMaxMinor,
    if (myNumber != null) "myNumber": myNumber,
    if (listing != null) "listing": listing!.toMap(),
    if (bids != null) "bids": <dynamic>[for (final UAuctionBidResponse x in bids!) x.toMap()],
  };
}

/// What a place that takes guests tells everyone: how to reach it and what is special about it.
class UPlaceInfo {
  UPlaceInfo({
    this.address,
    this.cityCode,
    this.phoneNumber,
    this.email,
    this.website,
    this.whatsapp,
    this.instagram,
    this.telegram,
    this.policies,
    this.howToGetThere,
    this.highlights = const <String>[],
    this.options = const <int>[],
    this.visitingHours,
    this.curfewTime,
    this.nearbyUniversity,
    this.universityWalkMinutes,
    this.lastAuditAt,
  });

  factory UPlaceInfo.fromMap(Map<String, dynamic> json) => UPlaceInfo(
    address: json["address"],
    cityCode: json["cityCode"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    website: json["website"],
    whatsapp: json["whatsapp"],
    instagram: json["instagram"],
    telegram: json["telegram"],
    policies: json["policies"],
    howToGetThere: json["howToGetThere"],
    highlights: List<String>.from(json["highlights"] ?? <String>[]),
    options: List<int>.from(json["options"] ?? <int>[]),
    visitingHours: json["visitingHours"],
    curfewTime: json["curfewTime"],
    nearbyUniversity: json["nearbyUniversity"],
    universityWalkMinutes: json["universityWalkMinutes"],
    lastAuditAt: json["lastAuditAt"] == null ? null : DateTime.parse(json["lastAuditAt"]),
  );

  /// Shown to everyone, unlike the listing's own address.
  final String? address;

  /// For a city that is not among the server's regions.
  final String? cityCode;
  final String? phoneNumber;
  final String? email;
  final String? website;
  final String? whatsapp;
  final String? instagram;
  final String? telegram;
  final String? policies;
  final String? howToGetThere;
  final List<String> highlights;

  /// More of what it offers, as the app's own codes.
  final List<int> options;
  final String? visitingHours;
  final String? curfewTime;
  final String? nearbyUniversity;
  final int? universityWalkMinutes;

  /// The last day its desk closed.
  final DateTime? lastAuditAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "address": address,
    "cityCode": cityCode,
    "phoneNumber": phoneNumber,
    "email": email,
    "website": website,
    "whatsapp": whatsapp,
    "instagram": instagram,
    "telegram": telegram,
    "policies": policies,
    "howToGetThere": howToGetThere,
    "highlights": highlights,
    "options": options,
    "visitingHours": visitingHours,
    "curfewTime": curfewTime,
    "nearbyUniversity": nearbyUniversity,
    "universityWalkMinutes": universityWalkMinutes,
    "lastAuditAt": lastAuditAt?.toUtc().toIso8601String(),
  };
}
