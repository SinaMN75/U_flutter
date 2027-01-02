part of "../data.dart";

class UOrganizationCreateParams {
  UOrganizationCreateParams({
    required this.title,
    required this.ownerId,
    this.tags = const <int>[101],
    this.commissionPercent = 0,
    this.address,
    this.phoneNumber,
    this.nationalId,
    this.economicCode,
    this.cityCode,
    this.cardNumber,
    this.accountNumber,
    this.iBanNumber,
    this.adminUserIds,
    this.creatorId,
    this.detail1,
    this.detail2,
    this.id,
    this.licenceNumber,
    this.about,
    this.regionIds,
    this.languages,
    this.specialties,
    this.insuranceExpiresAt,
    this.foundedYear,
  });

  factory UOrganizationCreateParams.fromMap(Map<String, dynamic> json) => UOrganizationCreateParams(
    title: json["title"],
    ownerId: json["ownerId"],
    tags: json["tags"] == null ? <int>[101] : List<int>.from(json["tags"]),
    commissionPercent: json["commissionPercent"] == null ? 0 : (json["commissionPercent"] as num).toDouble(),
    address: json["address"],
    phoneNumber: json["phoneNumber"],
    nationalId: json["nationalId"],
    economicCode: json["economicCode"],
    cityCode: json["cityCode"],
    cardNumber: json["cardNumber"],
    accountNumber: json["accountNumber"],
    iBanNumber: json["iBanNumber"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
    licenceNumber: json["licenceNumber"],
    about: json["about"],
    regionIds: json["regionIds"] == null ? null : List<String>.from(json["regionIds"]),
    languages: json["languages"] == null ? null : List<String>.from(json["languages"]),
    specialties: json["specialties"] == null ? null : TagServiceCategory.values.fromNumbers(List<int>.from(json["specialties"])),
    insuranceExpiresAt: json["insuranceExpiresAt"] == null ? null : DateTime.parse(json["insuranceExpiresAt"]),
    foundedYear: json["foundedYear"],
  );

  final String title;
  final String ownerId;
  final List<int> tags;
  final double commissionPercent;
  final String? address;
  final String? phoneNumber;
  final String? nationalId;
  final String? economicCode;
  final String? cityCode;
  final String? cardNumber;
  final String? accountNumber;
  final String? iBanNumber;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;
  final String? licenceNumber;
  final String? about;
  final List<String>? regionIds;
  final List<String>? languages;
  final List<TagServiceCategory>? specialties;
  final DateTime? insuranceExpiresAt;
  final int? foundedYear;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "ownerId": ownerId,
    "tags": tags,
    "commissionPercent": commissionPercent,
    "address": address,
    "phoneNumber": phoneNumber,
    "nationalId": nationalId,
    "economicCode": economicCode,
    "cityCode": cityCode,
    "cardNumber": cardNumber,
    "accountNumber": accountNumber,
    "iBanNumber": iBanNumber,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
    if (licenceNumber != null) "licenceNumber": licenceNumber,
    if (about != null) "about": about,
    if (regionIds != null) "regionIds": regionIds,
    if (languages != null) "languages": languages,
    if (specialties != null) "specialties": specialties!.numbers,
    if (insuranceExpiresAt != null) "insuranceExpiresAt": insuranceExpiresAt!.toIso8601String(),
    if (foundedYear != null) "foundedYear": foundedYear,
  };
}

class UOrganizationUpdateParams {
  UOrganizationUpdateParams({
    required this.id,
    this.title,
    this.ownerId,
    this.commissionPercent,
    this.tags,
    this.addTags,
    this.removeTags,
    this.address,
    this.phoneNumber,
    this.nationalId,
    this.economicCode,
    this.cityCode,
    this.cardNumber,
    this.accountNumber,
    this.iBanNumber,
    this.addAdminUserIds,
    this.adminUserIds,
    this.detail1,
    this.detail2,
    this.removeAdminUserIds,
    this.licenceNumber,
    this.about,
    this.regionIds,
    this.languages,
    this.specialties,
    this.insuranceExpiresAt,
    this.foundedYear,
    this.branches,
    this.profileStatus,
    this.reviewNote,
    this.removeMemberId,
    this.member,
  });

  factory UOrganizationUpdateParams.fromMap(Map<String, dynamic> json) => UOrganizationUpdateParams(
    member: json["member"] == null ? null : UOrganizationMemberParams.fromMap(json["member"]),
    removeMemberId: json["removeMemberId"],
    id: json["id"],
    title: json["title"],
    ownerId: json["ownerId"],
    commissionPercent: json["commissionPercent"] == null ? null : (json["commissionPercent"] as num).toDouble(),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
    address: json["address"],
    phoneNumber: json["phoneNumber"],
    nationalId: json["nationalId"],
    economicCode: json["economicCode"],
    cityCode: json["cityCode"],
    cardNumber: json["cardNumber"],
    accountNumber: json["accountNumber"],
    iBanNumber: json["iBanNumber"],
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail1: json["detail1"],
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    licenceNumber: json["licenceNumber"],
    about: json["about"],
    regionIds: json["regionIds"] == null ? null : List<String>.from(json["regionIds"]),
    languages: json["languages"] == null ? null : List<String>.from(json["languages"]),
    specialties: json["specialties"] == null ? null : TagServiceCategory.values.fromNumbers(List<int>.from(json["specialties"])),
    insuranceExpiresAt: json["insuranceExpiresAt"] == null ? null : DateTime.parse(json["insuranceExpiresAt"]),
    foundedYear: json["foundedYear"],
    branches: json["branches"] == null ? null : <UOrganizationBranchParams>[for (final dynamic x in json["branches"]) UOrganizationBranchParams.fromMap(x)],
    profileStatus: json["profileStatus"] == null ? null : TagOrganization.values.fromNumericIdOrThrow(json["profileStatus"]),
    reviewNote: json["reviewNote"],
  );

