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
  });

  factory UOrganizationUpdateParams.fromMap(Map<String, dynamic> json) => UOrganizationUpdateParams(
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
  );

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

  Map<String, dynamic> toMap() => <String, dynamic>{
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
  };
}

class UOrganizationMemberParams {
  UOrganizationMemberParams({required this.organizationId, this.userId, this.phoneNumber, this.firstName, this.lastName, this.permissions = const <int>[], this.places = const <UOrganizationMemberPlace>[]});

  factory UOrganizationMemberParams.fromMap(Map<String, dynamic> json) => UOrganizationMemberParams(
    organizationId: json["organizationId"],
    userId: json["userId"],
    phoneNumber: json["phoneNumber"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    permissions: json["permissions"] == null ? <int>[] : List<int>.from(json["permissions"]),
    places: json["places"] == null ? <UOrganizationMemberPlace>[] : List<UOrganizationMemberPlace>.from(json["places"].map((dynamic x) => UOrganizationMemberPlace.fromMap(x))),
  );

  final String organizationId;
  final String? userId;
  final String? phoneNumber;
  final String? firstName;
  final String? lastName;
  final List<int> permissions;
  final List<UOrganizationMemberPlace> places;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "userId": userId,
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
  });

  factory UStaffShiftUpdateParams.fromMap(Map<String, dynamic> json) => UStaffShiftUpdateParams(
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
  });

  factory UOrganizationCustomerSetParams.fromMap(Map<String, dynamic> json) => UOrganizationCustomerSetParams(
    organizationId: json["organizationId"],
    userId: json["userId"],
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]),
    note: json["note"],
  );

  final String organizationId;
  final String userId;
  final List<int> tags;
  final String? note;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "userId": userId,
    "tags": tags,
    "note": note,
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
    if (addAdminUserIds != null) "addAdminUserIds": addAdminUserIds,
    if (addTags != null) "addTags": addTags,
    if (adminUserIds != null) "adminUserIds": adminUserIds,
    if (detail2 != null) "detail2": detail2,
    if (removeAdminUserIds != null) "removeAdminUserIds": removeAdminUserIds,
    if (removeTags != null) "removeTags": removeTags,
  };
}

class USubscriptionPlanReadParams {
  USubscriptionPlanReadParams({this.module, this.tags, this.creatorId, this.fromCreatedAt, this.ids, this.orderBy, this.toCreatedAt});

  factory USubscriptionPlanReadParams.fromMap(Map<String, dynamic> json) => USubscriptionPlanReadParams(
    module: json["module"],
    tags: json["tags"] == null ? null : List<int>.from(json["tags"]),
    creatorId: json["creatorId"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    ids: json["ids"] == null ? null : List<String>.from(json["ids"]),
    orderBy: json["orderBy"] == null ? null : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
  );

  final int? module;
  final List<int>? tags;
  final String? creatorId;
  final DateTime? fromCreatedAt;
  final List<String>? ids;
  final TagOrderBy? orderBy;
  final DateTime? toCreatedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "module": module,
    "tags": tags,
    "pageSize": 100,
    "pageNumber": 1,
    if (creatorId != null) "creatorId": creatorId,
    if (fromCreatedAt != null) "fromCreatedAt": fromCreatedAt?.toUtc().toIso8601String(),
    if (ids != null) "ids": ids,
    if (orderBy != null) "orderBy": orderBy?.number,
    if (toCreatedAt != null) "toCreatedAt": toCreatedAt?.toUtc().toIso8601String(),
  };
}

class USubscriptionGrantParams {
  USubscriptionGrantParams({required this.organizationId, this.planId, this.title, this.modules, this.limits, this.months = 0, this.days = 0});

  factory USubscriptionGrantParams.fromMap(Map<String, dynamic> json) => USubscriptionGrantParams(
    organizationId: json["organizationId"],
    planId: json["planId"],
    title: json["title"],
    modules: json["modules"] == null ? null : List<int>.from(json["modules"]),
    limits: json["limits"] == null ? null : List<UPlanLimit>.from(json["limits"].map((dynamic x) => UPlanLimit.fromMap(x))),
    months: json["months"] ?? 0,
    days: json["days"] ?? 0,
  );

  final String organizationId;
  final String? planId;
  final String? title;
  final List<int>? modules;
  final List<UPlanLimit>? limits;
  final int months;
  final int days;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "planId": planId,
    "title": title,
    "modules": modules,
    "limits": limits?.map((UPlanLimit x) => x.toMap()).toList(),
    "months": months,
    "days": days,
  };
}

class USubscriptionCancelParams {
  USubscriptionCancelParams({required this.organizationId, required this.subscriptionId});

  factory USubscriptionCancelParams.fromMap(Map<String, dynamic> json) => USubscriptionCancelParams(
    organizationId: json["organizationId"],
    subscriptionId: json["subscriptionId"],
  );

  final String organizationId;
  final String subscriptionId;

  Map<String, dynamic> toMap() => <String, dynamic>{"organizationId": organizationId, "subscriptionId": subscriptionId};
}

class USubscriptionQuoteParams {
  USubscriptionQuoteParams({required this.planId, this.months = 1, this.trial = false, this.organizationId});

  factory USubscriptionQuoteParams.fromMap(Map<String, dynamic> json) => USubscriptionQuoteParams(
    planId: json["planId"],
    months: json["months"] ?? 1,
    trial: json["trial"] ?? false,
    organizationId: json["organizationId"],
  );

  final String planId;
  final int months;
  final bool trial;
  final String? organizationId;

  Map<String, dynamic> toMap() => <String, dynamic>{"planId": planId, "months": months, "trial": trial, "organizationId": organizationId};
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
  );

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
