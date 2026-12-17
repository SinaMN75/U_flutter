part of "../data.dart";

class UDealJson {
  const UDealJson({
    this.detail1 = "",
    this.detail2 = "",
    this.message,
    this.reason,
    this.address,
    this.option,
    this.adults,
    this.children,
    this.lines = const <UDealLine>[],
    this.contacts = const <UDealContact>[],
    this.documents = const <UDealDocument>[],
    this.cancellation = const <UCancellationRule>[],
    this.items = const <UQuoteItem>[],
    this.application,
    this.contract,
    this.members = const <UDealMember>[],
    this.driver,
    this.payment,
    this.paidOutAt,
    this.refundMinor,
    this.creditMinor,
    this.groupCode,
    this.groupName,
    this.room,
    this.language,
    this.videoLink,
    this.guests = const <UDealGuest>[],
    this.checkInItems = const <UHandoverItem>[],
    this.checkOutItems = const <UHandoverItem>[],
    this.unitHistory = const <UDealUnitChange>[],
  });

  final String detail1;
  final String detail2;
  final String? message;
  final String? reason;
  final String? address;
  final String? option;
  final int? adults;
  final int? children;
  final List<UDealLine> lines;
  final List<UDealContact> contacts;
  final List<UDealDocument> documents;
  final List<UCancellationRule> cancellation;
  final List<UQuoteItem> items;
  final UDealApplication? application;
  final UDealContract? contract;
  final List<UDealMember> members;
  final UDealDriver? driver;
  final UWalletPayment? payment;
  final DateTime? paidOutAt;
  final int? refundMinor;
  final int? creditMinor;
  final String? groupCode;
  final String? groupName;
  final String? room;
  final String? language;
  final String? videoLink;
  final List<UDealGuest> guests;
  final List<UHandoverItem> checkInItems;
  final List<UHandoverItem> checkOutItems;
  final List<UDealUnitChange> unitHistory;