  /// Alone: takes this member out; a member sends their own id to leave.
  /// Alone: adds or changes a member, invites an email, or accepts the user's own invite.
  final UOrganizationMemberParams? member;

  final String? removeMemberId;

  final String id;
  final String? title;
  final String? ownerId;
  final double? commissionPercent;
  final List<int>? tags;
  final List<int>? addTags;
  final List<int>? removeTags;
  final String? address;
  final String? phoneNumber;
  final String? nationalId;
  final String? economicCode;
  final String? cityCode;
  final String? cardNumber;
  final String? accountNumber;
  final String? iBanNumber;
  final List<String>? addAdminUserIds;
  final List<String>? adminUserIds;
  final String? detail1;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final String? licenceNumber;
  final String? about;
  final List<String>? regionIds;
  final List<String>? languages;
  final List<TagServiceCategory>? specialties;
  final DateTime? insuranceExpiresAt;
  final int? foundedYear;
  final List<UOrganizationBranchParams>? branches;
  final TagOrganization? profileStatus;
  final String? reviewNote;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (member != null) "member": member?.toMap(),
    if (removeMemberId != null) "removeMemberId": removeMemberId,
    "id": id,
    "title": title,
    "ownerId": ownerId,
    "commissionPercent": commissionPercent,
    "tags": tags,
    "addTags": addTags,
    "removeTags": removeTags,
    "address": address,
    "phoneNumber": phoneNumber,
    "nationalId": nationalId,
    "economicCode": economicCode,
    "cityCode": cityCode,
    "cardNumber": cardNumber,
    "accountNumber": accountNumber,
    "iBanNumber": iBanNumber,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (licenceNumber != null) "licenceNumber": licenceNumber,
    if (about != null) "about": about,
    if (regionIds != null) "regionIds": regionIds,
    if (languages != null) "languages": languages,
    if (specialties != null) "specialties": specialties!.numbers,
    if (insuranceExpiresAt != null) "insuranceExpiresAt": insuranceExpiresAt!.toIso8601String(),
    if (foundedYear != null) "foundedYear": foundedYear,
    if (branches != null) "branches": <dynamic>[for (final UOrganizationBranchParams x in branches!) x.toMap()],
    if (profileStatus != null) "profileStatus": profileStatus!.number,
    if (reviewNote != null) "reviewNote": reviewNote,
  };
}

class UOrganizationReadParams {
  UOrganizationReadParams({
    this.pageSize,
    this.pageNumber,
    this.title,
    this.ids,
    this.tags,
    this.fromDate,
    this.toDate,
    this.mine,
    this.module,
    this.creatorId,
    this.fromCreatedAt,
    this.orderBy,
    this.toCreatedAt,
    this.professionals = false,
    this.regionId,
    this.language,
    this.specialty,
    this.automotive,
  });

  factory UOrganizationReadParams.fromMap(Map<String, dynamic> json) => UOrganizationReadParams(
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    mine: json["mine"],
    module: json["module"],
    title: json["title"],
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    fromDate: json["fromDate"] == null ? null : DateTime.parse(json["fromDate"]),
    toDate: json["toDate"] == null ? null : DateTime.parse(json["toDate"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    professionals: json["professionals"] ?? false,
    regionId: json["regionId"],
    language: json["language"],
    specialty: json["specialty"] == null ? null : TagServiceCategory.values.fromNumericIdOrThrow(json["specialty"]),
    automotive: json["automotive"],
  );

  final int? pageSize;
  final int? pageNumber;
  final String? title;
  final List<String>? ids;
  final List<int>? tags;
  final DateTime? fromDate;
  final DateTime? toDate;
  final bool? mine;
  final int? module;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;
  final bool professionals;
  final String? regionId;
  final String? language;
  final TagServiceCategory? specialty;
  final bool? automotive;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "mine": mine,
    "module": module,
    "title": title,
    "ids": ids ?? <String>[],
    "tags": tags,
    "fromDate": fromDate?.toIso8601String(),
    "toDate": toDate?.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
    "professionals": professionals,
    if (regionId != null) "regionId": regionId,
    if (language != null) "language": language,
    if (specialty != null) "specialty": specialty!.number,
    if (automotive != null) "automotive": automotive,
  };
}

class UOrganizationMemberParams {
  UOrganizationMemberParams({
    this.userId,
    this.email,
    this.phoneNumber,
    this.firstName,
    this.lastName,
    this.permissions = const <int>[],
    this.places = const <UOrganizationMemberPlace>[],
  });

