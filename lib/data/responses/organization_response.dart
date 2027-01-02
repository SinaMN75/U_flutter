part of "../data.dart";

class UOrganizationMember {
  UOrganizationMember({required this.userId, this.permissions = const <int>[], this.places = const <UOrganizationMemberPlace>[]});

  factory UOrganizationMember.fromMap(Map<String, dynamic> json) => UOrganizationMember(
    userId: json["userId"] as String,
    permissions: json["permissions"] == null ? <int>[] : List<int>.from(json["permissions"]!.map((dynamic x) => x)),
    places: json["places"] == null ? <UOrganizationMemberPlace>[] : List<UOrganizationMemberPlace>.from(json["places"]!.map((dynamic x) => UOrganizationMemberPlace.fromMap(x))),
  );

  final String userId;
  final List<int> permissions;
  final List<UOrganizationMemberPlace> places;

  bool can(TagUser permission, {String? placeId}) =>
      permissions.contains(permission.number) || places.any((UOrganizationMemberPlace x) => (placeId == null || x.placeId == placeId) && x.permissions.contains(permission.number));

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "permissions": permissions,
    "places": places.map((UOrganizationMemberPlace x) => x.toMap()).toList(),
  };
}

class UOrganizationMemberPlace {
  UOrganizationMemberPlace({required this.placeId, this.permissions = const <int>[]});

  factory UOrganizationMemberPlace.fromMap(Map<String, dynamic> json) => UOrganizationMemberPlace(
    placeId: json["placeId"] as String,
    permissions: json["permissions"] == null ? <int>[] : List<int>.from(json["permissions"]!.map((dynamic x) => x)),
  );

  final String placeId;
  final List<int> permissions;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "placeId": placeId,
    "permissions": permissions,
  };
}

class UOrganizationJson {
  UOrganizationJson({
    this.detail1,
    this.detail2,
    this.commissionPercent = 0,
    this.members = const <UOrganizationMember>[],
    this.settlements = const <UOrganizationSettlement>[],
    this.address,
    this.phoneNumber,
    this.nationalId,
    this.economicCode,
    this.cityCode,
    this.subscriptions = const <UOrganizationSubscription>[],
    this.licenceNumber,
    this.about,
    this.reviewNote,
    this.approvedAt,
    this.foundedYear,
  });

  factory UOrganizationJson.fromMap(Map<String, dynamic> json) => UOrganizationJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
    commissionPercent: json["commissionPercent"] == null ? 0 : (json["commissionPercent"] as num).toDouble(),
    members: json["members"] == null ? <UOrganizationMember>[] : List<UOrganizationMember>.from(json["members"]!.map((dynamic x) => UOrganizationMember.fromMap(x))),
    settlements: json["settlements"] == null ? <UOrganizationSettlement>[] : List<UOrganizationSettlement>.from(json["settlements"]!.map((dynamic x) => UOrganizationSettlement.fromMap(x))),
    address: json["address"],
    phoneNumber: json["phoneNumber"],
    nationalId: json["nationalId"],
    economicCode: json["economicCode"],
    cityCode: json["cityCode"],
    subscriptions: json["subscriptions"] == null
        ? <UOrganizationSubscription>[]
        : List<UOrganizationSubscription>.from(json["subscriptions"]!.map((dynamic x) => UOrganizationSubscription.fromMap(x))),
    licenceNumber: json["licenceNumber"],
    about: json["about"],
    reviewNote: json["reviewNote"],
    approvedAt: json["approvedAt"] == null ? null : DateTime.parse(json["approvedAt"]),
    foundedYear: json["foundedYear"],
  );

  final String? detail1;
  final String? detail2;
  final double commissionPercent;
  final List<UOrganizationMember> members;
  final List<UOrganizationSettlement> settlements;
  final String? address;
  final String? phoneNumber;
  final String? nationalId;
  final String? economicCode;
  final String? cityCode;
  final List<UOrganizationSubscription> subscriptions;
  final String? licenceNumber;
  final String? about;
  final String? reviewNote;
  final DateTime? approvedAt;
  final int? foundedYear;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    "commissionPercent": commissionPercent,
    "members": members.map((UOrganizationMember x) => x.toMap()).toList(),
    "settlements": settlements.map((UOrganizationSettlement x) => x.toMap()).toList(),
    "address": address,
    "phoneNumber": phoneNumber,
    "nationalId": nationalId,
    "economicCode": economicCode,
    "cityCode": cityCode,
    "subscriptions": subscriptions.map((UOrganizationSubscription x) => x.toMap()).toList(),
    "licenceNumber": licenceNumber,
    "about": about,
    "reviewNote": reviewNote,
    "approvedAt": approvedAt?.toIso8601String(),
    "foundedYear": foundedYear,
  };
}

class UOrganizationResponse {
  UOrganizationResponse({
    required this.id,
    required this.createdAt,
    required this.jsonData,
    required this.tags,
    required this.title,
    required this.ownerId,
    this.creatorId,
    this.adminUserIds = const <String>[],
    this.balance = 0,
    this.modules,
    this.limits,
    this.usage,
    this.subscriptionEndsAt,
    this.bankAccount,
    this.payments,
    this.media,
    this.creator,
    this.regionIds = const <String>[],
    this.languages = const <String>[],
    this.branches,
    this.activeListings,
    this.agents,
    this.rating,
    this.reviews,
    this.specialties = const <TagServiceCategory>[],
    this.insuranceExpiresAt,
    this.completedDeals,
    this.onTimePercent,
    this.responseMinutes,
    this.projects,
    this.activity,
  });

