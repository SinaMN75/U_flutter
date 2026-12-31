part of "../data.dart";

extension TagListExtension on UUserResponse {
  bool isMale() => tags.contains(TagUser.male.number);

  bool isFemaleMale() => tags.contains(TagUser.female.number);

  bool isSystemAdmin() => tags.contains(TagUser.systemAdmin.number);

  bool isSuperAdmin() => isSystemAdmin() || tags.contains(TagUser.superAdmin.number);

  bool isSubAdmin() => tags.contains(TagUser.subAdmin.number);

  bool hasPermission(TagUser permission) => isSystemAdmin() || isSuperAdmin() || isSubAdmin() && tags.contains(permission.number);

  int adminRank() => isSystemAdmin()
      ? 3
      : isSystemAdmin() || isSuperAdmin()
      ? 2
      : isSubAdmin()
      ? 1
      : 0;

  /// The document sent for identity verification.
  TagUser? get identityDocument => TagUser.identityDocuments.where((TagUser t) => tags.contains(t.number)).firstOrNull;

  String get displayName {
    final String full = "${firstName ?? ""} ${lastName ?? ""}".trim();
    if (full.isNotEmpty) return full;
    return userName;
  }
}

class UUserResponse {
  final String id;
  final DateTime createdAt;
  final UUserJson jsonData;
  final List<int> tags;
  final String userName;
  final String? landLine;
  final String? phoneNumber;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? nationalCode;
  final String? bio;
  final DateTime? birthdate;
  final String? nationalCardFront;
  final String? nationalCardBack;
  final String? birthCertificateFirst;
  final String? birthCertificateSecond;
  final String? birthCertificateThird;
  final String? birthCertificateForth;
  final String? birthCertificateFifth;
  final String? visualAuthentication;
  final String? eSignature;
  final List<UMediaResponse>? media;
  final List<UMerchantResponse>? merchants;
  final List<UWalletResponse>? wallets;
  final List<UTxnResponse>? txns;
  final List<UBankAccountResponse>? bankAccounts;
  final List<USimCardResponse>? simCards;
  final List<UOrganizationResponse>? organizations;
  final UUserResponse? creator;
  final String? creatorId;
  final List<String> adminUserIds;
  final List<UOrganizationSubscription>? subscriptions;
  final List<UUserSessionResponse>? sessions;

  /// The apps the person uses, the last one first; only for a platform manager who asks for them.
  final List<UUserAppResponse>? apps;
  final bool? referralRewarded;

  UUserResponse({
    required this.id,
    required this.createdAt,
    required this.jsonData,
    required this.tags,
    required this.userName,
    required this.adminUserIds,
    this.landLine,
    this.phoneNumber,
    this.email,
    this.firstName,
    this.lastName,
    this.nationalCode,
    this.bio,
    this.birthdate,
    this.nationalCardFront,
    this.nationalCardBack,
    this.birthCertificateFirst,
    this.birthCertificateSecond,
    this.birthCertificateThird,
    this.birthCertificateForth,
    this.birthCertificateFifth,
    this.visualAuthentication,
    this.eSignature,
    this.media,
    this.merchants,
    this.wallets,
    this.txns,
    this.bankAccounts,
    this.simCards,
    this.organizations,
    this.creator,
    this.creatorId,
    this.subscriptions,
    this.sessions,
    this.apps,
    this.referralRewarded,
  });