  factory UOrganizationMemberParams.fromMap(Map<String, dynamic> json) => UOrganizationMemberParams(
    userId: json["userId"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    permissions: json["permissions"] == null ? <int>[] : List<int>.from(json["permissions"]),
    places: json["places"] == null ? <UOrganizationMemberPlace>[] : List<UOrganizationMemberPlace>.from(json["places"].map((dynamic x) => UOrganizationMemberPlace.fromMap(x))),
  );

  final String? userId;

  /// Invites a person by email; they join when they accept.
  final String? email;
  final String? phoneNumber;
  final String? firstName;
  final String? lastName;
  final List<int> permissions;
  final List<UOrganizationMemberPlace> places;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    if (email != null) "email": email,
    "phoneNumber": phoneNumber,
    "firstName": firstName,
    "lastName": lastName,
    "permissions": permissions,
    "places": places.map((UOrganizationMemberPlace x) => x.toMap()).toList(),
  };
}

class UStaffShiftCreateParams {
  UStaffShiftCreateParams({
    required this.organizationId,
    required this.userId,
    required this.startAt,
    required this.endAt,
    this.tags = const <int>[],
    this.placeId,
    this.detail1,
    this.adminUserIds,
    this.creatorId,
    this.detail2,
    this.id,
  });

  factory UStaffShiftCreateParams.fromMap(Map<String, dynamic> json) => UStaffShiftCreateParams(
    organizationId: json["organizationId"],
    userId: json["userId"],
    startAt: DateTime.parse(json["startAt"]),
    endAt: DateTime.parse(json["endAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]),
    placeId: json["placeId"],
    detail1: json["detail1"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final String organizationId;
  final String userId;
  final DateTime startAt;
  final DateTime endAt;
  final List<int> tags;
  final String? placeId;
  final String? detail1;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail2;
  final String? id;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "userId": userId,
    "startAt": startAt.toIso8601String(),
    "endAt": endAt.toIso8601String(),
    "tags": tags,
    "placeId": placeId,
    "detail1": detail1,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class UStaffShiftUpdateParams {
  UStaffShiftUpdateParams({
    required this.id,
    this.userId,
    this.startAt,
    this.endAt,
    this.placeId,
    this.tags,
    this.detail1,
    this.addAdminUserIds,
    this.addTags,
    this.adminUserIds,
    this.detail2,
    this.removeAdminUserIds,
    this.removeTags,
    this.clock,
  });

  factory UStaffShiftUpdateParams.fromMap(Map<String, dynamic> json) => UStaffShiftUpdateParams(
    clock: json["clock"],
    id: json["id"],
    userId: json["userId"],
    startAt: json["startAt"] == null ? null : DateTime.parse(json["startAt"]),
    endAt: json["endAt"] == null ? null : DateTime.parse(json["endAt"]),
    placeId: json["placeId"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    detail1: json["detail1"],
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
  );

  /// Alone: clocks the member of the shift in, and the next time out.
  final bool? clock;

  final String id;
  final String? userId;
  final DateTime? startAt;
  final DateTime? endAt;
  final String? placeId;
  final List<int>? tags;
  final String? detail1;
  final List<String>? addAdminUserIds;
  final List<int>? addTags;
  final List<String>? adminUserIds;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final List<int>? removeTags;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (clock != null) "clock": clock,
    "id": id,
    "userId": userId,
    "startAt": startAt?.toIso8601String(),
    "endAt": endAt?.toIso8601String(),
    "placeId": placeId,
    "tags": tags,
    "detail1": detail1,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (addTags != null) "addTags": addTags,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (removeTags != null) "removeTags": removeTags,
  };
}

class UStaffShiftReadParams {
  UStaffShiftReadParams({
    this.organizationId,
    this.pageSize,
    this.pageNumber,
    this.userId,
    this.placeId,
    this.fromDate,
    this.toDate,
    this.creatorId,
    this.fromCreatedAt,
    this.ids,
    this.orderBy,
    this.tags,
    this.toCreatedAt,
  });

  factory UStaffShiftReadParams.fromMap(Map<String, dynamic> json) => UStaffShiftReadParams(
    organizationId: json["organizationId"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    userId: json["userId"],
    placeId: json["placeId"],
    fromDate: json["fromDate"] == null ? null : DateTime.parse(json["fromDate"]),
    toDate: json["toDate"] == null ? null : DateTime.parse(json["toDate"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String? organizationId;
  final int? pageSize;
  final int? pageNumber;
  final String? userId;
  final String? placeId;
  final DateTime? fromDate;
  final DateTime? toDate;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final List<int>? tags;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "userId": userId,
    "placeId": placeId,
    "fromDate": fromDate?.toIso8601String(),
    "toDate": toDate?.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (tags != null) "tags": tags,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  };
}

class UStaffTaskCreateParams {
  UStaffTaskCreateParams({
    required this.title,
    this.tags = const <int>[],
    this.organizationId,
    this.placeId,
    this.assigneeId,
    this.dueDate,
    this.description,
    this.location,
    this.roomId,
    this.bedId,
    this.adminUserIds,
    this.creatorId,
    this.detail1,
    this.detail2,
    this.id,
  });

  factory UStaffTaskCreateParams.fromMap(Map<String, dynamic> json) => UStaffTaskCreateParams(
    title: json["title"],
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]),
    organizationId: json["organizationId"],
    placeId: json["placeId"],
    assigneeId: json["assigneeId"],
    dueDate: json["dueDate"] == null ? null : DateTime.parse(json["dueDate"]),
    description: json["description"],
    location: json["location"],
    roomId: json["roomId"],
    bedId: json["bedId"],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final String title;
  final List<int> tags;
  final String? organizationId;
  final String? placeId;
  final String? assigneeId;
  final DateTime? dueDate;
  final String? description;
  final String? location;
  final String? roomId;
  final String? bedId;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail1;
  final String? detail2;
  final String? id;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "tags": tags,
    "organizationId": organizationId,
    "placeId": placeId,
    "assigneeId": assigneeId,
    "dueDate": dueDate?.toIso8601String(),
    "description": description,
    "location": location,
    "roomId": roomId,
    "bedId": bedId,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail1 != null) "detail1": detail1,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class UStaffTaskUpdateParams {
  UStaffTaskUpdateParams({
    required this.id,
    this.title,
    this.placeId,
    this.assigneeId,
    this.dueDate,
    this.description,
    this.location,
    this.doneNote,
    this.cost,
    this.tags,
    this.addAdminUserIds,
    this.addTags,
    this.adminUserIds,
    this.detail1,
    this.detail2,
    this.removeAdminUserIds,
    this.removeTags,
  });

  factory UStaffTaskUpdateParams.fromMap(Map<String, dynamic> json) => UStaffTaskUpdateParams(
    id: json["id"],
    title: json["title"],
    placeId: json["placeId"],
    assigneeId: json["assigneeId"],
    dueDate: json["dueDate"] == null ? null : DateTime.parse(json["dueDate"]),
    description: json["description"],
    location: json["location"],
    doneNote: json["doneNote"],
    cost: json["cost"] == null ? null : (json["cost"] as num).toDouble(),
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
  final String? placeId;
  final String? assigneeId;
  final DateTime? dueDate;
  final String? description;
  final String? location;
  final String? doneNote;
  final double? cost;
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
    "placeId": placeId,
    "assigneeId": assigneeId,
    "dueDate": dueDate?.toIso8601String(),
    "description": description,
    "location": location,
    "doneNote": doneNote,
    "cost": cost,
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

class UStaffTaskReadParams {
  UStaffTaskReadParams({
    this.organizationId,
    this.pageSize,
    this.pageNumber,
    this.tags,
    this.placeId,
    this.assigneeId,
    this.mine = false,
    this.creatorId,
    this.fromCreatedAt,
    this.ids,
    this.orderBy,
    this.toCreatedAt,
  });

  factory UStaffTaskReadParams.fromMap(Map<String, dynamic> json) => UStaffTaskReadParams(
    organizationId: json["organizationId"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    placeId: json["placeId"],
    assigneeId: json["assigneeId"],
    mine: json["mine"] ?? false,
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final String? organizationId;
  final int? pageSize;
  final int? pageNumber;
  final List<int>? tags;
  final String? placeId;
  final String? assigneeId;
  final bool mine;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "tags": tags,
    "placeId": placeId,
    "assigneeId": assigneeId,
    "mine": mine,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  };
}

class UOrganizationCustomerSetParams {
  UOrganizationCustomerSetParams({
    required this.organizationId,
    required this.userId,
    this.tags = const <int>[],
    this.note,
    this.stage,
    this.agentId,
  });

  factory UOrganizationCustomerSetParams.fromMap(Map<String, dynamic> json) => UOrganizationCustomerSetParams(
    organizationId: json["organizationId"],
    userId: json["userId"],
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]),
    note: json["note"],
    stage: json["stage"] == null ? null : TagOrganizationCustomer.values.fromNumericIdOrThrow(json["stage"]),
    agentId: json["agentId"],
  );

  final String organizationId;
  final String userId;
  final List<int> tags;
  final String? note;
  final TagOrganizationCustomer? stage;
  final String? agentId;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "userId": userId,
    "tags": tags,
    "note": note,
    if (stage != null) "stage": stage!.number,
    if (agentId != null) "agentId": agentId,
  };
}

class UOrganizationCustomerReadParams {
  UOrganizationCustomerReadParams({
    required this.organizationId,
    this.pageSize,
    this.pageNumber,
    this.tags,
    this.userId,
    this.creatorId,
    this.fromCreatedAt,
    this.ids,
    this.orderBy,
    this.toCreatedAt,
    this.leads = false,
    this.agentId,
    this.branchId,
  });

  factory UOrganizationCustomerReadParams.fromMap(Map<String, dynamic> json) => UOrganizationCustomerReadParams(
    organizationId: json["organizationId"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    userId: json["userId"],
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    leads: json["leads"] ?? false,
    agentId: json["agentId"],
    branchId: json["branchId"],
  );

  final String organizationId;
  final int? pageSize;
  final int? pageNumber;
  final List<int>? tags;
  final String? userId;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;
  final bool leads;
  final String? agentId;
  final String? branchId;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "tags": tags,
    "userId": userId,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
    "leads": leads,
    if (agentId != null) "agentId": agentId,
    if (branchId != null) "branchId": branchId,
  };
}

class UActivityLogReadParams {
  UActivityLogReadParams({
    this.organizationId,
    this.pageSize,
    this.pageNumber,
    this.tags,
    this.userId,
    this.path,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.ids,
    this.orderBy,
  });

  factory UActivityLogReadParams.fromMap(Map<String, dynamic> json) => UActivityLogReadParams(
    organizationId: json["organizationId"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    userId: json["userId"],
    path: json["path"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
  );

  final String? organizationId;
  final int? pageSize;
  final int? pageNumber;
  final List<int>? tags;
  final String? userId;
  final String? path;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final List<String>? ids;
  final TagOrderBy? orderBy;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "tags": tags,
    "userId": userId,
    "path": path,
    "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    "toCreatedAt": toCreatedAt?.toIso8601String(),
    if (creatorId != null) "creatorId": creatorId,
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
  };
}

class USubscriptionPlanCreateParams {
  USubscriptionPlanCreateParams({
    required this.title,
    required this.modules,
    required this.prices,
    this.tags = const <int>[101],
    this.order = 0,
    this.detail1,
    this.limits = const <UPlanLimit>[],
    this.features = const <String>[],
    this.trialDays = 0,
    this.apps = const <TagApp>[],
    this.texts = const <UPlanText>[],
    this.adminUserIds,
    this.creatorId,
    this.detail2,
    this.id,
  });

  factory USubscriptionPlanCreateParams.fromMap(Map<String, dynamic> json) => USubscriptionPlanCreateParams(
    title: json["title"],
    modules: List<int>.from(json["modules"]),
    prices: List<UPlanPrice>.from(json["prices"].map((dynamic x) => UPlanPrice.fromMap(x))),
    tags: json["tags"] == null ? <int>[101] : List<int>.from(json["tags"]),
    order: json["order"] ?? 0,
    detail1: json["detail1"],
    limits: json["limits"] == null ? <UPlanLimit>[] : List<UPlanLimit>.from(json["limits"].map((dynamic x) => UPlanLimit.fromMap(x))),
    features: json["features"] == null ? <String>[] : List<String>.from(json["features"]),
    trialDays: json["trialDays"] ?? 0,
    apps: <TagApp>[for (final dynamic x in json["apps"] ?? <dynamic>[]) TagApp.values.fromNumericIdOrThrow(x)],
    texts: <UPlanText>[for (final dynamic x in json["texts"] ?? <dynamic>[]) UPlanText.fromMap(x)],
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    creatorId: json["creatorId"],
    detail2: json["detail2"],
    id: json["id"],
  );

  final String title;
  final List<int> modules;
  final List<UPlanPrice> prices;
  final List<int> tags;
  final int order;
  final String? detail1;
  final List<UPlanLimit> limits;
  final List<String> features;
  final int trialDays;

  /// The apps that offer it; every app when empty.
  final List<TagApp> apps;
  final List<UPlanText> texts;
  final List<String>? adminUserIds;
  final String? creatorId;
  final String? detail2;
  final String? id;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "modules": modules,
    "prices": prices.map((UPlanPrice x) => x.toMap()).toList(),
    "tags": tags,
    "order": order,
    "detail1": detail1,
    "limits": limits.map((UPlanLimit x) => x.toMap()).toList(),
    "features": features,
    "trialDays": trialDays,
    "apps": apps.map((TagApp x) => x.number).toList(),
    "texts": texts.map((UPlanText x) => x.toMap()).toList(),
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (creatorId != null) "creatorId": creatorId,
    if (detail2 != null) "detail2": detail2,
    if (id != null) "id": id,
  };
}

class USubscriptionPlanUpdateParams {
  USubscriptionPlanUpdateParams({
    required this.id,
    this.title,
    this.modules,
    this.prices,
    this.tags,
    this.order,
    this.detail1,
    this.limits,
    this.features,
    this.trialDays,
    this.apps,
    this.texts,
    this.applyToHolders = false,
    this.addAdminUserIds,
    this.addTags,
    this.adminUserIds,
    this.detail2,
    this.removeAdminUserIds,
    this.removeTags,
  });

  factory USubscriptionPlanUpdateParams.fromMap(Map<String, dynamic> json) => USubscriptionPlanUpdateParams(
    id: json["id"],
    title: json["title"],
    modules: json["modules"] == null ? null : List<int>.from(json["modules"]),
    prices: json["prices"] == null ? null : List<UPlanPrice>.from(json["prices"].map((dynamic x) => UPlanPrice.fromMap(x))),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    order: json["order"],
    detail1: json["detail1"],
    limits: json["limits"] == null ? null : List<UPlanLimit>.from(json["limits"].map((dynamic x) => UPlanLimit.fromMap(x))),
    features: json["features"] == null ? null : List<String>.from(json["features"]),
    trialDays: json["trialDays"],
    apps: json["apps"] == null ? null : <TagApp>[for (final dynamic x in json["apps"]) TagApp.values.fromNumericIdOrThrow(x)],
    texts: json["texts"] == null ? null : <UPlanText>[for (final dynamic x in json["texts"]) UPlanText.fromMap(x)],
    applyToHolders: json["applyToHolders"] ?? false,
    addAdminUserIds: json["addAdminUserIds"] == null ? null : List<String>.from(json["addAdminUserIds"]),
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"]),
    adminUserIds: json["adminUserIds"] == null ? null : List<String>.from(json["adminUserIds"]),
    detail2: json["detail2"],
    removeAdminUserIds: json["removeAdminUserIds"] == null ? null : List<String>.from(json["removeAdminUserIds"]),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"]),
  );

  final String id;
  final String? title;
  final List<int>? modules;
  final List<UPlanPrice>? prices;
  final List<int>? tags;
  final int? order;
  final String? detail1;
  final List<UPlanLimit>? limits;
  final List<String>? features;
  final int? trialDays;
  final List<TagApp>? apps;
  final List<UPlanText>? texts;

  /// Also gives the plan's systems and limits to the ones who have it now.
  final bool applyToHolders;
  final List<String>? addAdminUserIds;
  final List<int>? addTags;
  final List<String>? adminUserIds;
  final String? detail2;
  final List<String>? removeAdminUserIds;
  final List<int>? removeTags;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "modules": modules,
    "prices": prices?.map((UPlanPrice x) => x.toMap()).toList(),
    "tags": tags,
    "order": order,
    "detail1": detail1,
    "limits": limits?.map((UPlanLimit x) => x.toMap()).toList(),
    "features": features,
    "trialDays": trialDays,
    if (apps != null) "apps": apps!.map((TagApp x) => x.number).toList(),
    if (texts != null) "texts": texts!.map((UPlanText x) => x.toMap()).toList(),
    if (applyToHolders) "applyToHolders": true,
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (addTags != null) "addTags": addTags,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (removeTags != null) "removeTags": removeTags,
  };
}

class USubscriptionDiscountCreateParams {
  USubscriptionDiscountCreateParams({required this.title, required this.tags, required this.rules, this.code, this.count});

  factory USubscriptionDiscountCreateParams.fromMap(Map<String, dynamic> json) => USubscriptionDiscountCreateParams(
    title: json["title"],
    tags: List<int>.from(json["tags"]),
    rules: UDiscountRules.fromMap(json["rules"]),
    code: json["code"],
    count: json["count"],
  );

  final String title;
  final List<int> tags;
  final UDiscountRules rules;

  /// Empty for a promotion; with [count], what every made code starts with.
  final String? code;

  /// Makes this many public codes that nobody can guess.
  final int? count;

  Map<String, dynamic> toMap() => <String, dynamic>{"title": title, "tags": tags, "rules": rules.toMap(), if (code != null) "code": code, if (count != null) "count": count};
}

class USubscriptionDiscountUpdateParams {
  USubscriptionDiscountUpdateParams({required this.id, this.title, this.tags, this.rules, this.code});

  factory USubscriptionDiscountUpdateParams.fromMap(Map<String, dynamic> json) => USubscriptionDiscountUpdateParams(
    id: json["id"],
    title: json["title"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    rules: json["rules"] == null ? null : UDiscountRules.fromMap(json["rules"]),
    code: json["code"],
  );

  final String id;
  final String? title;
  final List<int>? tags;

  /// Replaces all the rules when sent.
  final UDiscountRules? rules;
  final String? code;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    if (title != null) "title": title,
    if (tags != null) "tags": tags,
    if (rules != null) "rules": rules!.toMap(),
    if (code != null) "code": code,
  };
}

class USubscriptionDiscountReadParams {
  USubscriptionDiscountReadParams({this.pageSize = 100, this.pageNumber = 1, this.app, this.query, this.tags, this.ids});

  factory USubscriptionDiscountReadParams.fromMap(Map<String, dynamic> json) => USubscriptionDiscountReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
    query: json["query"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
  );

  final int pageSize;
  final int pageNumber;

  /// Also the discounts of every app.
  final TagApp? app;
  final String? query;
  final List<int>? tags;
  final List<String>? ids;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (app != null) "app": app!.number,
    if (query != null) "query": query,
    if (tags != null) "tags": tags,
    if (ids != null) "ids": ids,
  };
}

class USubscriptionPlanReadParams {
  USubscriptionPlanReadParams({this.module, this.app, this.tags, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.toCreatedAt, this.automotive});

  factory USubscriptionPlanReadParams.fromMap(Map<String, dynamic> json) => USubscriptionPlanReadParams(
    module: json["module"],
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    automotive: json["automotive"],
  );

  final int? module;

  /// Only the plans this app offers.
  final TagApp? app;
  final List<int>? tags;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;
  final bool? automotive;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "module": module,
    if (app != null) "app": app!.number,
    "tags": tags,
    "pageSize": 100,
    "pageNumber": 1,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
    if (automotive != null) "automotive": automotive,
  };
}

class USubscriptionGrantParams {
  USubscriptionGrantParams({this.organizationId, this.userId, this.planId, this.title, this.modules, this.limits, this.months = 0, this.days = 0});

  factory USubscriptionGrantParams.fromMap(Map<String, dynamic> json) => USubscriptionGrantParams(
    organizationId: json["organizationId"],
    userId: json["userId"],
    planId: json["planId"],
    title: json["title"],
    modules: json["modules"] == null ? null : List<int>.from(json["modules"]),
    limits: json["limits"] == null ? null : List<UPlanLimit>.from(json["limits"].map((dynamic x) => UPlanLimit.fromMap(x))),
    months: json["months"] ?? 0,
    days: json["days"] ?? 0,
  );

  /// Exactly one of [organizationId] and [userId].
  final String? organizationId;
  final String? userId;
  final String? planId;
  final String? title;
  final List<int>? modules;
  final List<UPlanLimit>? limits;
  final int months;
  final int days;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (organizationId != null) "organizationId": organizationId,
    if (userId != null) "userId": userId,
    "planId": planId,
    "title": title,
    "modules": modules,
    "limits": limits?.map((UPlanLimit x) => x.toMap()).toList(),
    "months": months,
    "days": days,
  };
}

class USubscriptionCancelParams {
  USubscriptionCancelParams({required this.subscriptionId, this.organizationId, this.autoRenew, this.refund = false});

  factory USubscriptionCancelParams.fromMap(Map<String, dynamic> json) => USubscriptionCancelParams(
    organizationId: json["organizationId"],
    subscriptionId: json["subscriptionId"],
    autoRenew: json["autoRenew"],
    refund: json["refund"] ?? false,
  );

  /// Empty for a personal subscription.
  final String? organizationId;
  final String subscriptionId;

  /// With a value, only turns automatic renewal on or off instead of cancelling.
  final bool? autoRenew;

  /// A manager also gives the unused part of its price back.
  final bool refund;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (organizationId != null) "organizationId": organizationId,
    "subscriptionId": subscriptionId,
    if (autoRenew != null) "autoRenew": autoRenew,
    if (refund) "refund": true,
  };
}

class USubscriptionQuoteParams {
  USubscriptionQuoteParams({required this.planId, this.months = 1, this.trial = false, this.organizationId, this.currency, this.discountCode, this.afterCurrent = false});

  factory USubscriptionQuoteParams.fromMap(Map<String, dynamic> json) => USubscriptionQuoteParams(
    planId: json["planId"],
    months: json["months"] ?? 1,
    trial: json["trial"] ?? false,
    organizationId: json["organizationId"],
    currency: json["currency"] == null ? null : TagCurrency.fromNumber(json["currency"]),
    discountCode: json["discountCode"],
    afterCurrent: json["afterCurrent"] ?? false,
  );

  final String? discountCode;

  /// Starts when the holder's other plans end, like moving to a smaller plan.
  final bool afterCurrent;
  final String planId;
  final int months;
  final bool trial;
  final String? organizationId;
  final TagCurrency? currency;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "planId": planId,
    "months": months,
    "trial": trial,
    "organizationId": organizationId,
    if (currency != null) "currency": currency!.number,
    if (discountCode != null) "discountCode": discountCode,
    if (afterCurrent) "afterCurrent": true,
  };
}

class USubscriptionBuyParams {
  USubscriptionBuyParams({
    required this.planId,
    this.months = 1,
    this.trial = false,
    this.organizationId,
    this.title,
    this.nationalId,
    this.economicCode,
    this.cityCode,
    this.fromWallet = false,
    this.cardNumber,
    this.accountNumber,
    this.iBanNumber,
    this.autoRenew = false,
    this.currency,
    this.discountCode,
    this.seenPrice,
    this.afterCurrent = false,
    this.store,
    this.purchaseToken,
  });

