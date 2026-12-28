part of "../data.dart";

class UDealContact {
  const UDealContact({
    this.kind = TagDeal.contactEmergency,
    this.fullName = "",
    this.phoneNumber = "",
    this.relation,
  });

  final TagDeal kind;
  final String fullName;
  final String phoneNumber;
  final String? relation;

  factory UDealContact.fromMap(Map<String, dynamic> json) => UDealContact(
    kind: json["kind"] == null ? TagDeal.contactEmergency : TagDeal.values.fromNumericIdOrThrow(json["kind"]),
    fullName: json["fullName"] ?? "",
    phoneNumber: json["phoneNumber"] ?? "",
    relation: json["relation"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "kind": kind.number,
    "fullName": fullName,
    "phoneNumber": phoneNumber,
    if (relation != null) "relation": relation,
  };
}

class UDealDocument {
  const UDealDocument({
    this.title = "",
    this.mediaId,
    this.approved,
    this.note,
  });

  final String title;
  final String? mediaId;
  final bool? approved;
  final String? note;

  factory UDealDocument.fromMap(Map<String, dynamic> json) => UDealDocument(
    title: json["title"] ?? "",
    mediaId: json["mediaId"],
    approved: json["approved"],
    note: json["note"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    if (mediaId != null) "mediaId": mediaId,
    if (approved != null) "approved": approved,
    if (note != null) "note": note,
  };
}

class UDealApplication {
  const UDealApplication({
    required this.moveInAt,
    this.occupation = "",
    this.months = 12,
    this.adults = 1,
    this.children = 0,
    this.pets = false,
    this.monthlyIncomeMinor,
  });

  final DateTime moveInAt;
  final String occupation;
  final int months;
  final int adults;
  final int children;
  final bool pets;
  final int? monthlyIncomeMinor;

  factory UDealApplication.fromMap(Map<String, dynamic> json) => UDealApplication(
    moveInAt: DateTime.parse(json["moveInAt"]),
    occupation: json["occupation"] ?? "",
    months: json["months"] ?? 12,
    adults: json["adults"] ?? 1,
    children: json["children"] ?? 0,
    pets: json["pets"] ?? false,
    monthlyIncomeMinor: json["monthlyIncomeMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "moveInAt": moveInAt.toIso8601String(),
    "occupation": occupation,
    "months": months,
    "adults": adults,
    "children": children,
    "pets": pets,
    if (monthlyIncomeMinor != null) "monthlyIncomeMinor": monthlyIncomeMinor,
  };
}

class UDealDriver {
  const UDealDriver({
    this.name,
    this.plate,
    this.phone,
    this.latitude,
    this.longitude,
    this.etaMinutes,
    this.at,
  });

  final String? name;
  final String? plate;
  final String? phone;
  final double? latitude;
  final double? longitude;
  final int? etaMinutes;
  final DateTime? at;