  factory UUserResponse.fromJson(String str) => UUserResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UUserResponse.fromMap(Map<String, dynamic> json) => UUserResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    jsonData: UUserJson.fromMap(json["jsonData"]),
    tags: List<int>.from(json["tags"].map((dynamic x) => x)),
    userName: json["userName"] ?? "",
    landLine: json["landLine"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    nationalCode: json["nationalCode"],
    bio: json["bio"],
    birthdate: json["birthdate"] == null ? null : DateTime.parse(json["birthdate"]),
    nationalCardFront: json["nationalCardFront"],
    nationalCardBack: json["nationalCardBack"],
    birthCertificateFirst: json["birthCertificateFirst"],
    birthCertificateSecond: json["birthCertificateSecond"],
    birthCertificateThird: json["birthCertificateThird"],
    birthCertificateForth: json["birthCertificateForth"],
    birthCertificateFifth: json["birthCertificateFifth"],
    visualAuthentication: json["visualAuthentication"],
    eSignature: json["eSignature"],
    media: json["media"] == null ? <UMediaResponse>[] : List<UMediaResponse>.from(json["media"].map((dynamic x) => UMediaResponse.fromMap(x))),
    merchants: json["merchants"] == null ? <UMerchantResponse>[] : List<UMerchantResponse>.from(json["merchants"].map((dynamic x) => UMerchantResponse.fromMap(x))),
    wallets: json["wallets"] == null ? <UWalletResponse>[] : List<UWalletResponse>.from(json["wallets"].map((dynamic x) => UWalletResponse.fromMap(x))),
    txns: json["txns"] == null ? <UTxnResponse>[] : List<UTxnResponse>.from(json["txns"].map((dynamic x) => UTxnResponse.fromMap(x))),
    bankAccounts: json["bankAccounts"] == null ? <UBankAccountResponse>[] : List<UBankAccountResponse>.from(json["bankAccounts"].map((dynamic x) => UBankAccountResponse.fromMap(x))),
    simCards: json["simCards"] == null ? <USimCardResponse>[] : List<USimCardResponse>.from(json["simCards"].map((dynamic x) => USimCardResponse.fromMap(x))),
    organizations: json["organizations"] == null ? null : List<UOrganizationResponse>.from(json["organizations"].map((dynamic x) => UOrganizationResponse.fromMap(x))),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
    subscriptions: json["subscriptions"] == null ? null : <UOrganizationSubscription>[for (final dynamic x in json["subscriptions"]) UOrganizationSubscription.fromMap(x)],
    sessions: json["sessions"] == null ? null : <UUserSessionResponse>[for (final dynamic x in json["sessions"]) UUserSessionResponse.fromMap(x)],
    apps: json["apps"] == null ? null : <UUserAppResponse>[for (final dynamic x in json["apps"]) UUserAppResponse.fromMap(x)],
    referralRewarded: json["referralRewarded"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "jsonData": jsonData.toMap(),
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "userName": userName,
    "landLine": landLine,
    "phoneNumber": phoneNumber,
    "email": email,
    "firstName": firstName,
    "lastName": lastName,
    "nationalCode": nationalCode,
    "bio": bio,
    "birthdate": birthdate?.toIso8601String(),
    "nationalCardFront": nationalCardFront,
    "nationalCardBack": nationalCardBack,
    "birthCertificateFirst": birthCertificateFirst,
    "birthCertificateSecond": birthCertificateSecond,
    "birthCertificateThird": birthCertificateThird,
    "birthCertificateForth": birthCertificateForth,
    "birthCertificateFifth": birthCertificateFifth,
    "visualAuthentication": visualAuthentication,
    "eSignature": eSignature,
    "media": media == null ? null : List<dynamic>.from(media!.map((UMediaResponse x) => x.toMap())),
    "merchants": merchants == null ? null : List<dynamic>.from(merchants!.map((UMerchantResponse x) => x.toMap())),
    "wallets": wallets == null ? null : List<dynamic>.from(wallets!.map((UWalletResponse x) => x.toMap())),
    "txns": txns == null ? null : List<dynamic>.from(txns!.map((UTxnResponse x) => x.toMap())),
    "bankAccounts": bankAccounts == null ? null : List<dynamic>.from(bankAccounts!.map((UBankAccountResponse x) => x.toMap())),
    "simCards": simCards == null ? null : List<dynamic>.from(simCards!.map((USimCardResponse x) => x.toMap())),
    "organizations": organizations == null ? null : List<dynamic>.from(organizations!.map((UOrganizationResponse x) => x.toMap())),
    "creator": creator?.toMap(),
    "creatorId": creatorId,
    "adminUserIds": List<dynamic>.from(adminUserIds.map((String x) => x)),
    if (subscriptions != null) "subscriptions": <dynamic>[for (final UOrganizationSubscription x in subscriptions!) x.toMap()],
    if (sessions != null) "sessions": <dynamic>[for (final UUserSessionResponse x in sessions!) x.toMap()],
    if (apps != null) "apps": <dynamic>[for (final UUserAppResponse x in apps!) x.toMap()],
    if (referralRewarded != null) "referralRewarded": referralRewarded,
  };
}

class UUserJson {
  UUserJson({
    this.fcmToken,
    this.muteFollowAlerts = false,
    this.muteLowStock = false,
    this.quietFrom,
    this.quietTo,
    this.weight,
    this.height,
    this.fatherName,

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
    this.country,
    this.city,
    this.referralCode,
    this.referrerId,
    this.utcOffsetMinutes = 0,
    this.color,
    this.marketCountry,
    this.currency,
    this.areaUnit,
    this.favoriteRegionIds = const <String>[],
    this.visitHours = const <UWeeklyHours>[],
    this.visitMinutes,
    this.identitySentAt,
    this.identityReviewedAt,
    this.identityRejectionReason,
    this.quietFromMinute,
    this.quietToMinute,
    this.timeZone,
    this.lastSeenAt,
    this.deletionRequestedAt,
    this.referralRewardedAt,
    this.licence,
    this.places = const <UUserPlace>[],
    this.blockedUserIds = const <String>[],
    this.pushDevices = const <UPushDevice>[],
    this.distanceUnit,
  });