  factory USubscriptionBuyParams.fromMap(Map<String, dynamic> json) => USubscriptionBuyParams(
    planId: json["planId"],
    months: json["months"] ?? 1,
    trial: json["trial"] ?? false,
    organizationId: json["organizationId"],
    title: json["title"],
    nationalId: json["nationalId"],
    economicCode: json["economicCode"],
    cityCode: json["cityCode"],
    fromWallet: json["fromWallet"] ?? false,
    cardNumber: json["cardNumber"],
    accountNumber: json["accountNumber"],
    iBanNumber: json["iBanNumber"],
    autoRenew: json["autoRenew"] ?? false,
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    discountCode: json["discountCode"],
    seenPrice: (json["seenPrice"] as num?)?.toDouble(),
    afterCurrent: json["afterCurrent"] ?? false,
    store: json["store"] == null ? null : TagSubscription.values.fromNumericIdOrThrow(json["store"]),
    purchaseToken: json["purchaseToken"],
  );

  final String? discountCode;

  /// The price the buyer was shown; the server refuses a higher one instead of charging it silently.
  final double? seenPrice;

  /// Starts when the holder's other plans end, like moving to a smaller plan.
  final bool afterCurrent;

  final String planId;
  final int months;
  final bool trial;
  final String? organizationId;
  final String? title;
  final String? nationalId;
  final String? economicCode;
  final String? cityCode;
  final bool fromWallet;
  final String? cardNumber;
  final String? accountNumber;
  final String? iBanNumber;
  final bool autoRenew;
  final TagCurrency? currency;

