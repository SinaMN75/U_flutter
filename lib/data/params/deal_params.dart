part of "../data.dart";

class UDealContact {
  const UDealContact({
    this.kind = DealContactKind.emergency,
    this.fullName = "",
    this.phoneNumber = "",
    this.relation,
  });

  final DealContactKind kind;
  final String fullName;
  final String phoneNumber;
  final String? relation;

  factory UDealContact.fromMap(Map<String, dynamic> json) => UDealContact(
    kind: json["kind"] == null ? DealContactKind.emergency : DealContactKind.values.fromNumericIdOrThrow(json["kind"]),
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
  });

  final String? name;
  final String? plate;
  final String? phone;

  factory UDealDriver.fromMap(Map<String, dynamic> json) => UDealDriver(
    name: json["name"],
    plate: json["plate"],
    phone: json["phone"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (name != null) "name": name,
    if (plate != null) "plate": plate,
    if (phone != null) "phone": phone,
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
    this.application,
    this.mediaIds,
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
  final UDealApplication? application;
  final List<String>? mediaIds;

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
    application: json["application"] == null ? null : UDealApplication.fromMap(json["application"]),
    mediaIds: json["mediaIds"] == null ? null : List<String>.from(json["mediaIds"]),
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
    if (application != null) "application": application!.toMap(),
    if (mediaIds != null) "mediaIds": mediaIds,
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
  };
}

class UDealSummaryParams {
  const UDealSummaryParams({
    this.listingId,
    this.organizationId,
    this.day,
    this.from,
    this.to,
  });

  final String? listingId;
  final String? organizationId;
  final DateTime? day;
  final DateTime? from;
  final DateTime? to;

  factory UDealSummaryParams.fromMap(Map<String, dynamic> json) => UDealSummaryParams(
    listingId: json["listingId"],
    organizationId: json["organizationId"],
    day: json["day"] == null ? null : DateTime.parse(json["day"]),
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
    to: json["to"] == null ? null : DateTime.parse(json["to"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (listingId != null) "listingId": listingId,
    if (organizationId != null) "organizationId": organizationId,
    if (day != null) "day": day!.toIso8601String(),
    if (from != null) "from": from!.toIso8601String(),
    if (to != null) "to": to!.toIso8601String(),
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
  final DealRole? memberRole;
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
    memberRole: json["memberRole"] == null ? null : DealRole.values.fromNumericIdOrThrow(json["memberRole"]),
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
  };
}

class UDealContractParams {
  const UDealContractParams({
    this.language,
    this.clauses = const <UDealClause>[],
  });

  final LanguageCode? language;
  final List<UDealClause> clauses;

  factory UDealContractParams.fromMap(Map<String, dynamic> json) => UDealContractParams(
    language: json["language"] == null ? null : LanguageCode.values.fromNumericIdOrThrow(json["language"]),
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
  });

  final String title;
  final TagDealStep kind;
  final TagDealStep? stage;
  final String? note;
  final double? latePercentPerDay;
  final int? amountMinor;
  final DateTime? dueAt;

  factory UDealStepAddParams.fromMap(Map<String, dynamic> json) => UDealStepAddParams(
    title: json["title"] ?? "",
    kind: json["kind"] == null ? TagDealStep.stage : TagDealStep.values.fromNumericIdOrThrow(json["kind"]),
    stage: json["stage"] == null ? null : TagDealStep.values.fromNumericIdOrThrow(json["stage"]),
    note: json["note"],
    latePercentPerDay: json["latePercentPerDay"] == null ? null : (json["latePercentPerDay"] as num).toDouble(),
    amountMinor: json["amountMinor"],
    dueAt: json["dueAt"] == null ? null : DateTime.parse(json["dueAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "kind": kind.number,
    if (stage != null) "stage": stage!.number,
    if (note != null) "note": note,
    if (latePercentPerDay != null) "latePercentPerDay": latePercentPerDay,
    if (amountMinor != null) "amountMinor": amountMinor,
    if (dueAt != null) "dueAt": dueAt!.toIso8601String(),
  };
}
