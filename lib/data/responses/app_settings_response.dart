part of "../data.dart";

class UAppSettingsResponse {
  final List<UChargeInternet> chargeInternet;
  final double chargeInternetTaxPercent;
  final List<UAppVersionResponse> appVersions;
  final UOrganizationSettings organization;
  final TagCurrency defaultCurrency;

  /// Whether money moves inside the app, and the fees and deadlines to show.
  final UDealSettings deal;
  final List<UCurrencySettings> currencies;

  UAppSettingsResponse({
    required this.apiCallCosts,
    required this.chargeInternet,
    required this.chargeInternetTaxPercent,
    required this.defaultCurrency,
    this.appVersions = const <UAppVersionResponse>[],
    this.organization = const UOrganizationSettings(),
    this.deal = const UDealSettings(),
    this.currencies = const <UCurrencySettings>[],
  });

  factory UAppSettingsResponse.fromMap(Map<String, dynamic> json) => UAppSettingsResponse(
    apiCallCosts: UApiCallCosts.fromMap(json["apiCallCosts"] ?? <String, dynamic>{}),
    chargeInternet: json["chargeInternet"] == null ? <UChargeInternet>[] : List<UChargeInternet>.from(json["chargeInternet"]!.map((dynamic x) => UChargeInternet.fromMap(x))),
    chargeInternetTaxPercent: (json["chargeInternetTaxPercent"] ?? 0).toString().toDouble(),
    appVersions: json["appVersions"] == null ? <UAppVersionResponse>[] : List<UAppVersionResponse>.from(json["appVersions"]!.map((dynamic x) => UAppVersionResponse.fromMap(x))),
    organization: json["organization"] == null ? const UOrganizationSettings() : UOrganizationSettings.fromMap(json["organization"]),
    deal: json["deal"] == null ? const UDealSettings() : UDealSettings.fromMap(json["deal"]),
    defaultCurrency: TagCurrency.fromNumber(json["defaultCurrency"]),
    currencies: json["currencies"] == null ? <UCurrencySettings>[] : List<UCurrencySettings>.from(json["currencies"]!.map((dynamic x) => UCurrencySettings.fromMap(x))),
  );

  final UApiCallCosts apiCallCosts;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "chargeInternet": List<dynamic>.from(chargeInternet.map((UChargeInternet x) => x.toMap())),
    "apiCallCosts": apiCallCosts.toMap(),
    "chargeInternetTaxPercent": chargeInternetTaxPercent,
    "appVersions": List<dynamic>.from(appVersions.map((UAppVersionResponse x) => x.toMap())),
    "organization": organization.toMap(),
    "deal": deal.toMap(),
    "defaultCurrency": defaultCurrency.number,
    "currencies": List<dynamic>.from(currencies.map((UCurrencySettings x) => x.toMap())),
  };

  String toJson() => json.encode(toMap());

  factory UAppSettingsResponse.fromJson(String str) => UAppSettingsResponse.fromMap(json.decode(str));
}

class UDealSettings {
  const UDealSettings({
    this.payments = false,
    this.automotivePayments,
    this.serviceFeePercent = 0,
    this.automotiveFeePercent,
    this.auctionFeePercent = 0,
    this.requestHours = 24,
    this.applicationDays = 7,
    this.holdDays = 30,
    this.reviewDays = 14,
    this.urgentMinutes = 10,
    this.urgentFreeCancelMinutes = 5,
    this.urgentCancelRefundPercent = 80,
    this.chargeAnswerDays = 3,
    this.referralRewardMinor = 0,
    this.referralCurrency,
    this.noShowHours,
  });