  /// The app store that was already paid, like [TagSubscription.paidByBazaar], with the [purchaseToken] it gave.
  final TagSubscription? store;
  final String? purchaseToken;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "planId": planId,
    "months": months,
    "trial": trial,
    "organizationId": organizationId,
    "title": title,
    "nationalId": nationalId,
    "economicCode": economicCode,
    "cityCode": cityCode,
    "fromWallet": fromWallet,
    "cardNumber": cardNumber,
    "accountNumber": accountNumber,
    "iBanNumber": iBanNumber,
    "autoRenew": autoRenew,
    if (currency != null) "currency": currency!.number,
    if (discountCode != null) "discountCode": discountCode,
    if (seenPrice != null) "seenPrice": seenPrice,
    if (afterCurrent) "afterCurrent": true,
    if (store != null) "store": store!.number,
    if (purchaseToken != null) "purchaseToken": purchaseToken,
  };
}

class USubscriptionReadParams {
  const USubscriptionReadParams({
    this.pageSize = 20,
    this.pageNumber = 1,
    this.tags,
    this.organizationId,
    this.userId,
    this.planId,
    this.app,
    this.live = false,
    this.endingInDays,
    this.query,
    this.fromCreatedAt,
    this.toCreatedAt,
  });

  factory USubscriptionReadParams.fromMap(Map<String, dynamic> json) => USubscriptionReadParams(
    pageSize: json["pageSize"] ?? 20,
    pageNumber: json["pageNumber"] ?? 1,
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    organizationId: json["organizationId"],
    userId: json["userId"],
    planId: json["planId"],
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
    live: json["live"] ?? false,
    endingInDays: json["endingInDays"],
    query: json["query"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final int pageSize;
  final int pageNumber;
  final List<int>? tags;
  final String? organizationId;
  final String? userId;
  final String? planId;
  final TagApp? app;
  final bool live;
  final int? endingInDays;
  final String? query;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    if (tags != null) "tags": tags,
    if (organizationId != null) "organizationId": organizationId,
    if (userId != null) "userId": userId,
    if (planId != null) "planId": planId,
    if (app != null) "app": app!.number,
    if (live) "live": true,
    if (endingInDays != null) "endingInDays": endingInDays,
    if (query != null) "query": query,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt!.toUtc().toIso8601String(),
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt!.toUtc().toIso8601String(),
  };
}

class USubscriptionUsageParams {
  const USubscriptionUsageParams({this.organizationId, this.userId});