  factory UDealJson.fromMap(Map<String, dynamic> json) => UDealJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    message: json["message"],
    reason: json["reason"],
    address: json["address"],
    option: json["option"],
    adults: json["adults"],
    children: json["children"],
    lines: json["lines"] == null ? const <UDealLine>[] : <UDealLine>[for (final dynamic x in json["lines"]) UDealLine.fromMap(x)],
    contacts: json["contacts"] == null ? const <UDealContact>[] : <UDealContact>[for (final dynamic x in json["contacts"]) UDealContact.fromMap(x)],
    documents: json["documents"] == null ? const <UDealDocument>[] : <UDealDocument>[for (final dynamic x in json["documents"]) UDealDocument.fromMap(x)],
    cancellation: json["cancellation"] == null ? const <UCancellationRule>[] : <UCancellationRule>[for (final dynamic x in json["cancellation"]) UCancellationRule.fromMap(x)],
    items: json["items"] == null ? const <UQuoteItem>[] : <UQuoteItem>[for (final dynamic x in json["items"]) UQuoteItem.fromMap(x)],
    application: json["application"] == null ? null : UDealApplication.fromMap(json["application"]),
    contract: json["contract"] == null ? null : UDealContract.fromMap(json["contract"]),
    members: json["members"] == null ? const <UDealMember>[] : <UDealMember>[for (final dynamic x in json["members"]) UDealMember.fromMap(x)],
    driver: json["driver"] == null ? null : UDealDriver.fromMap(json["driver"]),
    payment: json["payment"] == null ? null : UWalletPayment.fromMap(json["payment"]),
    paidOutAt: json["paidOutAt"] == null ? null : DateTime.parse(json["paidOutAt"]),
    refundMinor: json["refundMinor"],
    creditMinor: json["creditMinor"],
    groupCode: json["groupCode"],
    groupName: json["groupName"],
    room: json["room"],
    language: json["language"],
    videoLink: json["videoLink"],
    guests: json["guests"] == null ? const <UDealGuest>[] : <UDealGuest>[for (final dynamic x in json["guests"]) UDealGuest.fromMap(x)],
    checkInItems: json["checkInItems"] == null ? const <UHandoverItem>[] : <UHandoverItem>[for (final dynamic x in json["checkInItems"]) UHandoverItem.fromMap(x)],
    checkOutItems: json["checkOutItems"] == null ? const <UHandoverItem>[] : <UHandoverItem>[for (final dynamic x in json["checkOutItems"]) UHandoverItem.fromMap(x)],
    unitHistory: json["unitHistory"] == null ? const <UDealUnitChange>[] : <UDealUnitChange>[for (final dynamic x in json["unitHistory"]) UDealUnitChange.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (message != null) "message": message,
    if (reason != null) "reason": reason,
    if (address != null) "address": address,
    if (option != null) "option": option,
    if (adults != null) "adults": adults,
    if (children != null) "children": children,
    "lines": <dynamic>[for (final UDealLine x in lines) x.toMap()],
    "contacts": <dynamic>[for (final UDealContact x in contacts) x.toMap()],
    "documents": <dynamic>[for (final UDealDocument x in documents) x.toMap()],
    "cancellation": <dynamic>[for (final UCancellationRule x in cancellation) x.toMap()],
    "items": <dynamic>[for (final UQuoteItem x in items) x.toMap()],
    if (application != null) "application": application!.toMap(),
    if (contract != null) "contract": contract!.toMap(),
    "members": <dynamic>[for (final UDealMember x in members) x.toMap()],
    if (driver != null) "driver": driver!.toMap(),
    if (payment != null) "payment": payment!.toMap(),
    if (paidOutAt != null) "paidOutAt": paidOutAt!.toIso8601String(),
    if (refundMinor != null) "refundMinor": refundMinor,
    if (creditMinor != null) "creditMinor": creditMinor,
    if (groupCode != null) "groupCode": groupCode,
    if (groupName != null) "groupName": groupName,
    if (room != null) "room": room,
    if (language != null) "language": language,
    if (videoLink != null) "videoLink": videoLink,
    "guests": <dynamic>[for (final UDealGuest x in guests) x.toMap()],
    "checkInItems": <dynamic>[for (final UHandoverItem x in checkInItems) x.toMap()],
    "checkOutItems": <dynamic>[for (final UHandoverItem x in checkOutItems) x.toMap()],
    "unitHistory": <dynamic>[for (final UDealUnitChange x in unitHistory) x.toMap()],
  };
}

class UDealStepJson {
  const UDealStepJson({
    this.detail1 = "",
    this.detail2 = "",
    this.title,
    this.note,
    this.proposedDueAt,
    this.signerId,
    this.version,
    this.percent,
    this.submittedBy,
    this.payment,
    this.latePercentPerDay,
    this.lateFeeMinor,
    this.deductedMinor,
  });

  final String detail1;
  final String detail2;
  final String? title;
  final String? note;
  final DateTime? proposedDueAt;
  final String? signerId;
  final int? version;
  final double? percent;
  final String? submittedBy;
  final UWalletPayment? payment;
  final double? latePercentPerDay;
  final int? lateFeeMinor;
  final int? deductedMinor;

  factory UDealStepJson.fromMap(Map<String, dynamic> json) => UDealStepJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    title: json["title"],
    note: json["note"],
    proposedDueAt: json["proposedDueAt"] == null ? null : DateTime.parse(json["proposedDueAt"]),
    signerId: json["signerId"],
    version: json["version"],
    percent: json["percent"] == null ? null : (json["percent"] as num).toDouble(),
    submittedBy: json["submittedBy"],
    payment: json["payment"] == null ? null : UWalletPayment.fromMap(json["payment"]),
    latePercentPerDay: json["latePercentPerDay"] == null ? null : (json["latePercentPerDay"] as num).toDouble(),
    lateFeeMinor: json["lateFeeMinor"],
    deductedMinor: json["deductedMinor"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (title != null) "title": title,
    if (note != null) "note": note,
    if (proposedDueAt != null) "proposedDueAt": proposedDueAt!.toIso8601String(),
    if (signerId != null) "signerId": signerId,
    if (version != null) "version": version,
    if (percent != null) "percent": percent,
    if (submittedBy != null) "submittedBy": submittedBy,
    if (payment != null) "payment": payment!.toMap(),
    if (latePercentPerDay != null) "latePercentPerDay": latePercentPerDay,
    if (lateFeeMinor != null) "lateFeeMinor": lateFeeMinor,
    if (deductedMinor != null) "deductedMinor": deductedMinor,
  };
}