  factory UOrganizationResponse.fromMap(Map<String, dynamic> json) => UOrganizationResponse(
    id: json["id"] as String,
    createdAt: DateTime.parse(json["createdAt"]),
    jsonData: UOrganizationJson.fromMap(json["jsonData"]),
    tags: List<int>.from(json["tags"]!.map((dynamic x) => x)),
    title: json["title"] as String,
    ownerId: json["ownerId"] as String,
    creatorId: json["creatorId"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
    balance: json["balance"] == null ? 0 : (json["balance"] as num).toDouble(),
    modules: json["modules"] == null ? null : List<int>.from(json["modules"]!.map((dynamic x) => x)),
    limits: json["limits"] == null ? null : List<UPlanLimit>.from(json["limits"]!.map((dynamic x) => UPlanLimit.fromMap(x))),
    usage: json["usage"] == null ? null : List<UPlanLimit>.from(json["usage"]!.map((dynamic x) => UPlanLimit.fromMap(x))),
    subscriptionEndsAt: json["subscriptionEndsAt"] == null ? null : DateTime.parse(json["subscriptionEndsAt"]),
    bankAccount: json["bankAccount"] == null ? null : UBankAccountResponse.fromMap(json["bankAccount"]),
    payments: json["payments"] == null ? null : UOrganizationPayments.fromMap(json["payments"]),
    media: json["media"] == null ? null : List<UMediaResponse>.from((json["media"] as List<dynamic>).map((dynamic x) => UMediaResponse.fromMap(x))),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    regionIds: json["regionIds"] == null ? const <String>[] : List<String>.from(json["regionIds"]),
    languages: json["languages"] == null ? const <String>[] : List<String>.from(json["languages"]),
    branches: json["branches"] == null ? null : <UOrganizationBranchResponse>[for (final dynamic x in json["branches"]) UOrganizationBranchResponse.fromMap(x)],
    activeListings: json["activeListings"],
    agents: json["agents"],
    rating: json["rating"] == null ? null : (json["rating"] as num).toDouble(),
    reviews: json["reviews"],
    specialties: json["specialties"] == null ? const <TagServiceCategory>[] : TagServiceCategory.values.fromNumbers(List<int>.from(json["specialties"])),
    insuranceExpiresAt: json["insuranceExpiresAt"] == null ? null : DateTime.parse(json["insuranceExpiresAt"]),
    completedDeals: json["completedDeals"],
    onTimePercent: json["onTimePercent"],
    responseMinutes: json["responseMinutes"],
    projects: json["projects"] == null ? null : <UOrganizationProject>[for (final dynamic x in json["projects"]) UOrganizationProject.fromMap(x)],
    activity: json["activity"] == null ? null : UOrganizationActivityResponse.fromMap(json["activity"]),
  );

  final String id;
  final DateTime createdAt;
  final UOrganizationJson jsonData;
  final List<int> tags;
  final String title;
  final String ownerId;
  final String? creatorId;
  final List<String> adminUserIds;
  final double balance;
  final List<int>? modules;
  final List<UPlanLimit>? limits;
  final List<UPlanLimit>? usage;
  final DateTime? subscriptionEndsAt;
  final UBankAccountResponse? bankAccount;
  final UOrganizationPayments? payments;
  final List<UMediaResponse>? media;
  final UUserResponse? creator;
  final List<String> regionIds;
  final List<String> languages;
  final List<UOrganizationBranchResponse>? branches;
  final int? activeListings;
  final int? agents;
  final double? rating;
  final int? reviews;
  final List<TagServiceCategory> specialties;
  final DateTime? insuranceExpiresAt;
  final int? completedDeals;
  final int? onTimePercent;
  final int? responseMinutes;
  final List<UOrganizationProject>? projects;
  final UOrganizationActivityResponse? activity;

  UMediaResponse? get logo => media?.firstByTag(TagMedia.logo);

  double get pendingSettlements => jsonData.settlements.where((UOrganizationSettlement s) => s.approved == null).fold(0, (double a, UOrganizationSettlement s) => a + s.amount);

  bool hasModule(TagModule m) => modules == null || modules!.contains(m.number);

  int? limitOf(TagPlanLimit kind) => limits?.where((UPlanLimit x) => x.kind == kind.number).firstOrNull?.value;

  int? usageOf(TagPlanLimit kind) => usage?.where((UPlanLimit x) => x.kind == kind.number).firstOrNull?.value;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "jsonData": jsonData.toMap(),
    "tags": tags,
    "title": title,
    "ownerId": ownerId,
    "creatorId": creatorId,
    "adminUserIds": adminUserIds,
    "balance": balance,
    if (creator != null) "creator": creator?.toMap(),
    if (modules != null) "modules": modules,
    if (limits != null) "limits": limits?.map((UPlanLimit x) => x.toMap()).toList(),
    if (usage != null) "usage": usage?.map((UPlanLimit x) => x.toMap()).toList(),
    if (subscriptionEndsAt != null) "subscriptionEndsAt": subscriptionEndsAt?.toIso8601String(),
    if (bankAccount != null) "bankAccount": bankAccount?.toMap(),
    if (payments != null) "payments": payments?.toMap(),
    if (media != null) "media": media?.map((UMediaResponse x) => x.toMap()).toList(),
    "regionIds": regionIds,
    "languages": languages,
    if (branches != null) "branches": <dynamic>[for (final UOrganizationBranchResponse x in branches!) x.toMap()],
    if (activeListings != null) "activeListings": activeListings,
    if (agents != null) "agents": agents,
    if (rating != null) "rating": rating,
    if (reviews != null) "reviews": reviews,
    "specialties": specialties.numbers,
    if (insuranceExpiresAt != null) "insuranceExpiresAt": insuranceExpiresAt!.toIso8601String(),
    if (completedDeals != null) "completedDeals": completedDeals,
    if (onTimePercent != null) "onTimePercent": onTimePercent,
    if (responseMinutes != null) "responseMinutes": responseMinutes,
    if (projects != null) "projects": <dynamic>[for (final UOrganizationProject x in projects!) x.toMap()],
    if (activity != null) "activity": activity!.toMap(),
  };
}

class UOrganizationPayments {
  UOrganizationPayments({this.received = 0, this.receivedCount = 0, this.commission = 0, this.refunded = 0, this.settled = 0});

  factory UOrganizationPayments.fromMap(Map<String, dynamic> json) => UOrganizationPayments(
    received: _num(json["received"]),
    receivedCount: (json["receivedCount"] as num?)?.toInt() ?? 0,
    commission: _num(json["commission"]),
    refunded: _num(json["refunded"]),
    settled: _num(json["settled"]),
  );

  final double received;
  final int receivedCount;
  final double commission;
  final double refunded;
  final double settled;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "received": received,
    "receivedCount": receivedCount,
    "commission": commission,
    "refunded": refunded,
    "settled": settled,
  };
}

class UOrganizationSettlement {
  UOrganizationSettlement({required this.id, required this.amount, required this.iban, required this.createdAt, this.processedAt, this.approved, this.note, this.trackingCode});

  factory UOrganizationSettlement.fromMap(Map<String, dynamic> json) => UOrganizationSettlement(
    id: json["id"] as String,
    amount: json["amount"] == null ? 0 : (json["amount"] as num).toDouble(),
    iban: json["iban"] ?? "",
    createdAt: DateTime.parse(json["createdAt"]),
    processedAt: json["processedAt"] == null ? null : DateTime.parse(json["processedAt"]),
    approved: json["approved"],
    note: json["note"],
    trackingCode: json["trackingCode"],
  );

  final String id;
  final double amount;
  final String iban;
  final DateTime createdAt;
  final DateTime? processedAt;
  final bool? approved;
  final String? note;
  final String? trackingCode;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "amount": amount,
    "iban": iban,
    "createdAt": createdAt.toIso8601String(),
    "processedAt": processedAt?.toIso8601String(),
    "approved": approved,
    "note": note,
    "trackingCode": trackingCode,
  };
}

class UPlanPrice {
  UPlanPrice({required this.months, required this.price, this.currency, this.productId, this.hidden = false, this.featured = false});