  factory USubscriptionUsageParams.fromMap(Map<String, dynamic> json) => USubscriptionUsageParams(organizationId: json["organizationId"], userId: json["userId"]);

  /// The caller's own when empty.
  final String? organizationId;
  final String? userId;

  Map<String, dynamic> toMap() => <String, dynamic>{if (organizationId != null) "organizationId": organizationId, if (userId != null) "userId": userId};
}

class USubscriptionReportParams {
  const USubscriptionReportParams({this.from, this.to, this.app});

  factory USubscriptionReportParams.fromMap(Map<String, dynamic> json) => USubscriptionReportParams(
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
    to: json["to"] == null ? null : DateTime.parse(json["to"]),
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
  );

  final DateTime? from;
  final DateTime? to;
  final TagApp? app;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (from != null) "from": from!.toUtc().toIso8601String(),
    if (to != null) "to": to!.toUtc().toIso8601String(),
    if (app != null) "app": app!.number,
  };
}

class UOrganizationSettlementRequestParams {
  UOrganizationSettlementRequestParams({required this.organizationId, required this.amount, this.iban, this.trackingCode, this.date, this.note});

  factory UOrganizationSettlementRequestParams.fromMap(Map<String, dynamic> json) => UOrganizationSettlementRequestParams(
    organizationId: json["organizationId"],
    amount: (json["amount"] as num).toDouble(),
    iban: json["iban"],
    trackingCode: json["trackingCode"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    note: json["note"],
  );

  final String organizationId;
  final double amount;
  final String? iban;
  final String? trackingCode;
  final DateTime? date;
  final String? note;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "amount": amount,
    "iban": iban,
    "trackingCode": trackingCode,
    "date": date?.toIso8601String(),
    "note": note,
  };
}

class UOrganizationSettlementProcessParams {
  UOrganizationSettlementProcessParams({required this.organizationId, required this.settlementId, required this.approve, this.note, this.trackingCode, this.date});