  factory UUserJson.fromJson(String str) => UUserJson.fromMap(json.decode(str));

  factory UUserJson.fromMap(Map<String, dynamic> json) => UUserJson(
    fcmToken: json["fcmToken"],
    muteFollowAlerts: json["muteFollowAlerts"] ?? false,
    muteLowStock: json["muteLowStock"] ?? false,
    quietFrom: json["quietFrom"],
    quietTo: json["quietTo"],
    weight: json["weight"]?.toDouble(),
    height: json["height"]?.toDouble(),
    fatherName: json["fatherName"],
    nationalCardFrontRejectionReason: json["nationalCardFrontRejectionReason"],
    nationalCardBackRejectionReason: json["nationalCardBackRejectionReason"],
    birthCertificateFirstRejectionReason: json["birthCertificateFirstRejectionReason"],
    birthCertificateSecondRejectionReason: json["birthCertificateSecondRejectionReason"],
    birthCertificateThirdRejectionReason: json["birthCertificateThirdRejectionReason"],
    birthCertificateForthRejectionReason: json["birthCertificateForthRejectionReason"],
    birthCertificateFifthRejectionReason: json["birthCertificateFifthRejectionReason"],
    visualAuthenticationRejectionReason: json["visualAuthenticationRejectionReason"],
    eSignatureRejectionReason: json["eSignatureRejectionReason"],
    detail1: json["detail1"],
    detail2: json["detail2"],
    country: json["country"],
    city: json["city"],
    referralCode: json["referralCode"],
    referrerId: json["referrerId"],
    utcOffsetMinutes: json["utcOffsetMinutes"] ?? 0,
    color: json["color"],
    marketCountry: json["marketCountry"] == null ? null : TagCountry.values.fromNumericIdOrThrow(json["marketCountry"]),
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    areaUnit: json["areaUnit"] == null ? null : TagAreaUnit.values.fromNumericIdOrThrow(json["areaUnit"]),
    favoriteRegionIds: json["favoriteRegionIds"] == null ? const <String>[] : List<String>.from(json["favoriteRegionIds"]),
    visitHours: json["visitHours"] == null ? const <UWeeklyHours>[] : <UWeeklyHours>[for (final dynamic x in json["visitHours"]) UWeeklyHours.fromMap(x)],
    visitMinutes: json["visitMinutes"],
    identitySentAt: json["identitySentAt"] == null ? null : DateTime.parse(json["identitySentAt"]),
    identityReviewedAt: json["identityReviewedAt"] == null ? null : DateTime.parse(json["identityReviewedAt"]),
    identityRejectionReason: json["identityRejectionReason"],
    quietFromMinute: json["quietFromMinute"],
    quietToMinute: json["quietToMinute"],
    timeZone: json["timeZone"],
    lastSeenAt: json["lastSeenAt"] == null ? null : DateTime.parse(json["lastSeenAt"]),
    deletionRequestedAt: json["deletionRequestedAt"] == null ? null : DateTime.parse(json["deletionRequestedAt"]),
    referralRewardedAt: json["referralRewardedAt"] == null ? null : DateTime.parse(json["referralRewardedAt"]),
    licence: json["licence"] == null ? null : UDrivingLicence.fromMap(json["licence"]),
    places: json["places"] == null ? const <UUserPlace>[] : <UUserPlace>[for (final dynamic x in json["places"]) UUserPlace.fromMap(x)],
    blockedUserIds: json["blockedUserIds"] == null ? const <String>[] : List<String>.from(json["blockedUserIds"]),
    pushDevices: json["pushDevices"] == null ? const <UPushDevice>[] : <UPushDevice>[for (final dynamic x in json["pushDevices"]) UPushDevice.fromMap(x)],
    distanceUnit: json["distanceUnit"] == null ? null : TagDistanceUnit.values.fromNumericIdOrThrow(json["distanceUnit"]),
  );
  final String? fcmToken;
  final bool muteFollowAlerts;
  final bool muteLowStock;