  factory UPlanPrice.fromMap(Map<String, dynamic> json) => UPlanPrice(
    months: (json["months"] as num).toInt(),
    price: _num(json["price"]),
    currency: json["currency"] == null ? null : TagCurrency.fromNumber(json["currency"]),
    productId: json["productId"],
    hidden: json["hidden"] ?? false,
    featured: json["featured"] ?? false,
  );

  final int months;
  final double price;

  /// Empty means the default currency.
  final TagCurrency? currency;

  /// The product that sells this period in the app stores; the server names it.
  final String? productId;

  /// Not sold any more; who has it still renews it.
  final bool hidden;

  /// The one an app suggests.
  final bool featured;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "months": months,
    "price": price,
    if (currency != null) "currency": currency!.number,
    if (productId != null) "productId": productId,
    if (hidden) "hidden": true,
    if (featured) "featured": true,
  };
}

class UPlanLimit {
  UPlanLimit({required this.kind, required this.value});

  factory UPlanLimit.fromMap(Map<String, dynamic> json) => UPlanLimit(kind: (json["kind"] as num).toInt(), value: (json["value"] as num).toInt());

  final int kind;
  final int value;

  Map<String, dynamic> toMap() => <String, dynamic>{"kind": kind, "value": value};
}

/// The texts of a plan in one language.
class UPlanText {
  UPlanText({required this.language, required this.title, this.description, this.features = const <String>[]});

  factory UPlanText.fromMap(Map<String, dynamic> json) => UPlanText(
    language: TagLanguage.values.fromNumericIdOrThrow(json["language"]),
    title: json["title"] ?? "",
    description: json["description"],
    features: List<String>.from(json["features"] ?? <String>[]),
  );

  final TagLanguage language;
  final String title;
  final String? description;
  final List<String> features;

  Map<String, dynamic> toMap() => <String, dynamic>{"language": language.number, "title": title, "description": description, "features": features};
}

/// A price of a plan that a promotion makes cheaper now.
class UPlanOffer {
  UPlanOffer({required this.months, required this.listPrice, required this.price, required this.percent, this.currency, this.endsAt, this.title, this.discountId});

  factory UPlanOffer.fromMap(Map<String, dynamic> json) => UPlanOffer(
    months: json["months"],
    currency: json["currency"] == null ? null : TagCurrency.fromNumber(json["currency"]),
    listPrice: _num(json["listPrice"]),
    price: _num(json["price"]),
    percent: _num(json["percent"]),
    endsAt: json["endsAt"] == null ? null : DateTime.parse(json["endsAt"]),
    title: json["title"],
    discountId: json["discountId"],
  );

  final int months;
  final TagCurrency? currency;
  final double listPrice;
  final double price;
  final double percent;
  final DateTime? endsAt;

  /// What the sale is called, in the language of the reader.
  final String? title;
  final String? discountId;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "months": months,
    "currency": currency?.number,
    "listPrice": listPrice,
    "price": price,
    "percent": percent,
    "endsAt": endsAt?.toIso8601String(),
    "title": title,
    "discountId": discountId,
  };
}

/// What a promotion or a code does, for whom, and until when. Exactly one of [percent], [amount], and [price] is set.
class UDiscountRules {
  UDiscountRules({
    this.apps = const <TagApp>[],
    this.planIds = const <String>[],
    this.months = const <int>[],
    this.percent,
    this.amount,
    this.price,
    this.currency,
    this.startsAt,
    this.endsAt,
    this.maxUses,
    this.maxUsesPerUser,
    this.firstPurchaseOnly = false,
    this.userIds = const <String>[],
    this.texts = const <UPlanText>[],
  });

  factory UDiscountRules.fromMap(Map<String, dynamic> json) => UDiscountRules(
    apps: <TagApp>[for (final dynamic x in json["apps"] ?? <dynamic>[]) TagApp.values.fromNumericIdOrThrow(x)],
    planIds: List<String>.from(json["planIds"] ?? <String>[]),
    months: List<int>.from(json["months"] ?? <int>[]),
    percent: json["percent"] == null ? null : _num(json["percent"]),
    amount: json["amount"] == null ? null : _num(json["amount"]),
    price: json["price"] == null ? null : _num(json["price"]),
    currency: json["currency"] == null ? null : TagCurrency.fromNumber(json["currency"]),
    startsAt: json["startsAt"] == null ? null : DateTime.parse(json["startsAt"]),
    endsAt: json["endsAt"] == null ? null : DateTime.parse(json["endsAt"]),
    maxUses: json["maxUses"],
    maxUsesPerUser: json["maxUsesPerUser"],
    firstPurchaseOnly: json["firstPurchaseOnly"] ?? false,
    userIds: List<String>.from(json["userIds"] ?? <String>[]),
    texts: <UPlanText>[for (final dynamic x in json["texts"] ?? <dynamic>[]) UPlanText.fromMap(x)],
  );

  /// Every app when empty; the same for [planIds] and [months].
  final List<TagApp> apps;
  final List<String> planIds;
  final List<int> months;
  final double? percent;

  /// Taken off the price.
  final double? amount;

  /// The price becomes this.
  final double? price;
  final TagCurrency? currency;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final int? maxUses;
  final int? maxUsesPerUser;
  final bool firstPurchaseOnly;

  /// Of a private code: the only people who may use it.
  final List<String> userIds;

  /// What the buyer reads beside the price.
  final List<UPlanText> texts;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "apps": apps.map((TagApp x) => x.number).toList(),
    "planIds": planIds,
    "months": months,
    "percent": percent,
    "amount": amount,
    "price": price,
    "currency": currency?.number,
    "startsAt": startsAt?.toUtc().toIso8601String(),
    "endsAt": endsAt?.toUtc().toIso8601String(),
    "maxUses": maxUses,
    "maxUsesPerUser": maxUsesPerUser,
    "firstPurchaseOnly": firstPurchaseOnly,
    "userIds": userIds,
    "texts": texts.map((UPlanText x) => x.toMap()).toList(),
  };
}

/// A promotion, or a code, with how much it was used. Only a manager reads it.
class USubscriptionDiscountResponse {
  USubscriptionDiscountResponse({
    required this.id,
    required this.title,
    required this.tags,
    required this.createdAt,
    required this.rules,
    this.code,
    this.used = 0,
    this.income = const <USubscriptionMoney>[],
    this.given = const <USubscriptionMoney>[],
  });

  factory USubscriptionDiscountResponse.fromMap(Map<String, dynamic> json) => USubscriptionDiscountResponse(
    id: json["id"],
    title: json["title"],
    code: json["code"],
    tags: List<int>.from(json["tags"]),
    createdAt: DateTime.parse(json["createdAt"]),
    rules: UDiscountRules.fromMap(json["jsonData"]["rules"]),
    used: json["used"] ?? 0,
    income: <USubscriptionMoney>[for (final dynamic x in json["income"] ?? <dynamic>[]) USubscriptionMoney.fromMap(x)],
    given: <USubscriptionMoney>[for (final dynamic x in json["given"] ?? <dynamic>[]) USubscriptionMoney.fromMap(x)],
  );

