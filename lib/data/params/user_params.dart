part of "../data.dart";

class UUserCreateParams {
  UUserCreateParams({
    required this.userName,
    required this.password,
    required this.tags,
    this.phoneNumber,
    this.email,
    this.landLine,
    this.firstName,
    this.lastName,
    this.nationalCode,
    this.bio,
    this.color,
    this.birthdate,
    this.weight,
    this.height,
    this.fatherName,
    this.fcmToken,
    this.nationalCardFront,
    this.nationalCardBack,
    this.birthCertificateFirst,
    this.birthCertificateSecond,
    this.birthCertificateThird,
    this.birthCertificateForth,
    this.birthCertificateFifth,
    this.visualAuthentication,
    this.eSignature,
    this.detail1,
    this.detail2,
    this.id,
    this.creatorId,
    this.adminUserIds,
  });

  factory UUserCreateParams.fromJson(String str) => UUserCreateParams.fromMap(json.decode(str));

  factory UUserCreateParams.fromMap(Map<String, dynamic> json) => UUserCreateParams(
    userName: json["userName"],
    password: json["password"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    landLine: json["landLine"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    nationalCode: json["nationalCode"],
    bio: json["bio"],
    color: json["color"],
    birthdate: json["birthdate"] == null ? null : DateTime.parse(json["birthdate"]),
    weight: json["weight"]?.toDouble(),
    height: json["height"]?.toDouble(),
    fatherName: json["fatherName"],
    fcmToken: json["fcmToken"],
    nationalCardFront: json["nationalCardFront"],
    nationalCardBack: json["nationalCardBack"],
    birthCertificateFirst: json["birthCertificateFirst"],
    birthCertificateSecond: json["birthCertificateSecond"],
    birthCertificateThird: json["birthCertificateThird"],
    birthCertificateForth: json["birthCertificateForth"],
    birthCertificateFifth: json["birthCertificateFifth"],
    visualAuthentication: json["visualAuthentication"],
    eSignature: json["eSignature"],
    tags: List<int>.from(json["tags"].map((dynamic x) => x)),
    detail1: json["detail1"],
    detail2: json["detail2"],
    id: json["id"],
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
  );
  final String userName;
  final String password;
  final String? phoneNumber;
  final String? email;
  final String? landLine;
  final String? firstName;
  final String? lastName;
  final String? nationalCode;
  final String? bio;
  final String? color;
  final DateTime? birthdate;
  final double? weight;
  final double? height;
  final String? fatherName;
  final String? fcmToken;
  final String? nationalCardFront;
  final String? nationalCardBack;
  final String? birthCertificateFirst;
  final String? birthCertificateSecond;
  final String? birthCertificateThird;
  final String? birthCertificateForth;
  final String? birthCertificateFifth;
  final String? visualAuthentication;
  final String? eSignature;
  final List<int> tags;
  final String? detail1;
  final String? detail2;
  final String? id;
  final String? creatorId;
  final List<String>? adminUserIds;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userName": userName,
    "password": password,
    "phoneNumber": phoneNumber,
    "email": email,
    "landLine": landLine == null ? null : _landlineForWrite(landLine!),
    "firstName": firstName,
    "lastName": lastName,
    "nationalCode": nationalCode,
    "bio": bio,
    "color": color,
    "birthdate": birthdate?.toIso8601String(),
    "weight": weight,
    "height": height,
    "fatherName": fatherName,
    "fcmToken": fcmToken,
    "nationalCardFront": nationalCardFront,
    "nationalCardBack": nationalCardBack,
    "birthCertificateFirst": birthCertificateFirst,
    "birthCertificateSecond": birthCertificateSecond,
    "birthCertificateThird": birthCertificateThird,
    "birthCertificateForth": birthCertificateForth,
    "birthCertificateFifth": birthCertificateFifth,
    "visualAuthentication": visualAuthentication,
    "eSignature": eSignature,
    "tags": List<dynamic>.from(tags.map((dynamic x) => x)),
    "detail1": detail1,
    "detail2": detail2,
    "id": id,
    "creatorId": creatorId,
    "adminUserIds": adminUserIds == null ? <dynamic>[] : List<dynamic>.from(adminUserIds!.map((String x) => x)),
  };
}

class UUserReadParams {
  UUserReadParams({
    this.query,
    this.userName,
    this.landLine,
    this.firstName,
    this.lastName,
    this.nationalCode,
    this.phoneNumber,
    this.email,
    this.bio,
    this.startBirthDate,
    this.endBirthDate,
    this.pageSize,
    this.pageNumber,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.selectorArgs,
    this.orderBy,
    this.ids,
    this.creatorId,
    this.referred = false,
    this.app,
  });