  factory UOrganizationSettlementProcessParams.fromMap(Map<String, dynamic> json) => UOrganizationSettlementProcessParams(
    organizationId: json["organizationId"],
    settlementId: json["settlementId"],
    approve: json["approve"],
    note: json["note"],
    trackingCode: json["trackingCode"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
  );

  final String organizationId;
  final String settlementId;
  final bool approve;
  final String? note;
  final String? trackingCode;
  final DateTime? date;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "settlementId": settlementId,
    "approve": approve,
    "note": note,
    "trackingCode": trackingCode,
    "date": date?.toIso8601String(),
  };
}

class UOrganizationBranchParams {
  const UOrganizationBranchParams({
    required this.title,
    this.id,
    this.regionId,
    this.address,
    this.phoneNumber,
  });

  final String title;
  final String? id;
  final String? regionId;
  final String? address;
  final String? phoneNumber;

  factory UOrganizationBranchParams.fromMap(Map<String, dynamic> json) => UOrganizationBranchParams(
    title: json["title"],
    id: json["id"],
    regionId: json["regionId"],
    address: json["address"],
    phoneNumber: json["phoneNumber"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    if (id != null) "id": id,
    if (regionId != null) "regionId": regionId,
    if (address != null) "address": address,
    if (phoneNumber != null) "phoneNumber": phoneNumber,
  };
}