  final String id;
  final String title;

  /// Empty for a promotion.
  final String? code;
  final List<int> tags;
  final DateTime createdAt;
  final UDiscountRules rules;
  final int used;

  /// What the purchases with it paid, and what it took off their prices.
  final List<USubscriptionMoney> income;
  final List<USubscriptionMoney> given;

  bool get isActive => tags.contains(TagSubscriptionDiscount.active.number);

  TagSubscriptionDiscount get kind => TagSubscriptionDiscount.kinds.firstWhere((TagSubscriptionDiscount x) => tags.contains(x.number), orElse: () => TagSubscriptionDiscount.promotion);

  bool get isScheduled => rules.startsAt != null && rules.startsAt!.isAfter(DateTime.now());

  bool get isOver => rules.endsAt != null && !rules.endsAt!.isAfter(DateTime.now());

  bool get isUsedUp => rules.maxUses != null && used >= rules.maxUses!;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "code": code,
    "tags": tags,
    "createdAt": createdAt.toIso8601String(),
    "jsonData": <String, dynamic>{"rules": rules.toMap()},
    "used": used,
    "income": income.map((USubscriptionMoney x) => x.toMap()).toList(),
    "given": given.map((USubscriptionMoney x) => x.toMap()).toList(),
  };
}

/// How much of one limit is used; no end when [max] is null.
class UPlanUsage {
  UPlanUsage({required this.kind, required this.used, this.max, this.monthly = false});

  factory UPlanUsage.fromMap(Map<String, dynamic> json) => UPlanUsage(kind: json["kind"], used: json["used"], max: json["max"], monthly: json["monthly"] ?? false);

  final int kind;
  final int used;
  final int? max;
  final bool monthly;

  bool get isFull => max != null && used >= max!;

  Map<String, dynamic> toMap() => <String, dynamic>{"kind": kind, "used": used, "max": max, "monthly": monthly};
}

/// What a business or a user may do now, and how much of it is used.
class USubscriptionUsageResponse {
  USubscriptionUsageResponse({required this.limits, required this.freePlans, required this.live, this.modules});

  factory USubscriptionUsageResponse.fromMap(Map<String, dynamic> json) => USubscriptionUsageResponse(
    modules: json["modules"] == null ? null : List<int>.from(json["modules"]),
    limits: <UPlanUsage>[for (final dynamic x in json["limits"]) UPlanUsage.fromMap(x)],
    freePlans: List<String>.from(json["freePlans"]),
    live: <UOrganizationSubscription>[for (final dynamic x in json["live"]) UOrganizationSubscription.fromMap(x)],
  );

  /// Every system when null.
  final List<int>? modules;
  final List<UPlanUsage> limits;

  /// The free levels everyone has.
  final List<String> freePlans;
  final List<UOrganizationSubscription> live;

  UPlanUsage? of(TagPlanLimit kind) => limits.where((UPlanUsage x) => x.kind == kind.number).firstOrNull;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "modules": modules,
    "limits": limits.map((UPlanUsage x) => x.toMap()).toList(),
    "freePlans": freePlans,
    "live": live.map((UOrganizationSubscription x) => x.toMap()).toList(),
  };
}

class USubscriptionMoney {
  USubscriptionMoney({required this.currency, required this.amount, this.month, this.count = 0});

  factory USubscriptionMoney.fromMap(Map<String, dynamic> json) => USubscriptionMoney(
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    amount: _num(json["amount"]),
    month: json["month"] == null ? null : DateTime.parse(json["month"]),
    count: json["count"] ?? 0,
  );

  final TagCurrency currency;
  final double amount;

  /// Only in the list of months.
  final DateTime? month;
  final int count;

  Map<String, dynamic> toMap() => <String, dynamic>{"currency": currency.number, "amount": amount, if (month != null) "month": month!.toIso8601String(), "count": count};
}

class USubscriptionPlanCount {
  USubscriptionPlanCount({required this.title, this.planId, this.live = 0, this.sold = 0});

  factory USubscriptionPlanCount.fromMap(Map<String, dynamic> json) => USubscriptionPlanCount(title: json["title"], planId: json["planId"], live: json["live"], sold: json["sold"]);

  final String title;
  final String? planId;
  final int live;
  final int sold;

  Map<String, dynamic> toMap() => <String, dynamic>{"title": title, "planId": planId, "live": live, "sold": sold};
}

/// How one period of one plan sells.
class USubscriptionPeriodCount {
  USubscriptionPeriodCount({required this.months, required this.currency, this.planId, this.live = 0, this.sold = 0, this.amount = 0});

  factory USubscriptionPeriodCount.fromMap(Map<String, dynamic> json) => USubscriptionPeriodCount(
    planId: json["planId"],
    months: json["months"],
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    live: json["live"],
    sold: json["sold"],
    amount: _num(json["amount"]),
  );

  final String? planId;
  final int months;
  final TagCurrency currency;
  final int live;
  final int sold;
  final double amount;

  Map<String, dynamic> toMap() => <String, dynamic>{"planId": planId, "months": months, "currency": currency.number, "live": live, "sold": sold, "amount": amount};
}

class USubscriptionReportResponse {
  USubscriptionReportResponse({
    required this.live,
    required this.paid,
    required this.trials,
    required this.pastDue,
    required this.autoRenewing,
    required this.endingSoon,
    required this.started,
    required this.ended,
    required this.trialsStarted,
    required this.trialsConverted,
    required this.revenue,
    required this.monthlyRecurring,
    required this.plans,
    required this.months,
    this.periods = const <USubscriptionPeriodCount>[],
  });

  factory USubscriptionReportResponse.fromMap(Map<String, dynamic> json) => USubscriptionReportResponse(
    live: json["live"],
    paid: json["paid"],
    trials: json["trials"],
    pastDue: json["pastDue"],
    autoRenewing: json["autoRenewing"],
    endingSoon: json["endingSoon"],
    started: json["started"],
    ended: json["ended"],
    trialsStarted: json["trialsStarted"],
    trialsConverted: json["trialsConverted"],
    revenue: <USubscriptionMoney>[for (final dynamic x in json["revenue"]) USubscriptionMoney.fromMap(x)],
    monthlyRecurring: <USubscriptionMoney>[for (final dynamic x in json["monthlyRecurring"]) USubscriptionMoney.fromMap(x)],
    plans: <USubscriptionPlanCount>[for (final dynamic x in json["plans"]) USubscriptionPlanCount.fromMap(x)],
    months: <USubscriptionMoney>[for (final dynamic x in json["months"]) USubscriptionMoney.fromMap(x)],
    periods: <USubscriptionPeriodCount>[for (final dynamic x in json["periods"] ?? <dynamic>[]) USubscriptionPeriodCount.fromMap(x)],
  );