  factory UUserReadParams.fromJson(String str) => UUserReadParams.fromMap(json.decode(str));

  factory UUserReadParams.fromMap(Map<String, dynamic> json) => UUserReadParams(
    query: json["query"],
    userName: json["userName"],
    landLine: json["landLine"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    nationalCode: json["nationalCode"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    bio: json["bio"],
    startBirthDate: json["startBirthDate"] == null ? null : DateTime.parse(json["startBirthDate"]),
    endBirthDate: json["endBirthDate"] == null ? null : DateTime.parse(json["endBirthDate"]),
    pageSize: json["pageSize"] ?? 0,
    pageNumber: json["pageNumber"] ?? 0,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"].map((dynamic x) => x)),
    selectorArgs: json["selectorArgs"] == null ? null : UUserSelectorArgs.fromMap(json["selectorArgs"]),
    orderBy: json["orderBy"],
    ids: json["ids"] == null ? <String>[] : List<String>.from(json["ids"]!.map((dynamic x) => x)),
    creatorId: json["creatorId"],
    referred: json["referred"] ?? false,
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
  );
  final String? query;
  final String? userName;
  final String? landLine;
  final String? firstName;
  final String? lastName;
  final String? nationalCode;
  final String? phoneNumber;
  final String? email;
  final String? bio;
  final DateTime? startBirthDate;
  final DateTime? endBirthDate;
  final int? pageSize;
  final int? pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final List<int>? tags;
  final UUserSelectorArgs? selectorArgs;
  final int? orderBy;
  final List<String>? ids;
  final String? creatorId;
  final bool referred;

  /// Only the people who use this app; for a platform manager.
  final TagApp? app;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "query": query,
    "userName": userName,
    "landLine": landLine,
    "firstName": firstName,
    "lastName": lastName,
    "nationalCode": nationalCode,
    "phoneNumber": phoneNumber,
    "email": email,
    "bio": bio,
    "startBirthDate": startBirthDate?.toIso8601String(),
    "endBirthDate": endBirthDate?.toIso8601String(),
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    "toCreatedAt": toCreatedAt?.toIso8601String(),
    "tags": tags == null ? null : List<dynamic>.from(tags!.map((dynamic x) => x)),
    "selectorArgs": selectorArgs?.toMap(),
    "orderBy": orderBy,
    "ids": ids == null ? <dynamic>[] : List<dynamic>.from(ids!.map((String x) => x)),
    "creatorId": creatorId,
    if (referred) "referred": referred,
    if (app != null) "app": app!.number,
  };
}

class UUserUpdateParams {
  UUserUpdateParams({
    required this.id,
    this.password,
    this.landLine,
    this.firstName,
    this.lastName,
    this.nationalCode,
    this.userName,
    this.phoneNumber,
    this.email,
    this.bio,
    this.color,
    this.birthdate,
    this.fcmToken,
    this.muteFollowAlerts,
    this.muteLowStock,
    this.quietFrom,
    this.quietTo,
    this.utcOffsetMinutes,
    this.fatherName,
    this.country,
    this.city,
    this.weight,
    this.height,
    this.addTags,
    this.removeTags,
    this.tags,
    this.nationalCardFront,
    this.nationalCardBack,
    this.birthCertificateFirst,
    this.birthCertificateSecond,
    this.birthCertificateThird,
    this.birthCertificateForth,
    this.birthCertificateFifth,
    this.visualAuthentication,
    this.eSignature,
    this.nationalCardFrontRejectionReason,
    this.nationalCardBackRejectionReason,
    this.birthCertificateFirstRejectionReason,
    this.birthCertificateSecondRejectionReason,
    this.birthCertificateThirdRejectionReason,
    this.birthCertificateForthRejectionReason,
    this.birthCertificateFifthRejectionReason,
    this.visualAuthenticationRejectionReason,
    this.eSignatureRejectionReason,
    this.detail1,
    this.detail2,
    this.adminUserIds,
    this.addAdminUserIds,
    this.removeAdminUserIds,
    this.marketCountry,
    this.currency,
    this.areaUnit,
    this.favoriteRegionIds,
    this.visitHours,
    this.visitMinutes,
    this.identityDocument,
    this.identityApproved,
    this.quietFromMinute,
    this.quietToMinute,
    this.timeZone,
    this.deleteAccount,
    this.endSessionIds,
    this.identityRejectionReason,
    this.licence,
    this.licenceApproved,
    this.places,
    this.blockUserId,
    this.unblockUserId,
    this.distanceUnit,
    this.pushApp,
  });