class UDealLine {
  const UDealLine({
    required this.kind,
    required this.amountMinor,
    this.count,
  });

  final DealLineKind kind;
  final int amountMinor;
  final int? count;

  factory UDealLine.fromMap(Map<String, dynamic> json) => UDealLine(
    kind: DealLineKind.values.fromNumericIdOrThrow(json["kind"]),
    amountMinor: json["amountMinor"],
    count: json["count"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "kind": kind.number,
    "amountMinor": amountMinor,
    if (count != null) "count": count,
  };
}

class UDealContract {
  const UDealContract({
    this.version = 0,
    this.language,
    this.clauses = const <UDealClause>[],
    this.approvedById,
    this.approvedAt,
  });

  final int version;
  final LanguageCode? language;
  final List<UDealClause> clauses;
  final String? approvedById;
  final DateTime? approvedAt;

  factory UDealContract.fromMap(Map<String, dynamic> json) => UDealContract(
    version: json["version"] ?? 0,
    language: json["language"] == null ? null : LanguageCode.values.fromNumericIdOrThrow(json["language"]),
    clauses: json["clauses"] == null ? const <UDealClause>[] : <UDealClause>[for (final dynamic x in json["clauses"]) UDealClause.fromMap(x)],
    approvedById: json["approvedById"],
    approvedAt: json["approvedAt"] == null ? null : DateTime.parse(json["approvedAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "version": version,
    if (language != null) "language": language!.number,
    "clauses": <dynamic>[for (final UDealClause x in clauses) x.toMap()],
    if (approvedById != null) "approvedById": approvedById,
    if (approvedAt != null) "approvedAt": approvedAt!.toIso8601String(),
  };
}

class UDealMember {
  const UDealMember({
    required this.userId,
    required this.role,
  });

  final String userId;
  final DealRole role;

  factory UDealMember.fromMap(Map<String, dynamic> json) => UDealMember(
    userId: json["userId"],
    role: DealRole.values.fromNumericIdOrThrow(json["role"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "role": role.number,
  };
}

class UDealUnitChange {
  const UDealUnitChange({
    required this.until,
    this.unitId,
    this.room,
  });

  final DateTime until;
  final String? unitId;
  final String? room;

  factory UDealUnitChange.fromMap(Map<String, dynamic> json) => UDealUnitChange(
    until: DateTime.parse(json["until"]),
    unitId: json["unitId"],
    room: json["room"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "until": until.toIso8601String(),
    if (unitId != null) "unitId": unitId,
    if (room != null) "room": room,
  };
}

class UDealResponse {
  const UDealResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.code,
    required this.clientId,
    required this.providerId,
    required this.currency,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.organizationId,
    this.listingId,
    this.unitId,
    this.offerId,
    this.quoteId,
    this.amountMinor,
    this.startAt,
    this.endAt,
    this.respondBy,
    this.completedAt,
    this.quantity = 0,
    this.waitlistPosition,
    this.unit,
    this.address,
    this.steps,
    this.client,
    this.provider,
    this.listing,
    this.media,
  });

  final UDealJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagDeal> tags;
  final String code;
  final String clientId;
  final String providerId;
  final CurrencyCode currency;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? organizationId;
  final String? listingId;
  final String? unitId;
  final String? offerId;
  final String? quoteId;
  final int? amountMinor;
  final DateTime? startAt;
  final DateTime? endAt;
  final DateTime? respondBy;
  final DateTime? completedAt;
  final int quantity;
  final int? waitlistPosition;
  final UListingUnitResponse? unit;
  final String? address;
  final List<UDealStepResponse>? steps;
  final UUserResponse? client;
  final UUserResponse? provider;
  final UListingResponse? listing;
  final List<UMediaResponse>? media;

  factory UDealResponse.fromMap(Map<String, dynamic> json) => UDealResponse(
    jsonData: UDealJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagDeal.values.fromNumbers(List<int>.from(json["tags"])),
    code: json["code"],
    clientId: json["clientId"],
    providerId: json["providerId"],
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    organizationId: json["organizationId"],
    listingId: json["listingId"],
    unitId: json["unitId"],
    offerId: json["offerId"],
    quoteId: json["quoteId"],
    amountMinor: json["amountMinor"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    respondBy: json["respondBy"] == null ? null : DateTime.parse(json["respondBy"]),
    completedAt: json["completedAt"] == null ? null : DateTime.parse(json["completedAt"]),
    quantity: json["quantity"] ?? 0,
    waitlistPosition: json["waitlistPosition"],
    unit: json["unit"] == null ? null : UListingUnitResponse.fromMap(json["unit"]),
    address: json["address"],
    steps: json["steps"] == null ? null : <UDealStepResponse>[for (final dynamic x in json["steps"]) UDealStepResponse.fromMap(x)],
    client: json["client"] == null ? null : UUserResponse.fromMap(json["client"]),
    provider: json["provider"] == null ? null : UUserResponse.fromMap(json["provider"]),
    listing: json["listing"] == null ? null : UListingResponse.fromMap(json["listing"]),
    media: json["media"] == null ? null : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "code": code,
    "clientId": clientId,
    "providerId": providerId,
    "currency": currency.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (organizationId != null) "organizationId": organizationId,
    if (listingId != null) "listingId": listingId,
    if (unitId != null) "unitId": unitId,
    if (offerId != null) "offerId": offerId,
    if (quoteId != null) "quoteId": quoteId,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (startAt != null) "startAt": startAt!.toIso8601String(),
    if (endAt != null) "endAt": endAt!.toIso8601String(),
    if (respondBy != null) "respondBy": respondBy!.toIso8601String(),
    if (completedAt != null) "completedAt": completedAt!.toIso8601String(),
    "quantity": quantity,
    if (waitlistPosition != null) "waitlistPosition": waitlistPosition,
    if (unit != null) "unit": unit!.toMap(),
    if (address != null) "address": address,
    if (steps != null) "steps": <dynamic>[for (final UDealStepResponse x in steps!) x.toMap()],
    if (client != null) "client": client!.toMap(),
    if (provider != null) "provider": provider!.toMap(),
    if (listing != null) "listing": listing!.toMap(),
    if (media != null) "media": <dynamic>[for (final UMediaResponse x in media!) x.toMap()],
  };
}

class UDealSummaryResponse {
  const UDealSummaryResponse({
    this.arrivals = 0,
    this.departures = 0,
    this.inHouse = 0,
    this.checkedIn = 0,
    this.people = 0,
    this.requests = 0,
    this.waitlisted = 0,
    this.visits = 0,
    this.units = 0,
    this.occupancyPercent = 0.0,
    this.revenue = const <UDealMoney>[],
    this.due = const <UDealMoney>[],
    this.clients = 0,
    this.newClients = 0,
    this.cities = const <UDealCityCount>[],
  });

  final int arrivals;
  final int departures;
  final int inHouse;
  final int checkedIn;
  final int people;
  final int requests;
  final int waitlisted;
  final int visits;
  final int units;
  final double occupancyPercent;
  final List<UDealMoney> revenue;
  final List<UDealMoney> due;
  final int clients;
  final int newClients;
  final List<UDealCityCount> cities;

  factory UDealSummaryResponse.fromMap(Map<String, dynamic> json) => UDealSummaryResponse(
    arrivals: json["arrivals"] ?? 0,
    departures: json["departures"] ?? 0,
    inHouse: json["inHouse"] ?? 0,
    checkedIn: json["checkedIn"] ?? 0,
    people: json["people"] ?? 0,
    requests: json["requests"] ?? 0,
    waitlisted: json["waitlisted"] ?? 0,
    visits: json["visits"] ?? 0,
    units: json["units"] ?? 0,
    occupancyPercent: json["occupancyPercent"] == null ? 0.0 : (json["occupancyPercent"] as num).toDouble(),
    revenue: json["revenue"] == null ? const <UDealMoney>[] : <UDealMoney>[for (final dynamic x in json["revenue"]) UDealMoney.fromMap(x)],
    due: json["due"] == null ? const <UDealMoney>[] : <UDealMoney>[for (final dynamic x in json["due"]) UDealMoney.fromMap(x)],
    clients: json["clients"] ?? 0,
    newClients: json["newClients"] ?? 0,
    cities: json["cities"] == null ? const <UDealCityCount>[] : <UDealCityCount>[for (final dynamic x in json["cities"]) UDealCityCount.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "arrivals": arrivals,
    "departures": departures,
    "inHouse": inHouse,
    "checkedIn": checkedIn,
    "people": people,
    "requests": requests,
    "waitlisted": waitlisted,
    "visits": visits,
    "units": units,
    "occupancyPercent": occupancyPercent,
    "revenue": <dynamic>[for (final UDealMoney x in revenue) x.toMap()],
    "due": <dynamic>[for (final UDealMoney x in due) x.toMap()],
    "clients": clients,
    "newClients": newClients,
    "cities": <dynamic>[for (final UDealCityCount x in cities) x.toMap()],
  };
}

class UDealStepResponse {
  const UDealStepResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.order = 0,
    this.dueAt,
    this.doneAt,
    this.amountMinor,
    this.media = const <UMediaResponse>[],
  });

  final UDealStepJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagDealStep> tags;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final int order;
  final DateTime? dueAt;
  final DateTime? doneAt;
  final int? amountMinor;
  final List<UMediaResponse> media;

  factory UDealStepResponse.fromMap(Map<String, dynamic> json) => UDealStepResponse(
    jsonData: UDealStepJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagDealStep.values.fromNumbers(List<int>.from(json["tags"])),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    order: json["order"] ?? 0,
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
    doneAt: json["doneAt"] == null ? null : DateTime.parse(json["doneAt"]),
    amountMinor: json["amountMinor"],
    media: json["media"] == null ? const <UMediaResponse>[] : <UMediaResponse>[for (final dynamic x in json["media"]) UMediaResponse.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    "order": order,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
    if (doneAt != null) "doneAt": doneAt!.toIso8601String(),
    if (amountMinor != null) "amountMinor": amountMinor,
    "media": <dynamic>[for (final UMediaResponse x in media) x.toMap()],
  };
}

class UDealMoney {
  const UDealMoney({
    required this.currency,
    this.amountMinor = 0,
  });

  final CurrencyCode currency;
  final int amountMinor;

  factory UDealMoney.fromMap(Map<String, dynamic> json) => UDealMoney(
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    amountMinor: json["amountMinor"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "currency": currency.number,
    "amountMinor": amountMinor,
  };
}

class UDealCityCount {
  const UDealCityCount({
    required this.regionId,
    required this.title,
    this.count = 0,
  });

  final String regionId;
  final String title;
  final int count;

  factory UDealCityCount.fromMap(Map<String, dynamic> json) => UDealCityCount(
    regionId: json["regionId"],
    title: json["title"],
    count: json["count"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "regionId": regionId,
    "title": title,
    "count": count,
  };
}