  factory UDealSettings.fromMap(Map<String, dynamic> json) => UDealSettings(
    payments: json["payments"] ?? false,
    automotivePayments: json["automotivePayments"],
    serviceFeePercent: (json["serviceFeePercent"] as num?)?.toDouble() ?? 0,
    automotiveFeePercent: (json["automotiveFeePercent"] as num?)?.toDouble(),
    auctionFeePercent: (json["auctionFeePercent"] as num?)?.toDouble() ?? 0,
    requestHours: json["requestHours"] ?? 24,
    applicationDays: json["applicationDays"] ?? 7,
    holdDays: json["holdDays"] ?? 30,
    reviewDays: json["reviewDays"] ?? 14,
    urgentMinutes: json["urgentMinutes"] ?? 10,
    urgentFreeCancelMinutes: json["urgentFreeCancelMinutes"] ?? 5,
    urgentCancelRefundPercent: json["urgentCancelRefundPercent"] ?? 80,
    chargeAnswerDays: json["chargeAnswerDays"] ?? 3,
    referralRewardMinor: json["referralRewardMinor"] ?? 0,
    referralCurrency: json["referralCurrency"] == null ? null : TagCurrency.fromNumber(json["referralCurrency"]),
    noShowHours: json["noShowHours"],
  );

  /// Whether money moves inside the app, and the same for the vehicle market; read them with [paymentsIn].
  final bool payments;
  final bool? automotivePayments;
  final double serviceFeePercent;
  final double? automotiveFeePercent;
  final double auctionFeePercent;
  final int requestHours;
  final int applicationDays;
  final int holdDays;
  final int reviewDays;
  final int urgentMinutes;
  final int urgentFreeCancelMinutes;
  final int urgentCancelRefundPercent;
  final int chargeAnswerDays;
  final int referralRewardMinor;
  final TagCurrency? referralCurrency;
  final int? noShowHours;

  bool paymentsIn({required bool automotive}) => automotive ? automotivePayments ?? payments : payments;

  double feePercentIn({required bool automotive}) => automotive ? automotiveFeePercent ?? serviceFeePercent : serviceFeePercent;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "payments": payments,
    if (automotivePayments != null) "automotivePayments": automotivePayments,
    "serviceFeePercent": serviceFeePercent,
    if (automotiveFeePercent != null) "automotiveFeePercent": automotiveFeePercent,
    "auctionFeePercent": auctionFeePercent,
    "requestHours": requestHours,
    "applicationDays": applicationDays,
    "holdDays": holdDays,
    "reviewDays": reviewDays,
    "urgentMinutes": urgentMinutes,
    "urgentFreeCancelMinutes": urgentFreeCancelMinutes,
    "urgentCancelRefundPercent": urgentCancelRefundPercent,
    "chargeAnswerDays": chargeAnswerDays,
    "referralRewardMinor": referralRewardMinor,
    if (referralCurrency != null) "referralCurrency": referralCurrency!.number,
    if (noShowHours != null) "noShowHours": noShowHours,
  };
}

class UOrganizationSettings {
  const UOrganizationSettings({this.maxPerOwner, this.subscriptionReminderDays = 3});

  factory UOrganizationSettings.fromMap(Map<String, dynamic> json) => UOrganizationSettings(
    maxPerOwner: json["maxPerOwner"] == null ? null : (json["maxPerOwner"] as num).toInt(),
    subscriptionReminderDays: json["subscriptionReminderDays"] == null ? 3 : (json["subscriptionReminderDays"] as num).toInt(),
  );

  final int? maxPerOwner;
  final int subscriptionReminderDays;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "maxPerOwner": maxPerOwner,
    "subscriptionReminderDays": subscriptionReminderDays,
  };
}

class UApiCallCosts {
  UApiCallCosts({
    required this.mobileAndNationalCodeVerification,
    required this.zipCodeToAddressDetail,
    required this.vehicleViolationsDetail,
    required this.drivingLicenceStatus,
    required this.freewayToll,
    required this.licencePlateDetail,
    required this.drivingLicenceNegativePoint,
    required this.iBanToBankAccountDetail,
  });