  /// Quiet hours (HH:mm, the user's own time); null means none.
  final String? quietFrom;
  final String? quietTo;
  final double? weight;
  final double? height;
  final String? fatherName;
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
  final String? country;
  final String? city;
  final String? referralCode;
  final String? referrerId;

  /// Minutes from UTC; the server uses it for quiet hours.
  final int utcOffsetMinutes;

  /// Card colour, `#RRGGBB`. Null when the user has no colour.
  final String? color;
  final TagCountry? marketCountry;
  final TagCurrency? currency;
  final TagAreaUnit? areaUnit;
  final List<String> favoriteRegionIds;
  final List<UWeeklyHours> visitHours;
  final int? visitMinutes;
  final DateTime? identitySentAt;
  final DateTime? identityReviewedAt;
  final String? identityRejectionReason;
  final int? quietFromMinute;
  final int? quietToMinute;
  final String? timeZone;
  final DateTime? lastSeenAt;
  final DateTime? deletionRequestedAt;
  final DateTime? referralRewardedAt;
  final UDrivingLicence? licence;
  final List<UUserPlace> places;
  final List<String> blockedUserIds;
  final List<UPushDevice> pushDevices;
  final TagDistanceUnit? distanceUnit;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "fcmToken": fcmToken,
    "muteFollowAlerts": muteFollowAlerts,
    "muteLowStock": muteLowStock,
    "quietFrom": quietFrom,
    "quietTo": quietTo,
    "weight": weight,
    "height": height,
    "fatherName": fatherName,
    "nationalCardFrontRejectionReason": nationalCardFrontRejectionReason,
    "nationalCardBackRejectionReason": nationalCardBackRejectionReason,
    "birthCertificateFirstRejectionReason": birthCertificateFirstRejectionReason,
    "birthCertificateSecondRejectionReason": birthCertificateSecondRejectionReason,
    "birthCertificateThirdRejectionReason": birthCertificateThirdRejectionReason,
    "birthCertificateForthRejectionReason": birthCertificateForthRejectionReason,
    "birthCertificateFifthRejectionReason": birthCertificateFifthRejectionReason,
    "visualAuthenticationRejectionReason": visualAuthenticationRejectionReason,
    "eSignatureRejectionReason": eSignatureRejectionReason,
    "detail1": detail1,
    "detail2": detail2,
    "country": country,
    "city": city,
    "referralCode": referralCode,
    "referrerId": referrerId,
    "utcOffsetMinutes": utcOffsetMinutes,
    "color": color,
    if (marketCountry != null) "marketCountry": marketCountry!.number,
    if (currency != null) "currency": currency!.number,
    if (areaUnit != null) "areaUnit": areaUnit!.number,
    "favoriteRegionIds": favoriteRegionIds,
    "visitHours": <dynamic>[for (final UWeeklyHours x in visitHours) x.toMap()],
    if (visitMinutes != null) "visitMinutes": visitMinutes,
    if (identitySentAt != null) "identitySentAt": identitySentAt!.toIso8601String(),
    if (identityReviewedAt != null) "identityReviewedAt": identityReviewedAt!.toIso8601String(),
    if (identityRejectionReason != null) "identityRejectionReason": identityRejectionReason,
    if (quietFromMinute != null) "quietFromMinute": quietFromMinute,
    if (quietToMinute != null) "quietToMinute": quietToMinute,
    if (timeZone != null) "timeZone": timeZone,
    if (lastSeenAt != null) "lastSeenAt": lastSeenAt!.toIso8601String(),
    if (deletionRequestedAt != null) "deletionRequestedAt": deletionRequestedAt!.toIso8601String(),
    if (referralRewardedAt != null) "referralRewardedAt": referralRewardedAt!.toIso8601String(),
    if (licence != null) "licence": licence!.toMap(),
    if (places.isNotEmpty) "places": <dynamic>[for (final UUserPlace x in places) x.toMap()],
    if (blockedUserIds.isNotEmpty) "blockedUserIds": blockedUserIds,
    if (pushDevices.isNotEmpty) "pushDevices": <dynamic>[for (final UPushDevice x in pushDevices) x.toMap()],
    if (distanceUnit != null) "distanceUnit": distanceUnit!.number,
  };
}