  factory UDealDriver.fromMap(Map<String, dynamic> json) => UDealDriver(
    name: json["name"],
    plate: json["plate"],
    phone: json["phone"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    etaMinutes: json["etaMinutes"],
    at: json["at"] == null ? null : DateTime.parse(json["at"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (name != null) "name": name,
    if (plate != null) "plate": plate,
    if (phone != null) "phone": phone,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (etaMinutes != null) "etaMinutes": etaMinutes,
    if (at != null) "at": at!.toIso8601String(),
  };
}

class UDealGuest {
  const UDealGuest({
    this.fullName = "",
    this.nationalCode,
    this.phoneNumber,
    this.nationality,
    this.passportNumber,
    this.fatherName,
    this.birthDate,
    this.gender,
  });

  final String fullName;
  final String? nationalCode;
  final String? phoneNumber;
  final String? nationality;
  final String? passportNumber;
  final String? fatherName;
  final DateTime? birthDate;
  final TagUser? gender;

  factory UDealGuest.fromMap(Map<String, dynamic> json) => UDealGuest(
    fullName: json["fullName"] ?? "",
    nationalCode: json["nationalCode"],
    phoneNumber: json["phoneNumber"],
    nationality: json["nationality"],
    passportNumber: json["passportNumber"],
    fatherName: json["fatherName"],
    birthDate: json["birthDate"] == null ? null : DateTime.parse(json["birthDate"]),
    gender: json["gender"] == null ? null : TagUser.values.fromNumericIdOrThrow(json["gender"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "fullName": fullName,
    if (nationalCode != null) "nationalCode": nationalCode,
    if (phoneNumber != null) "phoneNumber": phoneNumber,
    if (nationality != null) "nationality": nationality,
    if (passportNumber != null) "passportNumber": passportNumber,
    if (fatherName != null) "fatherName": fatherName,
    if (birthDate != null) "birthDate": birthDate!.toIso8601String(),
    if (gender != null) "gender": gender!.number,
  };
}

class UDealClause {
  const UDealClause({
    required this.number,
    required this.title,
    required this.text,
    this.plain,
  });

  final String number;
  final String title;
  final String text;
  final String? plain;

  factory UDealClause.fromMap(Map<String, dynamic> json) => UDealClause(
    number: json["number"],
    title: json["title"],
    text: json["text"],
    plain: json["plain"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "number": number,
    "title": title,
    "text": text,
    if (plain != null) "plain": plain,
  };
}

class UDealCreateParams {
  const UDealCreateParams({
    required this.tags,
    this.detail1 = "",
    this.detail2 = "",
    this.id,
    this.creatorId,
    this.adminUserIds,
    this.offerId,
    this.listingId,
    this.unitId,
    this.clientId,
    this.startAt,
    this.endAt,
    this.adults,
    this.children,
    this.quantity = 1,
    this.groupName,
    this.groupCode,
    this.language,
    this.guests,
    this.contacts,
    this.option,
    this.address,
    this.message,
    this.depositMinor,
    this.amountMinor,
    this.latePercentPerDay,
    this.singlePayment = false,
    this.application,
    this.mediaIds,
    this.extras,
    this.hold = false,
    this.place,
    this.toPlace,
    this.vehicleId,
    this.aboutListingId,
    this.relatedDealId,
    this.followsDealId,
    this.storeId,
    this.items,
    this.pickUp = false,
    this.walletOwnerId,
    this.walletReason,
  });

  final List<TagDeal> tags;
  final String detail1;
  final String detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;
  final String? offerId;
  final String? listingId;
  final String? unitId;
  final String? clientId;
  final DateTime? startAt;
  final DateTime? endAt;
  final int? adults;
  final int? children;
  final int quantity;
  final String? groupName;
  final String? groupCode;
  final String? language;
  final List<UDealGuest>? guests;
  final List<UDealContact>? contacts;
  final int? option;
  final String? address;
  final String? message;
  final int? depositMinor;

  /// A tenancy the provider makes: the agreed rent.
  final int? amountMinor;
  final double? latePercentPerDay;

  /// The rent is paid once, not every month.
  final bool singlePayment;
  final UDealApplication? application;
  final List<String>? mediaIds;
  final List<UDealExtraParams>? extras;
  final bool hold;
  final UDealPlace? place;
  final UDealPlace? toPlace;
  final String? vehicleId;
  final String? aboutListingId;
  final String? relatedDealId;
  final String? followsDealId;
  final String? storeId;
  final List<UDealReturnItem>? items;
  final bool pickUp;
  final String? walletOwnerId;
  final String? walletReason;

  factory UDealCreateParams.fromMap(Map<String, dynamic> json) => UDealCreateParams(
    tags: TagDeal.values.fromNumbers(List<int>.from(json["tags"])),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    offerId: json["offerId"],
    listingId: json["listingId"],
    unitId: json["unitId"],
    clientId: json["clientId"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    adults: json["adults"],
    children: json["children"],
    quantity: json["quantity"] ?? 1,
    groupName: json["groupName"],
    groupCode: json["groupCode"],
    language: json["language"],
    guests: json["guests"] == null ? null : <UDealGuest>[for (final dynamic x in json["guests"]) UDealGuest.fromMap(x)],
    contacts: json["contacts"] == null ? null : <UDealContact>[for (final dynamic x in json["contacts"]) UDealContact.fromMap(x)],
    option: json["option"],
    address: json["address"],
    message: json["message"],
    depositMinor: json["depositMinor"],
    amountMinor: json["amountMinor"],
    latePercentPerDay: (json["latePercentPerDay"] as num?)?.toDouble(),
    singlePayment: json["singlePayment"] ?? false,
    application: json["application"] == null ? null : UDealApplication.fromMap(json["application"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    extras: json["extras"] == null ? null : <UDealExtraParams>[for (final dynamic x in json["extras"]) UDealExtraParams.fromMap(x)],
    hold: json["hold"] ?? false,
    place: json["place"] == null ? null : UDealPlace.fromMap(json["place"]),
    toPlace: json["toPlace"] == null ? null : UDealPlace.fromMap(json["toPlace"]),
    vehicleId: json["vehicleId"],
    aboutListingId: json["aboutListingId"],
    relatedDealId: json["relatedDealId"],
    followsDealId: json["followsDealId"],
    storeId: json["storeId"],
    items: json["items"] == null ? null : <UDealReturnItem>[for (final dynamic x in json["items"]) UDealReturnItem.fromMap(x)],
    pickUp: json["pickUp"] ?? false,
    walletOwnerId: json["walletOwnerId"],
    walletReason: json["walletReason"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tags": tags.numbers,
    "detail1": detail1,
    "detail2": detail2,
    if (id != null) "id": id,
    if (creatorId != null) "creatorId": creatorId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (offerId != null) "offerId": offerId,
    if (listingId != null) "listingId": listingId,
    if (unitId != null) "unitId": unitId,
    if (clientId != null) "clientId": clientId,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (endAt != null) "endAt": endAt!.toIso8601String(),
    if (adults != null) "adults": adults,
    if (children != null) "children": children,
    "quantity": quantity,
    if (groupName != null) "groupName": groupName,
    if (groupCode != null) "groupCode": groupCode,
    if (language != null) "language": language,
    if (guests != null) "guests": <dynamic>[for (final UDealGuest x in guests!) x.toMap()],
    if (contacts != null) "contacts": <dynamic>[for (final UDealContact x in contacts!) x.toMap()],
    if (option != null) "option": option,
    if (address != null) "address": address,
    if (message != null) "message": message,
    if (depositMinor != null) "depositMinor": depositMinor,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (latePercentPerDay != null) "latePercentPerDay": latePercentPerDay,
    if (singlePayment) "singlePayment": true,
    if (application != null) "application": application!.toMap(),
    if (mediaIds != null) "mediaIds": mediaIds,
    if (extras != null) "extras": <dynamic>[for (final UDealExtraParams x in extras!) x.toMap()],
    if (hold) "hold": hold,
    if (place != null) "place": place!.toMap(),
    if (toPlace != null) "toPlace": toPlace!.toMap(),
    if (vehicleId != null) "vehicleId": vehicleId,
    if (aboutListingId != null) "aboutListingId": aboutListingId,
    if (relatedDealId != null) "relatedDealId": relatedDealId,
    if (followsDealId != null) "followsDealId": followsDealId,
    if (storeId != null) "storeId": storeId,
    if (items != null) "items": <dynamic>[for (final UDealReturnItem x in items!) x.toMap()],
    if (pickUp) "pickUp": pickUp,
    if (walletOwnerId != null) "walletOwnerId": walletOwnerId,
    if (walletReason != null) "walletReason": walletReason,
  };
}

class UDealReadParams {
  const UDealReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.providing = false,
    this.listingId,
    this.organizationId,
    this.unitId,
    this.clientId,
    this.from,
    this.to,
    this.overlapping = false,
    this.groupCode,
    this.query,
    this.selectorArgs = const UDealSelectorArgs(),
    this.anyTags,
    this.storeId,
    this.vehicleId,
    this.disputed = false,
    this.automotive,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagDeal>? tags;
  final List<String> ids;
  final bool providing;
  final String? listingId;
  final String? organizationId;
  final String? unitId;
  final String? clientId;
  final DateTime? from;
  final DateTime? to;
  final bool overlapping;
  final String? groupCode;
  final String? query;
  final UDealSelectorArgs selectorArgs;
  final List<TagDeal>? anyTags;
  final String? storeId;
  final String? vehicleId;
  final bool disputed;
  final bool? automotive;

  factory UDealReadParams.fromMap(Map<String, dynamic> json) => UDealReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagDeal.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    providing: json["providing"] ?? false,
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    unitId: json["unitId"],
    clientId: json["clientId"],
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
    to: json["to"] == null ? null : DateTime.parse(json["to"]),
    overlapping: json["overlapping"] ?? false,
    groupCode: json["groupCode"],
    query: json["query"],
    selectorArgs: json["selectorArgs"] == null ? const UDealSelectorArgs() : UDealSelectorArgs.fromMap(json["selectorArgs"]),
    anyTags: json["anyTags"] == null ? null : TagDeal.values.fromNumbers(List<int>.from(json["anyTags"])),
    storeId: json["storeId"],
    vehicleId: json["vehicleId"],
    disputed: json["disputed"] ?? false,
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
    "providing": providing,
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    if (unitId != null) "unitId": unitId,
    if (clientId != null) "clientId": clientId,
    if (from != null) "from": from!.toIso8601String(),
    if (to != null) "to": to!.toIso8601String(),
    "overlapping": overlapping,
    if (groupCode != null) "groupCode": groupCode,
    if (query != null) "query": query,
    "selectorArgs": selectorArgs.toMap(),
    if (anyTags != null) "anyTags": anyTags!.numbers,
    if (storeId != null) "storeId": storeId,
    if (vehicleId != null) "vehicleId": vehicleId,
    if (disputed) "disputed": disputed,
    if (automotive != null) "automotive": automotive,
  };
}

class UDealSummaryParams {
  const UDealSummaryParams({
    this.listingId,
    this.organizationId,
    this.day,
    this.from,
    this.to,
    this.automotive,
    this.country,
    this.startedInside = false,
    this.byListing = false,
    this.byMonth = false,
    this.byKind = false,
  });

  final String? listingId;
  final String? organizationId;
  final DateTime? day;
  final DateTime? from;
  final DateTime? to;
  final bool? automotive;
  final TagCountry? country;
  final bool startedInside;
  final bool byListing;
  final bool byMonth;
  final bool byKind;

  factory UDealSummaryParams.fromMap(Map<String, dynamic> json) => UDealSummaryParams(
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    day: json["day"] == null ? null : DateTime.parse(json["day"]),
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
    to: json["to"] == null ? null : DateTime.parse(json["to"]),
    automotive: json["automotive"],
    country: json["country"] == null ? null : TagCountry.values.fromNumericIdOrThrow(json["country"]),
    startedInside: json["startedInside"] ?? false,
    byListing: json["byListing"] ?? false,
    byMonth: json["byMonth"] ?? false,
    byKind: json["byKind"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    if (day != null) "day": day!.toIso8601String(),
    if (from != null) "from": from!.toIso8601String(),
    if (to != null) "to": to!.toIso8601String(),
    if (automotive != null) "automotive": automotive,
    if (country != null) "country": country!.number,
    "startedInside": startedInside,
    if (byListing) "byListing": byListing,
    if (byMonth) "byMonth": byMonth,
    if (byKind) "byKind": byKind,
  };
}

class UDealUpdateParams {
  const UDealUpdateParams({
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
    this.reason,
    this.step,
    this.contract,
    this.approveContract = false,
    this.addMemberId,
    this.memberRole,
    this.removeMemberId,
    this.driver,
    this.autoPay,
    this.powerOfAttorney,
    this.addSteps,
    this.removeStepId,
    this.mediaIds,
    this.startAt,
    this.endAt,
    this.unitId,
    this.amountMinor,
    this.room,
    this.checkedIn,
    this.waitlisted,
    this.guests,
    this.checkInItems,
    this.checkOutItems,
    this.contacts,
    this.documents,
    this.adults,
    this.language,
    this.message,
    this.videoLink,
    this.checkInMeter,
    this.checkOutMeter,
    this.returned = false,
    this.ride,
    this.position,
    this.fault,
    this.dispute,
    this.disputeAnswer,
    this.decision,
    this.orderReturn,
    this.returnStatus,
  });

  final String id;
  final String? detail1;
  final String? detail2;
  final List<TagDeal>? addTags;
  final List<TagDeal>? removeTags;
  final List<TagDeal>? tags;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final TagDeal? status;
  final String? reason;
  final UDealStepParams? step;
  final UDealContractParams? contract;
  final bool approveContract;
  final String? addMemberId;
  final TagDeal? memberRole;
  final String? removeMemberId;
  final UDealDriver? driver;
  final bool? autoPay;
  final bool? powerOfAttorney;
  final List<UDealStepAddParams>? addSteps;
  final String? removeStepId;
  final List<String>? mediaIds;
  final DateTime? startAt;
  final DateTime? endAt;
  final String? unitId;

  /// The new rent of a tenancy from now on, with a new end or unit.
  final int? amountMinor;
  final String? room;
  final bool? checkedIn;
  final bool? waitlisted;
  final List<UDealGuest>? guests;
  final List<UHandoverItem>? checkInItems;
  final List<UHandoverItem>? checkOutItems;
  final List<UDealContact>? contacts;
  final List<UDealDocument>? documents;
  final int? adults;
  final String? language;
  final String? message;
  final String? videoLink;
  final UDealMeter? checkInMeter;
  final UDealMeter? checkOutMeter;
  final bool returned;
  final TagDeal? ride;
  final UDealPosition? position;
  final String? fault;
  final UDealDisputeParams? dispute;
  final String? disputeAnswer;
  final UDealDecisionParams? decision;
  final UDealReturnParams? orderReturn;
  final TagDeal? returnStatus;

  factory UDealUpdateParams.fromMap(Map<String, dynamic> json) => UDealUpdateParams(
    id: json["id"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    addTags: json["addTags"] == null ? null : TagDeal.values.fromNumbers(List<int>.from(json["addTags"])),
    removeTags: json["removeTags"] == null ? null : TagDeal.values.fromNumbers(List<int>.from(json["removeTags"])),
    tags: json["tags"] == null ? null : TagDeal.values.fromNumbers(List<int>.from(json["tags"])),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    status: json["status"] == null ? null : TagDeal.values.fromNumericIdOrThrow(json["status"]),
    reason: json["reason"],
    step: json["step"] == null ? null : UDealStepParams.fromMap(json["step"]),
    contract: json["contract"] == null ? null : UDealContractParams.fromMap(json["contract"]),
    approveContract: json["approveContract"] ?? false,
    addMemberId: json["addMemberId"],
    memberRole: json["memberRole"] == null ? null : TagDeal.values.fromNumericIdOrThrow(json["memberRole"]),
    removeMemberId: json["removeMemberId"],
    driver: json["driver"] == null ? null : UDealDriver.fromMap(json["driver"]),
    autoPay: json["autoPay"],
    powerOfAttorney: json["powerOfAttorney"],
    addSteps: json["addSteps"] == null ? null : <UDealStepAddParams>[for (final dynamic x in json["addSteps"]) UDealStepAddParams.fromMap(x)],
    removeStepId: json["removeStepId"],
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    unitId: json["unitId"],
    amountMinor: json["amountMinor"],
    room: json["room"],
    checkedIn: json["checkedIn"],
    waitlisted: json["waitlisted"],
    guests: json["guests"] == null ? null : <UDealGuest>[for (final dynamic x in json["guests"]) UDealGuest.fromMap(x)],
    checkInItems: json["checkInItems"] == null ? null : <UHandoverItem>[for (final dynamic x in json["checkInItems"]) UHandoverItem.fromMap(x)],
    checkOutItems: json["checkOutItems"] == null ? null : <UHandoverItem>[for (final dynamic x in json["checkOutItems"]) UHandoverItem.fromMap(x)],
    contacts: json["contacts"] == null ? null : <UDealContact>[for (final dynamic x in json["contacts"]) UDealContact.fromMap(x)],
    documents: json["documents"] == null ? null : <UDealDocument>[for (final dynamic x in json["documents"]) UDealDocument.fromMap(x)],
    adults: json["adults"],
    language: json["language"],
    message: json["message"],
    videoLink: json["videoLink"],
    checkInMeter: json["checkInMeter"] == null ? null : UDealMeter.fromMap(json["checkInMeter"]),
    checkOutMeter: json["checkOutMeter"] == null ? null : UDealMeter.fromMap(json["checkOutMeter"]),
    returned: json["returned"] ?? false,
    ride: json["ride"] == null ? null : TagDeal.values.fromNumericIdOrThrow(json["ride"]),
    position: json["position"] == null ? null : UDealPosition.fromMap(json["position"]),
    fault: json["fault"],
    dispute: json["dispute"] == null ? null : UDealDisputeParams.fromMap(json["dispute"]),
    disputeAnswer: json["disputeAnswer"],
    decision: json["decision"] == null ? null : UDealDecisionParams.fromMap(json["decision"]),
    orderReturn: json["return"] == null ? null : UDealReturnParams.fromMap(json["return"]),
    returnStatus: json["returnStatus"] == null ? null : TagDeal.values.fromNumericIdOrThrow(json["returnStatus"]),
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
    if (reason != null) "reason": reason,
    if (step != null) "step": step!.toMap(),
    if (contract != null) "contract": contract!.toMap(),
    "approveContract": approveContract,
    if (addMemberId != null) "addMemberId": addMemberId,
    if (memberRole != null) "memberRole": memberRole!.number,
    if (removeMemberId != null) "removeMemberId": removeMemberId,
    if (driver != null) "driver": driver!.toMap(),
    if (autoPay != null) "autoPay": autoPay,
    if (powerOfAttorney != null) "powerOfAttorney": powerOfAttorney,
    if (addSteps != null) "addSteps": <dynamic>[for (final UDealStepAddParams x in addSteps!) x.toMap()],
    if (removeStepId != null) "removeStepId": removeStepId,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (endAt != null) "endAt": endAt!.toIso8601String(),
    if (unitId != null) "unitId": unitId,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (room != null) "room": room,
    if (checkedIn != null) "checkedIn": checkedIn,
    if (waitlisted != null) "waitlisted": waitlisted,
    if (guests != null) "guests": <dynamic>[for (final UDealGuest x in guests!) x.toMap()],
    if (checkInItems != null) "checkInItems": <dynamic>[for (final UHandoverItem x in checkInItems!) x.toMap()],
    if (checkOutItems != null) "checkOutItems": <dynamic>[for (final UHandoverItem x in checkOutItems!) x.toMap()],
    if (contacts != null) "contacts": <dynamic>[for (final UDealContact x in contacts!) x.toMap()],
    if (documents != null) "documents": <dynamic>[for (final UDealDocument x in documents!) x.toMap()],
    if (adults != null) "adults": adults,
    if (language != null) "language": language,
    if (message != null) "message": message,
    if (videoLink != null) "videoLink": videoLink,
    if (checkInMeter != null) "checkInMeter": checkInMeter!.toMap(),
    if (checkOutMeter != null) "checkOutMeter": checkOutMeter!.toMap(),
    if (returned) "returned": returned,
    if (ride != null) "ride": ride!.number,
    if (position != null) "position": position!.toMap(),
    if (fault != null) "fault": fault,
    if (dispute != null) "dispute": dispute!.toMap(),
    if (disputeAnswer != null) "disputeAnswer": disputeAnswer,
    if (decision != null) "decision": decision!.toMap(),
    if (orderReturn != null) "return": orderReturn!.toMap(),
    if (returnStatus != null) "returnStatus": returnStatus!.number,
  };
}

class UDealStepParams {
  const UDealStepParams({
    required this.id,
    this.done,
    this.dueAt,
    this.acceptDueAt = false,
    this.note,
    this.signVersion,
    this.pay = false,
    this.splitInto,
    this.deductMinor,
    this.mediaIds,
    this.walletOwnerId,
    this.walletReason,
    this.approve,
    this.code,
  });

  final String id;
  final bool? done;
  final DateTime? dueAt;
  final bool acceptDueAt;
  final String? note;
  final int? signVersion;
  final bool pay;
  final int? splitInto;
  final int? deductMinor;
  final List<String>? mediaIds;
  final String? walletOwnerId;
  final String? walletReason;
  final bool? approve;
  final String? code;

  factory UDealStepParams.fromMap(Map<String, dynamic> json) => UDealStepParams(
    id: json["id"],
    done: json["done"],
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
    acceptDueAt: json["acceptDueAt"] ?? false,
    note: json["note"],
    signVersion: json["signVersion"],
    pay: json["pay"] ?? false,
    splitInto: json["splitInto"],
    deductMinor: json["deductMinor"],
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
    walletOwnerId: json["walletOwnerId"],
    walletReason: json["walletReason"],
    approve: json["approve"],
    code: json["code"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (done != null) "done": done,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
    "acceptDueAt": acceptDueAt,
    if (note != null) "note": note,
    if (signVersion != null) "signVersion": signVersion,
    "pay": pay,
    if (splitInto != null) "splitInto": splitInto,
    if (deductMinor != null) "deductMinor": deductMinor,
    if (mediaIds != null) "mediaIds": mediaIds,
    if (walletOwnerId != null) "walletOwnerId": walletOwnerId,
    if (walletReason != null) "walletReason": walletReason,
    if (approve != null) "approve": approve,
    if (code != null) "code": code,
  };
}

class UDealContractParams {
  const UDealContractParams({
    this.language,
    this.clauses = const <UDealClause>[],
  });

  final TagLanguage? language;
  final List<UDealClause> clauses;

  factory UDealContractParams.fromMap(Map<String, dynamic> json) => UDealContractParams(
    language: json["language"] == null ? null : TagLanguage.values.fromNumericIdOrThrow(json["language"]),
    clauses: json["clauses"] == null ? const <UDealClause>[] : <UDealClause>[for (final dynamic x in json["clauses"]) UDealClause.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (language != null) "language": language!.number,
    "clauses": <dynamic>[for (final UDealClause x in clauses) x.toMap()],
  };
}

class UDealStepAddParams {
  const UDealStepAddParams({
    this.title = "",
    this.kind = TagDealStep.stage,
    this.stage,
    this.note,
    this.latePercentPerDay,
    this.amountMinor,
    this.dueAt,
    this.needsApproval = false,
    this.mediaIds,
  });

  final String title;
  final TagDealStep kind;
  final TagDealStep? stage;
  final String? note;
  final double? latePercentPerDay;
  final int? amountMinor;
  final DateTime? dueAt;
  final bool needsApproval;
  final List<String>? mediaIds;

  factory UDealStepAddParams.fromMap(Map<String, dynamic> json) => UDealStepAddParams(
    title: json["title"] ?? "",
    kind: json["kind"] == null ? TagDealStep.stage : TagDealStep.values.fromNumericIdOrThrow(json["kind"]),
    stage: json["stage"] == null ? null : TagDealStep.values.fromNumericIdOrThrow(json["stage"]),
    note: json["note"],
    latePercentPerDay: json["latePercentPerDay"] == null ? null : (json["latePercentPerDay"] as num).toDouble(),
    amountMinor: json["amountMinor"],
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
    needsApproval: json["needsApproval"] ?? false,
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "kind": kind.number,
    if (stage != null) "stage": stage!.number,
    if (note != null) "note": note,
    if (latePercentPerDay != null) "latePercentPerDay": latePercentPerDay,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
    if (needsApproval) "needsApproval": needsApproval,
    if (mediaIds != null) "mediaIds": mediaIds,
  };
}

class UDealExtraParams {
  const UDealExtraParams({
    required this.code,
    this.count = 1,
  });

  final String code;
  final int count;

  factory UDealExtraParams.fromMap(Map<String, dynamic> json) => UDealExtraParams(
    code: json["code"],
    count: json["count"] ?? 1,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "code": code,
    "count": count,
  };
}

class UDealMeter {
  const UDealMeter({
    this.mileageKm,
    this.fuelPercent,
    this.at,
  });

  final int? mileageKm;
  final int? fuelPercent;
  final DateTime? at;

  factory UDealMeter.fromMap(Map<String, dynamic> json) => UDealMeter(
    mileageKm: json["mileageKm"],
    fuelPercent: json["fuelPercent"],
    at: json["at"] == null ? null : DateTime.parse(json["at"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (mileageKm != null) "mileageKm": mileageKm,
    if (fuelPercent != null) "fuelPercent": fuelPercent,
    if (at != null) "at": at!.toIso8601String(),
  };
}

class UDealPlace {
  const UDealPlace({
    this.latitude,
    this.longitude,
    this.address,
  });

  final double? latitude;
  final double? longitude;
  final String? address;

  factory UDealPlace.fromMap(Map<String, dynamic> json) => UDealPlace(
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
    address: json["address"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
    if (address != null) "address": address,
  };
}

class UDealPosition {
  const UDealPosition({
    required this.latitude,
    required this.longitude,
    this.etaMinutes,
  });

  final double latitude;
  final double longitude;
  final int? etaMinutes;

  factory UDealPosition.fromMap(Map<String, dynamic> json) => UDealPosition(
    latitude: (json["latitude"] as num).toDouble(),
    longitude: (json["longitude"] as num).toDouble(),
    etaMinutes: json["etaMinutes"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "latitude": latitude,
    "longitude": longitude,
    if (etaMinutes != null) "etaMinutes": etaMinutes,
  };
}

class UDealDisputeParams {
  const UDealDisputeParams({
    required this.text,
    this.stepId,
    this.askedMinor,
  });

  final String text;
  final String? stepId;
  final int? askedMinor;

  factory UDealDisputeParams.fromMap(Map<String, dynamic> json) => UDealDisputeParams(
    text: json["text"],
    stepId: json["stepId"],
    askedMinor: json["askedMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "text": text,
    if (stepId != null) "stepId": stepId,
    if (askedMinor != null) "askedMinor": askedMinor,
  };
}

class UDealDecisionParams {
  const UDealDecisionParams({
    required this.amountMinor,
    required this.note,
  });

  final int amountMinor;
  final String note;

  factory UDealDecisionParams.fromMap(Map<String, dynamic> json) => UDealDecisionParams(
    amountMinor: json["amountMinor"],
    note: json["note"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "amountMinor": amountMinor,
    "note": note,
  };
}

class UDealReturnItem {
  const UDealReturnItem({
    required this.productId,
    this.quantity = 1,
  });

  final String productId;
  final int quantity;

  factory UDealReturnItem.fromMap(Map<String, dynamic> json) => UDealReturnItem(
    productId: json["productId"],
    quantity: json["quantity"] ?? 1,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "productId": productId,
    "quantity": quantity,
  };
}

class UDealReturnParams {
  const UDealReturnParams({
    required this.reason,
    required this.items,
    this.fetch = false,
    this.note,
  });

  final TagDeal reason;
  final List<UDealReturnItem> items;
  final bool fetch;
  final String? note;

  factory UDealReturnParams.fromMap(Map<String, dynamic> json) => UDealReturnParams(
    reason: TagDeal.values.fromNumericIdOrThrow(json["reason"]),
    items: <UDealReturnItem>[for (final dynamic x in json["items"]) UDealReturnItem.fromMap(x)],
    fetch: json["fetch"] ?? false,
    note: json["note"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "reason": reason.number,
    "items": <dynamic>[for (final UDealReturnItem x in items) x.toMap()],
    "fetch": fetch,
    if (note != null) "note": note,
  };
}