  final int live;
  final int paid;
  final int trials;
  final int pastDue;
  final int autoRenewing;
  final int endingSoon;
  final int started;
  final int ended;
  final int trialsStarted;
  final int trialsConverted;
  final List<USubscriptionMoney> revenue;
  final List<USubscriptionMoney> monthlyRecurring;
  final List<USubscriptionPlanCount> plans;
  final List<USubscriptionMoney> months;
  final List<USubscriptionPeriodCount> periods;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "live": live,
    "paid": paid,
    "trials": trials,
    "pastDue": pastDue,
    "autoRenewing": autoRenewing,
    "endingSoon": endingSoon,
    "started": started,
    "ended": ended,
    "trialsStarted": trialsStarted,
    "trialsConverted": trialsConverted,
    "revenue": revenue.map((USubscriptionMoney x) => x.toMap()).toList(),
    "monthlyRecurring": monthlyRecurring.map((USubscriptionMoney x) => x.toMap()).toList(),
    "plans": plans.map((USubscriptionPlanCount x) => x.toMap()).toList(),
    "months": months.map((USubscriptionMoney x) => x.toMap()).toList(),
    "periods": periods.map((USubscriptionPeriodCount x) => x.toMap()).toList(),
  };
}

/// What a term was bought with.
class USubscriptionJson {
  USubscriptionJson({
    this.apps = const <TagApp>[],
    this.discountCode,
    this.discountPercent,
    this.listPrice,
    this.afterCurrent = false,
    this.purchaseToken,
    this.storeRenews = false,
    this.storeCheckedAt,
  });

  factory USubscriptionJson.fromMap(Map<String, dynamic> json) => USubscriptionJson(
    apps: <TagApp>[for (final dynamic x in json["apps"] ?? <dynamic>[]) TagApp.values.fromNumericIdOrThrow(x)],
    discountCode: json["discountCode"],
    discountPercent: json["discountPercent"] == null ? null : _num(json["discountPercent"]),
    listPrice: json["listPrice"] == null ? null : _num(json["listPrice"]),
    afterCurrent: json["afterCurrent"] ?? false,
    purchaseToken: json["purchaseToken"],
    storeRenews: json["storeRenews"] ?? false,
    storeCheckedAt: json["storeCheckedAt"] == null ? null : DateTime.parse(json["storeCheckedAt"]),
  );

  final List<TagApp> apps;
  final String? discountCode;
  final double? discountPercent;

  /// Before the discount.
  final double? listPrice;
  final bool afterCurrent;

  /// Of a term that was paid in an app store.
  final String? purchaseToken;

  /// The app store takes the price of the next term by itself.
  final bool storeRenews;
  final DateTime? storeCheckedAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "apps": apps.map((TagApp x) => x.number).toList(),
    "discountCode": discountCode,
    "discountPercent": discountPercent,
    "listPrice": listPrice,
    "afterCurrent": afterCurrent,
    "purchaseToken": purchaseToken,
    "storeRenews": storeRenews,
    "storeCheckedAt": storeCheckedAt?.toIso8601String(),
  };
}

class UOrganizationSubscription {
  UOrganizationSubscription({
    required this.id,
    required this.title,
    required this.tags,
    required this.createdAt,
    required this.modules,
    required this.limits,
    required this.months,
    required this.days,
    required this.price,
    required this.credit,
    required this.paid,
    required this.replaces,
    this.planId,
    this.startsAt,
    this.expiresAt,
    this.remindedAt,
    this.registeredBy,
    this.organizationId,
    this.userId,
    this.currency,
    this.organizationTitle,
    this.userTitle,
    this.jsonData,
  });

  factory UOrganizationSubscription.fromMap(Map<String, dynamic> json) => UOrganizationSubscription(
    id: json["id"] as String,
    title: json["title"] as String,
    tags: TagSubscription.values.fromNumbers(List<int>.from(json["tags"])),
    createdAt: DateTime.parse(json["createdAt"] as String),
    modules: List<int>.from(json["modules"] as List<dynamic>),
    limits: <UPlanLimit>[for (final Map<String, dynamic> limit in (json["limits"] as List<dynamic>).cast<Map<String, dynamic>>()) UPlanLimit.fromMap(limit)],
    months: json["months"] as int,
    days: json["days"] as int,
    price: (json["price"] as num).toDouble(),
    credit: (json["credit"] as num).toDouble(),
    paid: (json["paid"] as num).toDouble(),
    replaces: List<String>.from(json["replaces"] as List<dynamic>),
    planId: json["planId"] as String?,
    startsAt: json["startsAt"] == null ? null : DateTime.parse(json["startsAt"]),
    expiresAt: json["expiresAt"] == null ? null : DateTime.parse(json["expiresAt"]),
    remindedAt: json["remindedAt"] == null ? null : DateTime.parse(json["remindedAt"]),
    registeredBy: json["registeredBy"] as String?,
    organizationId: json["organizationId"],
    userId: json["userId"],
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    organizationTitle: json["organizationTitle"],
    userTitle: json["userTitle"],
    jsonData: json["jsonData"] == null ? null : USubscriptionJson.fromMap(json["jsonData"]),
  );

  final String id;
  final String? planId;
  final String title;
  final List<TagSubscription> tags;
  final DateTime createdAt;
  final List<int> modules;
  final List<UPlanLimit> limits;
  final int months;
  final int days;
  final double price;
  final double credit;
  final double paid;
  final List<String> replaces;
  final DateTime? startsAt;
  final DateTime? expiresAt;
  final DateTime? remindedAt;
  final String? registeredBy;
  final String? organizationId;
  final String? userId;
  final TagCurrency? currency;
  final String? organizationTitle;
  final String? userTitle;
  final USubscriptionJson? jsonData;

  TagSubscription get status => tags.where(TagSubscription.statuses.contains).firstOrNull ?? TagSubscription.pending;

  /// How it was paid.
  TagSubscription? get paidVia => tags.where(TagSubscription.payments.contains).firstOrNull;

  bool get trial => tags.contains(TagSubscription.trial);

  bool get autoRenew => tags.contains(TagSubscription.autoRenew);

  /// Its limits come on top of the other plans.
  bool get addOn => tags.contains(TagSubscription.addOn);