  factory UApiCallCosts.fromMap(Map<String, dynamic> json) => UApiCallCosts(
    mobileAndNationalCodeVerification: (json["mobileAndNationalCodeVerification"] ?? 0).toString().toDouble(),
    zipCodeToAddressDetail: (json["zipCodeToAddressDetail"] ?? 0).toString().toDouble(),
    vehicleViolationsDetail: (json["vehicleViolationsDetail"] ?? 0).toString().toDouble(),
    drivingLicenceStatus: (json["drivingLicenceStatus"] ?? 0).toString().toDouble(),
    freewayToll: (json["freewayToll"] ?? 0).toString().toDouble(),
    licencePlateDetail: (json["licencePlateDetail"] ?? 0).toString().toDouble(),
    drivingLicenceNegativePoint: (json["drivingLicenceNegativePoint"] ?? 0).toString().toDouble(),
    iBanToBankAccountDetail: (json["iBanToBankAccountDetail"] ?? 0).toString().toDouble(),
  );

  final double mobileAndNationalCodeVerification;
  final double zipCodeToAddressDetail;
  final double vehicleViolationsDetail;
  final double drivingLicenceStatus;
  final double freewayToll;
  final double licencePlateDetail;
  final double drivingLicenceNegativePoint;
  final double iBanToBankAccountDetail;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "mobileAndNationalCodeVerification": mobileAndNationalCodeVerification,
    "zipCodeToAddressDetail": zipCodeToAddressDetail,
    "vehicleViolationsDetail": vehicleViolationsDetail,
    "drivingLicenceStatus": drivingLicenceStatus,
    "freewayToll": freewayToll,
    "licencePlateDetail": licencePlateDetail,
    "drivingLicenceNegativePoint": drivingLicenceNegativePoint,
    "iBanToBankAccountDetail": iBanToBankAccountDetail,
  };

  String toJson() => json.encode(toMap());

  factory UApiCallCosts.fromJson(String str) => UApiCallCosts.fromMap(json.decode(str));
}

class UChargeInternet {
  final int operator;
  final String title;
  final String logo;
  final List<UChargeInternetPreDefinedAmounts> pinAmountsList;
  final List<UChargeInternetPreDefinedAmounts> topupAmountsList;
  final double topupTaxPercent;

  UChargeInternet({
    required this.operator,
    required this.title,
    required this.logo,
    required this.pinAmountsList,
    required this.topupAmountsList,
    this.topupTaxPercent = 0,
  });

  factory UChargeInternet.fromJson(String str) => UChargeInternet.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UChargeInternet.fromMap(Map<String, dynamic> json) => UChargeInternet(
    operator: json["operator"],
    title: json["title"],
    logo: json["logo"],
    pinAmountsList: _amounts(json["pinAmountsList"]),
    topupAmountsList: _amounts(json["topupAmountsList"]),
    topupTaxPercent: (json["topupTaxPercent"] ?? 0).toString().toDouble(),
  );

  static List<UChargeInternetPreDefinedAmounts> _amounts(dynamic list) =>
      list == null ? <UChargeInternetPreDefinedAmounts>[] : List<UChargeInternetPreDefinedAmounts>.from(list.map((dynamic x) => UChargeInternetPreDefinedAmounts.fromMap(x)));

  Map<String, dynamic> toMap() => <String, dynamic>{
    "operator": operator,
    "title": title,
    "logo": logo,
    "pinAmountsList": List<dynamic>.from(pinAmountsList.map((UChargeInternetPreDefinedAmounts x) => x.toMap())),
    "topupAmountsList": List<dynamic>.from(topupAmountsList.map((UChargeInternetPreDefinedAmounts x) => x.toMap())),
    "topupTaxPercent": topupTaxPercent,
  };
}

class UChargeInternetPreDefinedAmounts {
  final String title;
  final double amount;
  final int type;

  UChargeInternetPreDefinedAmounts({
    required this.title,
    required this.amount,
    this.type = 0,
  });

  factory UChargeInternetPreDefinedAmounts.fromJson(String str) => UChargeInternetPreDefinedAmounts.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UChargeInternetPreDefinedAmounts.fromMap(Map<String, dynamic> json) => UChargeInternetPreDefinedAmounts(
    title: json["title"],
    amount: (json["amount"] as num).toDouble(),
    type: json["type"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "amount": amount,
    "type": type,
  };
}

class UAppVersionResponse {
  UAppVersionResponse({
    required this.createdAt,
    required this.id,
    required this.tags,
    required this.latestBuildNumber,
    required this.minBuildNumber,
    required this.jsonData,
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
    this.app,
  });