class UUserAppResponse {
  const UUserAppResponse({required this.app, required this.createdAt, required this.lastSeenAt});

  factory UUserAppResponse.fromMap(Map<String, dynamic> json) => UUserAppResponse(
    app: TagApp.values.fromNumericIdOrThrow(json["app"]),
    createdAt: DateTime.parse(json["createdAt"]),
    lastSeenAt: DateTime.parse(json["lastSeenAt"]),
  );

  final TagApp app;
  final DateTime createdAt;
  final DateTime lastSeenAt;

  Map<String, dynamic> toMap() => <String, dynamic>{"app": app.number, "createdAt": createdAt.toIso8601String(), "lastSeenAt": lastSeenAt.toIso8601String()};
}

class UUserSessionResponse {
  const UUserSessionResponse({
    required this.id,
    required this.createdAt,
    required this.lastUsedAt,
    required this.expiresAt,
    this.app,
    this.device,
    this.ip,
  });

  final String id;
  final DateTime createdAt;
  final DateTime lastUsedAt;
  final DateTime expiresAt;

  /// The app that is signed in; each app has its own limit of devices.
  final TagApp? app;
  final String? device;
  final String? ip;

  /// The browser and the system, or that it is the app on a phone.
  String get title => UFormat.device(device).nullIfEmpty() ?? ((device ?? "").startsWith("Dart") ? U.s.theAppOnAPhone : U.s.unknownDevice);

  factory UUserSessionResponse.fromMap(Map<String, dynamic> json) => UUserSessionResponse(
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    lastUsedAt: DateTime.parse(json["lastUsedAt"]),
    expiresAt: DateTime.parse(json["expiresAt"]),
    app: TagApp.values.where((TagApp x) => x.number == json["app"]).firstOrNull,
    device: json["device"],
    ip: json["ip"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "lastUsedAt": lastUsedAt.toIso8601String(),
    "expiresAt": expiresAt.toIso8601String(),
    if (app != null) "app": app!.number,
    if (device != null) "device": device,
    if (ip != null) "ip": ip,
  };
}

class UPushDevice {
  const UPushDevice({
    required this.at,
    this.app,
  });

  final DateTime at;
  final String? app;

  factory UPushDevice.fromMap(Map<String, dynamic> json) => UPushDevice(
    at: DateTime.parse(json["at"]),
    app: json["app"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "at": at.toIso8601String(),
    if (app != null) "app": app,
  };
}