  bool get isLive => status == TagSubscription.active && startsAt != null && expiresAt != null && !startsAt!.isAfter(DateTime.now()) && expiresAt!.isAfter(DateTime.now());

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "planId": planId,
    "title": title,
    "tags": tags.numbers,
    "createdAt": createdAt.toIso8601String(),
    "modules": modules,
    "limits": limits.map((UPlanLimit x) => x.toMap()).toList(),
    "months": months,
    "days": days,
    "price": price,
    "credit": credit,
    "paid": paid,
    "replaces": replaces,
    "startsAt": startsAt?.toIso8601String(),
    "expiresAt": expiresAt?.toIso8601String(),
    "remindedAt": remindedAt?.toIso8601String(),
    "registeredBy": registeredBy,
    if (organizationId != null) "organizationId": organizationId,
    if (userId != null) "userId": userId,
    if (currency != null) "currency": currency!.number,
    "organizationTitle": organizationTitle,
    "userTitle": userTitle,
    "jsonData": jsonData?.toMap(),
  };
}

class USubscriptionPlanResponse {
  USubscriptionPlanResponse({
    required this.createdAt,
    required this.id,
    required this.title,
    this.tags = const <int>[],
    this.order = 0,
    this.description,
    this.modules = const <int>[],
    this.prices = const <UPlanPrice>[],
    this.limits = const <UPlanLimit>[],
    this.features = const <String>[],
    this.trialDays = 0,
    this.apps = const <TagApp>[],
    this.texts = const <UPlanText>[],
    this.offers = const <UPlanOffer>[],
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
  });

  factory USubscriptionPlanResponse.fromMap(Map<String, dynamic> json) => USubscriptionPlanResponse(
    id: json["id"] ?? "",
    title: json["title"] ?? "",
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    order: json["order"] == null ? 0 : (json["order"] as num).toInt(),
    description: json["jsonData"]?["detail1"],
    modules: json["jsonData"]?["modules"] == null ? <int>[] : List<int>.from(json["jsonData"]!["modules"]!.map((dynamic x) => x)),
    prices: json["jsonData"]?["prices"] == null ? <UPlanPrice>[] : List<UPlanPrice>.from(json["jsonData"]!["prices"]!.map((dynamic x) => UPlanPrice.fromMap(x))),
    limits: json["jsonData"]?["limits"] == null ? <UPlanLimit>[] : List<UPlanLimit>.from(json["jsonData"]!["limits"]!.map((dynamic x) => UPlanLimit.fromMap(x))),
    features: json["jsonData"]?["features"] == null ? <String>[] : List<String>.from(json["jsonData"]!["features"]!.map((dynamic x) => x)),
    trialDays: json["jsonData"]?["trialDays"] == null ? 0 : (json["jsonData"]!["trialDays"] as num).toInt(),
    apps: <TagApp>[for (final dynamic x in json["jsonData"]?["apps"] ?? <dynamic>[]) TagApp.values.fromNumericIdOrThrow(x)],
    texts: <UPlanText>[for (final dynamic x in json["jsonData"]?["texts"] ?? <dynamic>[]) UPlanText.fromMap(x)],
    offers: <UPlanOffer>[for (final dynamic x in json["offers"] ?? <dynamic>[]) UPlanOffer.fromMap(x)],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    createdAt: DateTime.parse(json["createdAt"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
  );

  final String id;
  final String title;
  final List<int> tags;
  final int order;
  final String? description;
  final List<int> modules;
  final List<UPlanPrice> prices;
  final List<UPlanLimit> limits;
  final List<String> features;
  final int trialDays;
  final List<TagApp> apps;

  /// Only a manager reads these; a buyer gets the plan in their own language.
  final List<UPlanText> texts;

  /// The promotions that run now, at most one for each price.
  final List<UPlanOffer> offers;
  final List<String> adminUserIds;

  /// Everyone has it without buying it.
  bool get isDefault => tags.contains(TagSubscriptionPlan.defaultPlan.number);

  bool get isAddOn => tags.contains(TagSubscriptionPlan.addOn.number);

  /// The promotion on the price of this period now.
  UPlanOffer? offerOf(int months, {TagCurrency? currency}) =>
      offers.where((UPlanOffer x) => x.months == months && (currency == null || (x.currency ?? U.appCurrency) == currency)).firstOrNull;

  /// The percent of [offerOf].
  double? discountOf(int months) => offerOf(months)?.percent;
  final DateTime createdAt;
  final UUserResponse? creator;
  final String? creatorId;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "title": title,
    "tags": tags,
    "order": order,
    "jsonData": <String, dynamic>{
      "detail1": description,
      "modules": modules,
      "prices": prices.map((UPlanPrice x) => x.toMap()).toList(),
      "limits": limits.map((UPlanLimit x) => x.toMap()).toList(),
      "features": features,
      "trialDays": trialDays,
      "apps": apps.map((TagApp x) => x.number).toList(),
      "texts": texts.map((UPlanText x) => x.toMap()).toList(),
    },
    "offers": offers.map((UPlanOffer x) => x.toMap()).toList(),
    "adminUserIds": adminUserIds,
    "createdAt": createdAt.toIso8601String(),
    "creator": creator?.toMap(),
    "creatorId": creatorId,
  };
}

class UStaffShiftResponse {
  UStaffShiftResponse({
    required this.createdAt,
    required this.id,
    required this.startAt,
    required this.endAt,
    required this.userId,
    required this.organizationId,
    this.tags = const <int>[],
    this.placeId,
    this.userName,
    this.checkedInAt,
    this.checkedOutAt,
    this.detail1,
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
  });