  factory UAppVersionResponse.fromMap(Map<String, dynamic> json) => UAppVersionResponse(
    id: json["id"],
    tags: List<int>.from(json["tags"].map((dynamic x) => x)),
    latestBuildNumber: json["latestBuildNumber"] ?? 0,
    minBuildNumber: json["minBuildNumber"] ?? 0,
    jsonData: UAppVersionJson.fromMap(json["jsonData"] ?? <String, dynamic>{}),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    createdAt: DateTime.parse(json["createdAt"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
  );

  final String id;
  final List<int> tags;
  final int latestBuildNumber;
  final int minBuildNumber;
  final UAppVersionJson jsonData;
  final List<String> adminUserIds;
  final DateTime createdAt;
  final UUserResponse? creator;
  final String? creatorId;

  /// The app this version is of; every app without its own when null.
  final TagApp? app;

  TagAppVersion? get platform => TagAppVersion.values.firstWhereOrNull((TagAppVersion t) => tags.contains(t.number));

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "latestBuildNumber": latestBuildNumber,
    "minBuildNumber": minBuildNumber,
    "jsonData": jsonData.toMap(),
    "adminUserIds": adminUserIds,
    "createdAt": createdAt.toIso8601String(),
    if (creator != null) "creator": creator?.toMap(),
    if (creatorId != null) "creatorId": creatorId,
    if (app != null) "app": app!.number,
  };
}

class UAppVersionJson {
  UAppVersionJson({this.latestVersionName, this.description, this.links = const <UAppVersionLink>[], this.detail1 = "", this.detail2 = ""});

  factory UAppVersionJson.fromMap(Map<String, dynamic> json) => UAppVersionJson(
    latestVersionName: json["latestVersionName"],
    description: json["description"],
    links: json["links"] == null ? <UAppVersionLink>[] : List<UAppVersionLink>.from(json["links"]!.map((dynamic x) => UAppVersionLink.fromMap(x))),
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
  );

  final String? latestVersionName;
  final String? description;
  final List<UAppVersionLink> links;
  final String detail1;
  final String detail2;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "latestVersionName": latestVersionName,
    "description": description,
    "links": List<dynamic>.from(links.map((UAppVersionLink x) => x.toMap())),
    "detail1": detail1,
    "detail2": detail2,
  };
}

class UAppVersionLink {
  UAppVersionLink({this.title, this.url, this.iconBase64});

  factory UAppVersionLink.fromMap(Map<String, dynamic> json) => UAppVersionLink(
    title: json["title"],
    url: json["url"],
    iconBase64: json["iconBase64"],
  );

  final String? title;
  final String? url;
  final String? iconBase64;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "title": title,
    "url": url,
    "iconBase64": iconBase64,
  };
}

class UCurrencySettings {
  final TagCurrency code;
  final int decimals;
  final double? minTopUp;
  final double? topUpStep;
  final double? maxBalance;
  final bool closed;

  const UCurrencySettings({required this.code, this.decimals = 0, this.minTopUp, this.topUpStep, this.maxBalance, this.closed = false});

  factory UCurrencySettings.fromMap(Map<String, dynamic> json) => UCurrencySettings(
    code: TagCurrency.fromNumber(json["code"]),
    decimals: json["decimals"] ?? 0,
    minTopUp: json["minTopUp"] == null ? null : (json["minTopUp"] as num).toDouble(),
    topUpStep: json["topUpStep"] == null ? null : (json["topUpStep"] as num).toDouble(),
    maxBalance: json["maxBalance"] == null ? null : (json["maxBalance"] as num).toDouble(),
    closed: json["closed"] ?? false,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "code": code.number,
    "decimals": decimals,
    if (minTopUp != null) "minTopUp": minTopUp,
    if (topUpStep != null) "topUpStep": topUpStep,
    if (maxBalance != null) "maxBalance": maxBalance,
    "closed": closed,
  };
}