  factory UUserUpdateParams.fromJson(String str) => UUserUpdateParams.fromMap(json.decode(str));

  factory UUserUpdateParams.fromMap(Map<String, dynamic> json) => UUserUpdateParams(
    password: json["password"],
    landLine: json["landLine"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    nationalCode: json["nationalCode"],
    userName: json["userName"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    bio: json["bio"],
    color: json["color"],
    birthdate: json["birthdate"] == null ? null : DateTime.parse(json["birthdate"]),
    fcmToken: json["fcmToken"],
    fatherName: json["fatherName"],
    country: json["country"],
    city: json["city"],
    weight: json["weight"]?.toDouble(),
    height: json["height"]?.toDouble(),
    nationalCardFront: json["nationalCardFront"],
    nationalCardBack: json["nationalCardBack"],
    birthCertificateFirst: json["birthCertificateFirst"],
    birthCertificateSecond: json["birthCertificateSecond"],
    birthCertificateThird: json["birthCertificateThird"],
    birthCertificateForth: json["birthCertificateForth"],
    birthCertificateFifth: json["birthCertificateFifth"],
    visualAuthentication: json["visualAuthentication"],
    eSignature: json["eSignature"],
    nationalCardFrontRejectionReason: json["nationalCardFrontRejectionReason"],
    nationalCardBackRejectionReason: json["nationalCardBackRejectionReason"],
    birthCertificateFirstRejectionReason: json["birthCertificateFirstRejectionReason"],
    birthCertificateSecondRejectionReason: json["birthCertificateSecondRejectionReason"],
    birthCertificateThirdRejectionReason: json["birthCertificateThirdRejectionReason"],
    birthCertificateForthRejectionReason: json["birthCertificateForthRejectionReason"],
    birthCertificateFifthRejectionReason: json["birthCertificateFifthRejectionReason"],
    visualAuthenticationRejectionReason: json["visualAuthenticationRejectionReason"],
    eSignatureRejectionReason: json["eSignatureRejectionReason"],
    id: json["id"],
    addTags: json["addTags"] == null ? null : List<int>.from(json["addTags"].map((dynamic x) => x)),
    removeTags: json["removeTags"] == null ? null : List<int>.from(json["removeTags"].map((dynamic x) => x)),
    tags: json["tags"] == null ? null : List<int>.from(json["tags"].map((dynamic x) => x)),
    detail1: json["detail1"],
    detail2: json["detail2"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
    addAdminUserIds: json["addAdminUserIds"] == null ? <String>[] : List<String>.from(json["addAdminUserIds"]!.map((dynamic x) => x)),
    removeAdminUserIds: json["removeAdminUserIds"] == null ? <String>[] : List<String>.from(json["removeAdminUserIds"]!.map((dynamic x) => x)),
    muteFollowAlerts: json["muteFollowAlerts"],
    muteLowStock: json["muteLowStock"],
    quietFrom: json["quietFrom"],
    quietTo: json["quietTo"],
    utcOffsetMinutes: json["utcOffsetMinutes"],
    marketCountry: json["marketCountry"] == null ? null : TagCountry.values.fromNumericIdOrThrow(json["marketCountry"]),
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    areaUnit: json["areaUnit"] == null ? null : TagAreaUnit.values.fromNumericIdOrThrow(json["areaUnit"]),
    favoriteRegionIds: json["favoriteRegionIds"] == null ? null : List<String>.from(json["favoriteRegionIds"]),
    visitHours: json["visitHours"] == null ? null : <UWeeklyHours>[for (final dynamic x in json["visitHours"]) UWeeklyHours.fromMap(x)],
    visitMinutes: json["visitMinutes"],
    identityDocument: json["identityDocument"] == null ? null : TagUser.values.fromNumericIdOrThrow(json["identityDocument"]),
    identityApproved: json["identityApproved"],
    quietFromMinute: json["quietFromMinute"],
    quietToMinute: json["quietToMinute"],
    timeZone: json["timeZone"],
    deleteAccount: json["deleteAccount"],
    endSessionIds: json["endSessionIds"] == null ? null : List<String>.from(json["endSessionIds"]),
    identityRejectionReason: json["identityRejectionReason"],
    licence: json["licence"] == null ? null : UDrivingLicence.fromMap(json["licence"]),
    licenceApproved: json["licenceApproved"],
    places: json["places"] == null ? null : <UUserPlace>[for (final dynamic x in json["places"]) UUserPlace.fromMap(x)],
    blockUserId: json["blockUserId"],
    unblockUserId: json["unblockUserId"],
    distanceUnit: json["distanceUnit"] == null ? null : TagDistanceUnit.values.fromNumericIdOrThrow(json["distanceUnit"]),
    pushApp: json["pushApp"],
  );
  final String? password;
  final String? landLine;
  final String? firstName;
  final String? lastName;
  final String? nationalCode;
  final String? userName;
  final String? phoneNumber;
  final String? email;
  final String? bio;
  final String? color;
  final DateTime? birthdate;
  final String? fcmToken;
  final bool? muteFollowAlerts;
  final bool? muteLowStock;

  /// HH:mm; an empty string for both turns quiet hours off.
  final String? quietFrom;
  final String? quietTo;
  final int? utcOffsetMinutes;
  final String? fatherName;
  final String? country;
  final String? city;
  final double? weight;
  final double? height;
  final String id;
  final List<int>? addTags;
  final List<int>? removeTags;
  final List<int>? tags;
  final String? nationalCardFront;
  final String? nationalCardBack;
  final String? birthCertificateFirst;
  final String? birthCertificateSecond;
  final String? birthCertificateThird;
  final String? birthCertificateForth;
  final String? birthCertificateFifth;
  final String? visualAuthentication;
  final String? eSignature;
  final String? nationalCardFrontRejectionReason;
  final String? nationalCardBackRejectionReason;
  final String? birthCertificateFirstRejectionReason;
  final String? birthCertificateSecondRejectionReason;
  final String? birthCertificateThirdRejectionReason;
  final String? birthCertificateForthRejectionReason;
  final String? birthCertificateFifthRejectionReason;
  final String? visualAuthenticationRejectionReason;
  final String? eSignatureRejectionReason;
  final String? detail1;
  final String? detail2;
  final List<String>? adminUserIds;
  final List<String>? addAdminUserIds;
  final List<String>? removeAdminUserIds;
  final TagCountry? marketCountry;
  final TagCurrency? currency;
  final TagAreaUnit? areaUnit;
  final List<String>? favoriteRegionIds;
  final List<UWeeklyHours>? visitHours;
  final int? visitMinutes;
  final TagUser? identityDocument;
  final bool? identityApproved;
  final int? quietFromMinute;
  final int? quietToMinute;
  final String? timeZone;
  final bool? deleteAccount;
  final List<String>? endSessionIds;
  final String? identityRejectionReason;
  final UDrivingLicence? licence;
  final bool? licenceApproved;
  final List<UUserPlace>? places;
  final String? blockUserId;
  final String? unblockUserId;
  final TagDistanceUnit? distanceUnit;
  final String? pushApp;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "password": password,
    "landLine": landLine == null ? null : _landlineForWrite(landLine!),
    "firstName": firstName,
    "lastName": lastName,
    "nationalCode": nationalCode,
    "userName": userName,
    "phoneNumber": phoneNumber,
    "email": email,
    "bio": bio,
    "color": color,
    "birthdate": birthdate?.toIso8601String(),
    "fcmToken": fcmToken,
    "muteFollowAlerts": muteFollowAlerts,
    "muteLowStock": muteLowStock,
    "quietFrom": quietFrom,
    "quietTo": quietTo,
    "utcOffsetMinutes": utcOffsetMinutes,
    "fatherName": fatherName,
    "country": country,
    "city": city,
    "weight": weight,
    "height": height,
    "nationalCardFront": nationalCardFront,
    "nationalCardBack": nationalCardBack,
    "birthCertificateFirst": birthCertificateFirst,
    "birthCertificateSecond": birthCertificateSecond,
    "birthCertificateThird": birthCertificateThird,
    "birthCertificateForth": birthCertificateForth,
    "birthCertificateFifth": birthCertificateFifth,
    "visualAuthentication": visualAuthentication,
    "eSignature": eSignature,
    "nationalCardFrontRejectionReason": nationalCardFrontRejectionReason,
    "nationalCardBackRejectionReason": nationalCardBackRejectionReason,
    "birthCertificateFirstRejectionReason": birthCertificateFirstRejectionReason,
    "birthCertificateSecondRejectionReason": birthCertificateSecondRejectionReason,
    "birthCertificateThirdRejectionReason": birthCertificateThirdRejectionReason,
    "birthCertificateForthRejectionReason": birthCertificateForthRejectionReason,
    "birthCertificateFifthRejectionReason": birthCertificateFifthRejectionReason,
    "visualAuthenticationRejectionReason": visualAuthenticationRejectionReason,
    "eSignatureRejectionReason": eSignatureRejectionReason,
    "id": id,
    "addTags": addTags == null ? null : List<dynamic>.from(addTags!.map((dynamic x) => x)),
    "removeTags": removeTags == null ? null : List<dynamic>.from(removeTags!.map((dynamic x) => x)),
    "tags": tags == null ? null : List<dynamic>.from(tags!.map((dynamic x) => x)),
    "detail1": detail1,
    "detail2": detail2,
    "adminUserIds": adminUserIds == null ? <dynamic>[] : List<dynamic>.from(adminUserIds!.map((String x) => x)),
    "addAdminUserIds": addAdminUserIds == null ? <dynamic>[] : List<dynamic>.from(addAdminUserIds!.map((String x) => x)),
    "removeAdminUserIds": removeAdminUserIds == null ? <dynamic>[] : List<dynamic>.from(removeAdminUserIds!.map((String x) => x)),
    if (marketCountry != null) "marketCountry": marketCountry!.number,
    if (currency != null) "currency": currency!.number,
    if (areaUnit != null) "areaUnit": areaUnit!.number,
    if (favoriteRegionIds != null) "favoriteRegionIds": favoriteRegionIds,
    if (visitHours != null) "visitHours": <dynamic>[for (final UWeeklyHours x in visitHours!) x.toMap()],
    if (visitMinutes != null) "visitMinutes": visitMinutes,
    if (identityDocument != null) "identityDocument": identityDocument!.number,
    if (identityApproved != null) "identityApproved": identityApproved,
    if (quietFromMinute != null) "quietFromMinute": quietFromMinute,
    if (quietToMinute != null) "quietToMinute": quietToMinute,
    if (timeZone != null) "timeZone": timeZone,
    if (deleteAccount != null) "deleteAccount": deleteAccount,
    if (endSessionIds != null) "endSessionIds": endSessionIds,
    if (identityRejectionReason != null) "identityRejectionReason": identityRejectionReason,
    if (licence != null) "licence": licence!.toMap(),
    if (licenceApproved != null) "licenceApproved": licenceApproved,
    if (places != null) "places": <dynamic>[for (final UUserPlace x in places!) x.toMap()],
    if (blockUserId != null) "blockUserId": blockUserId,
    if (unblockUserId != null) "unblockUserId": unblockUserId,
    if (distanceUnit != null) "distanceUnit": distanceUnit!.number,
    if (pushApp != null) "pushApp": pushApp,
  };
}

class UWeeklyHours {
  const UWeeklyHours({
    this.day = 0,
    this.fromMinute = 0,
    this.toMinute = 0,
  });

  final int day;
  final int fromMinute;
  final int toMinute;

  factory UWeeklyHours.fromMap(Map<String, dynamic> json) => UWeeklyHours(
    day: json["day"] ?? 0,
    fromMinute: json["fromMinute"] ?? 0,
    toMinute: json["toMinute"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "day": day,
    "fromMinute": fromMinute,
    "toMinute": toMinute,
  };
}

class UDrivingLicence {
  const UDrivingLicence({
    required this.country,
    required this.issuedAt,
    required this.expiresAt,
    this.number,
    this.classes,
    this.sentAt,
    this.reviewedAt,
    this.rejectionReason,
  });

  final String country;
  final DateTime issuedAt;
  final DateTime expiresAt;
  final String? number;
  final String? classes;
  final DateTime? sentAt;
  final DateTime? reviewedAt;
  final String? rejectionReason;

  factory UDrivingLicence.fromMap(Map<String, dynamic> json) => UDrivingLicence(
    country: json["country"],
    issuedAt: DateTime.parse(json["issuedAt"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    number: json["number"],
    classes: json["classes"],
    sentAt: json["sentAt"] == null ? null : DateTime.parse(json["sentAt"]),
    reviewedAt: json["reviewedAt"] == null ? null : DateTime.parse(json["reviewedAt"]),
    rejectionReason: json["rejectionReason"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "country": country,
    "issuedAt": issuedAt.toIso8601String(),
    "expiresAt": expiresAt.toIso8601String(),
    if (number != null) "number": number,
    if (classes != null) "classes": classes,
    if (sentAt != null) "sentAt": sentAt!.toIso8601String(),
    if (reviewedAt != null) "reviewedAt": reviewedAt!.toIso8601String(),
    if (rejectionReason != null) "rejectionReason": rejectionReason,
  };
}

class UUserPlace {
  const UUserPlace({
    required this.title,
    this.kind = TagUser.placeOther,
    this.address,
    this.latitude,
    this.longitude,
  });

  final String title;
  final TagUser kind;
  final String? address;
  final double? latitude;
  final double? longitude;

  factory UUserPlace.fromMap(Map<String, dynamic> json) => UUserPlace(
    title: json["title"],
    kind: json["kind"] == null ? TagUser.placeOther : TagUser.values.fromNumericIdOrThrow(json["kind"]),
    address: json["address"],
    latitude: json["latitude"] == null ? null : (json["latitude"] as num).toDouble(),
    longitude: json["longitude"] == null ? null : (json["longitude"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "kind": kind.number,
    if (address != null) "address": address,
    if (latitude != null) "latitude": latitude,
    if (longitude != null) "longitude": longitude,
  };
}