  factory UStaffShiftResponse.fromMap(Map<String, dynamic> json) => UStaffShiftResponse(
    id: json["id"] ?? "",
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    startAt: DateTime.parse(json["startAt"]),
    endAt: DateTime.parse(json["endAt"]),
    userId: json["userId"] ?? "",
    organizationId: json["organizationId"] ?? "",
    placeId: json["placeId"],
    userName: json["userName"],
    checkedInAt: json["jsonData"]?["checkedInAt"] == null ? null : DateTime.parse(json["jsonData"]?["checkedInAt"]),
    checkedOutAt: json["jsonData"]?["checkedOutAt"] == null ? null : DateTime.parse(json["jsonData"]?["checkedOutAt"]),
    detail1: json["jsonData"]?["detail1"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    createdAt: DateTime.parse(json["createdAt"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
  );

  final String id;
  final List<int> tags;
  final DateTime startAt;
  final DateTime endAt;
  final String userId;
  final String organizationId;
  final String? placeId;
  final String? userName;
  final DateTime? checkedInAt;
  final DateTime? checkedOutAt;
  final String? detail1;
  final List<String> adminUserIds;
  final DateTime createdAt;
  final UUserResponse? creator;
  final String? creatorId;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "tags": tags,
    "startAt": startAt.toIso8601String(),
    "endAt": endAt.toIso8601String(),
    "userId": userId,
    "organizationId": organizationId,
    "placeId": placeId,
    "userName": userName,
    "jsonData": <String, dynamic>{"checkedInAt": checkedInAt?.toIso8601String(), "checkedOutAt": checkedOutAt?.toIso8601String(), "detail1": detail1},
    "adminUserIds": adminUserIds,
    "createdAt": createdAt.toIso8601String(),
    "creator": creator?.toMap(),
    "creatorId": creatorId,
  };
}

class UStaffTaskResponse {
  UStaffTaskResponse({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.organizationId,
    this.tags = const <int>[],
    this.placeId,
    this.assigneeId,
    this.assigneeName,
    this.requesterName,
    this.dueDate,
    this.description,
    this.location,
    this.doneAt,
    this.doneNote,
    this.cost,
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
  });

  factory UStaffTaskResponse.fromMap(Map<String, dynamic> json) => UStaffTaskResponse(
    id: json["id"] ?? "",
    createdAt: DateTime.parse(json["createdAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    title: json["title"] ?? "",
    organizationId: json["organizationId"] ?? "",
    placeId: json["placeId"],
    assigneeId: json["assigneeId"],
    assigneeName: json["assigneeName"],
    requesterName: json["requesterName"],
    dueDate: json["dueDate"] == null ? null : DateTime.parse(json["dueDate"]),
    description: json["jsonData"]?["description"],
    location: json["jsonData"]?["location"],
    doneAt: json["jsonData"]?["doneAt"] == null ? null : DateTime.parse(json["jsonData"]?["doneAt"]),
    doneNote: json["jsonData"]?["doneNote"],
    cost: json["jsonData"]?["cost"] == null ? null : (json["jsonData"]?["cost"] as num).toDouble(),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
  );

  final String id;
  final DateTime createdAt;
  final List<int> tags;
  final String title;
  final String organizationId;
  final String? placeId;
  final String? assigneeId;
  final String? assigneeName;
  final String? requesterName;
  final DateTime? dueDate;
  final String? description;
  final String? location;
  final DateTime? doneAt;
  final String? doneNote;
  final double? cost;
  final List<String> adminUserIds;
  final UUserResponse? creator;
  final String? creatorId;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags,
    "title": title,
    "organizationId": organizationId,
    "placeId": placeId,
    "assigneeId": assigneeId,
    "assigneeName": assigneeName,
    "requesterName": requesterName,
    "dueDate": dueDate?.toIso8601String(),
    "jsonData": <String, dynamic>{"description": description, "location": location, "doneAt": doneAt?.toIso8601String(), "doneNote": doneNote, "cost": cost},
    "adminUserIds": adminUserIds,
    "creator": creator?.toMap(),
    "creatorId": creatorId,
  };
}

class UOrganizationCustomerResponse {
  UOrganizationCustomerResponse({
    required this.createdAt,
    required this.id,
    required this.userId,
    required this.organizationId,
    this.tags = const <int>[],
    this.userName,
    this.phoneNumber,
    this.nationalCode,
    this.note,
    this.adminUserIds = const <String>[],
    this.creator,
    this.creatorId,
    this.listingId,
    this.listingTitle,
    this.agentId,
    this.agentName,
    this.branchId,
    this.lastActivityAt,
  });

  factory UOrganizationCustomerResponse.fromMap(Map<String, dynamic> json) => UOrganizationCustomerResponse(
    id: json["id"] ?? "",
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    userId: json["userId"] ?? "",
    organizationId: json["organizationId"] ?? "",
    userName: json["userName"],
    phoneNumber: json["phoneNumber"],
    nationalCode: json["nationalCode"],
    note: json["jsonData"]?["note"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    createdAt: DateTime.parse(json["createdAt"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    listingId: json["listingId"],
    listingTitle: json["listingTitle"],
    agentId: json["agentId"],
    agentName: json["agentName"],
    branchId: json["branchId"],
    lastActivityAt: json["lastActivityAt"] == null ? null : DateTime.parse(json["lastActivityAt"]),
  );

  final String id;
  final List<int> tags;
  final String userId;
  final String organizationId;
  final String? userName;
  final String? phoneNumber;
  final String? nationalCode;
  final String? note;
  final List<String> adminUserIds;
  final DateTime createdAt;
  final UUserResponse? creator;
  final String? creatorId;
  final String? listingId;
  final String? listingTitle;
  final String? agentId;
  final String? agentName;
  final String? branchId;
  final DateTime? lastActivityAt;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "tags": tags,
    "userId": userId,
    "organizationId": organizationId,
    "userName": userName,
    "phoneNumber": phoneNumber,
    "nationalCode": nationalCode,
    "jsonData": <String, dynamic>{"note": note},
    "adminUserIds": adminUserIds,
    "createdAt": createdAt.toIso8601String(),
    "creator": creator?.toMap(),
    "creatorId": creatorId,
    if (listingId != null) "listingId": listingId,
    if (listingTitle != null) "listingTitle": listingTitle,
    if (agentId != null) "agentId": agentId,
    if (agentName != null) "agentName": agentName,
    if (branchId != null) "branchId": branchId,
    if (lastActivityAt != null) "lastActivityAt": lastActivityAt!.toIso8601String(),
  };
}

class UActivityLogResponse {
  UActivityLogResponse({
    required this.id,
    required this.createdAt,
    required this.path,
    this.tags = const <int>[],
    this.creatorId,
    this.organizationId,
    this.entityId,
    this.userName,
    this.body,
    this.adminUserIds = const <String>[],
    this.creator,
  });

  factory UActivityLogResponse.fromMap(Map<String, dynamic> json) => UActivityLogResponse(
    id: json["id"] ?? "",
    createdAt: DateTime.parse(json["createdAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    path: json["path"] ?? "",
    creatorId: json["creatorId"],
    organizationId: json["organizationId"],
    entityId: json["entityId"],
    userName: json["jsonData"]?["userName"],
    body: json["jsonData"]?["body"],
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]),
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
  );

  final String id;
  final DateTime createdAt;
  final List<int> tags;
  final String path;
  final String? creatorId;
  final String? organizationId;
  final String? entityId;
  final String? userName;
  final String? body;
  final List<String> adminUserIds;
  final UUserResponse? creator;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags,
    "path": path,
    "creatorId": creatorId,
    "organizationId": organizationId,
    "entityId": entityId,
    "jsonData": <String, dynamic>{"userName": userName, "body": body},
    "adminUserIds": adminUserIds,
    "creator": creator?.toMap(),
  };
}

class USubscriptionQuoteResponse {
  USubscriptionQuoteResponse({
    required this.planId,
    required this.title,
    required this.months,
    required this.price,
    required this.credit,
    required this.payable,
    this.trial = false,
    this.renewal = false,
    this.afterCurrent = false,
    this.startsAt,
    this.expiresAt,
    this.replaces = const <String>[],
    this.currency,
    this.listPrice,
    this.discountPercent,
  });

  factory USubscriptionQuoteResponse.fromMap(Map<String, dynamic> json) => USubscriptionQuoteResponse(
    planId: json["planId"],
    title: json["title"] ?? "",
    months: json["months"] ?? 0,
    trial: json["trial"] ?? false,
    renewal: json["renewal"] ?? false,
    afterCurrent: json["afterCurrent"] ?? false,
    price: (json["price"] as num?)?.toDouble() ?? 0,
    credit: (json["credit"] as num?)?.toDouble() ?? 0,
    payable: (json["payable"] as num?)?.toDouble() ?? 0,
    startsAt: json["startsAt"] == null ? null : DateTime.parse(json["startsAt"]),
    expiresAt: json["expiresAt"] == null ? null : DateTime.parse(json["expiresAt"]),
    replaces: json["replaces"] == null ? <String>[] : List<String>.from(json["replaces"]!.map((dynamic x) => x)),
    currency: json["currency"] == null ? null : TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    listPrice: json["listPrice"] == null ? null : _num(json["listPrice"]),
    discountPercent: json["discountPercent"] == null ? null : _num(json["discountPercent"]),
  );

  /// Before the discount, when there is one.
  final double? listPrice;
  final double? discountPercent;
  final String planId;
  final String title;
  final int months;
  final bool trial;
  final bool renewal;

  /// Starts when the plans it follows end.
  final bool afterCurrent;
  final double price;
  final double credit;
  final double payable;
  final DateTime? startsAt;
  final DateTime? expiresAt;
  final List<String> replaces;
  final TagCurrency? currency;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "planId": planId,
    "title": title,
    "months": months,
    "trial": trial,
    "renewal": renewal,
    "afterCurrent": afterCurrent,
    "price": price,
    "credit": credit,
    "payable": payable,
    "startsAt": startsAt?.toIso8601String(),
    "expiresAt": expiresAt?.toIso8601String(),
    "replaces": replaces,
    if (currency != null) "currency": currency!.number,
    "listPrice": listPrice,
    "discountPercent": discountPercent,
  };
}

class USubscriptionBuyResponse {
  USubscriptionBuyResponse({required this.subscriptionId, required this.payable, required this.active, this.organizationId = ""});

  factory USubscriptionBuyResponse.fromMap(Map<String, dynamic> json) => USubscriptionBuyResponse(
    organizationId: json["organizationId"] ?? "",
    subscriptionId: json["subscriptionId"],
    payable: (json["payable"] as num?)?.toDouble() ?? 0,
    active: json["active"] ?? false,
  );

  /// Empty for a personal subscription.
  final String organizationId;
  final String subscriptionId;
  final double payable;
  final bool active;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "organizationId": organizationId,
    "subscriptionId": subscriptionId,
    "payable": payable,
    "active": active,
  };
}

double _num(dynamic x) => x == null ? 0 : (x as num).toDouble();

class UOrganizationBranchJson {
  const UOrganizationBranchJson({
    this.detail1 = "",
    this.detail2 = "",
    this.address,
    this.phoneNumber,
  });

  final String detail1;
  final String detail2;
  final String? address;
  final String? phoneNumber;

  factory UOrganizationBranchJson.fromMap(Map<String, dynamic> json) => UOrganizationBranchJson(
    detail1: json["detail1"] ?? "",
    detail2: json["detail2"] ?? "",
    address: json["address"],
    phoneNumber: json["phoneNumber"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
    if (address != null) "address": address,
    if (phoneNumber != null) "phoneNumber": phoneNumber,
  };
}

class UOrganizationBranchResponse {
  const UOrganizationBranchResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.title,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.regionId,
  });

  final UOrganizationBranchJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagOrganizationBranch> tags;
  final String title;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final String? regionId;

  factory UOrganizationBranchResponse.fromMap(Map<String, dynamic> json) => UOrganizationBranchResponse(
    jsonData: UOrganizationBranchJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagOrganizationBranch.values.fromNumbers(List<int>.from(json["tags"])),
    title: json["title"],
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    regionId: json["regionId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "title": title,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (regionId != null) "regionId": regionId,
  };
}

class UOrganizationActivityResponse {
  const UOrganizationActivityResponse({
    required this.current,
    required this.previous,
    required this.leadsByWeek,
  });

  final UOrganizationActivityCounts current;
  final UOrganizationActivityCounts previous;
  final List<UOrganizationWeekCount> leadsByWeek;

  factory UOrganizationActivityResponse.fromMap(Map<String, dynamic> json) => UOrganizationActivityResponse(
    current: UOrganizationActivityCounts.fromMap(json["current"]),
    previous: UOrganizationActivityCounts.fromMap(json["previous"]),
    leadsByWeek: <UOrganizationWeekCount>[for (final dynamic x in json["leadsByWeek"]) UOrganizationWeekCount.fromMap(x)],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "current": current.toMap(),
    "previous": previous.toMap(),
    "leadsByWeek": <dynamic>[for (final UOrganizationWeekCount x in leadsByWeek) x.toMap()],
  };
}

class UOrganizationProject {
  const UOrganizationProject({
    required this.listingId,
    required this.title,
    this.completionAt,
    this.deliveredAt,
  });

  final String listingId;
  final String title;
  final DateTime? completionAt;
  final DateTime? deliveredAt;

  factory UOrganizationProject.fromMap(Map<String, dynamic> json) => UOrganizationProject(
    listingId: json["listingId"],
    title: json["title"],
    completionAt: json["completionAt"] == null ? null : DateTime.parse(json["completionAt"]),
    deliveredAt: json["deliveredAt"] == null ? null : DateTime.parse(json["deliveredAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "listingId": listingId,
    "title": title,
    if (completionAt != null) "completionAt": completionAt!.toIso8601String(),
    if (deliveredAt != null) "deliveredAt": deliveredAt!.toIso8601String(),
  };
}

class UOrganizationActivityCounts {
  const UOrganizationActivityCounts({
    this.views = 0,
    this.phoneViews = 0,
    this.newLeads = 0,
    this.visits = 0,
    this.deals = 0,
  });

  final int views;
  final int phoneViews;
  final int newLeads;
  final int visits;
  final int deals;

  factory UOrganizationActivityCounts.fromMap(Map<String, dynamic> json) => UOrganizationActivityCounts(
    views: json["views"] ?? 0,
    phoneViews: json["phoneViews"] ?? 0,
    newLeads: json["newLeads"] ?? 0,
    visits: json["visits"] ?? 0,
    deals: json["deals"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "views": views,
    "phoneViews": phoneViews,
    "newLeads": newLeads,
    "visits": visits,
    "deals": deals,
  };
}

class UOrganizationWeekCount {
  const UOrganizationWeekCount({
    required this.week,
    this.count = 0,
  });

  final DateTime week;
  final int count;

  factory UOrganizationWeekCount.fromMap(Map<String, dynamic> json) => UOrganizationWeekCount(
    week: DateTime.parse(json["week"]),
    count: json["count"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "week": week.toIso8601String(),
    "count": count,
  };
}
