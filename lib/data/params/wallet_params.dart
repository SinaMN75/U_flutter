part of "../data.dart";

class UWalletChargeParams {
  final String userId;
  final String? walletId;
  final double amount;
  final String? description;
  final CurrencyCode? currency;

  UWalletChargeParams({
    required this.userId,
    required this.amount,
    this.walletId,
    this.description,
    this.currency,
  });

  factory UWalletChargeParams.fromJson(String str) => UWalletChargeParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletChargeParams.fromMap(Map<String, dynamic> json) => UWalletChargeParams(
    userId: json["userId"],
    walletId: json["walletId"],
    amount: json["amount"].toDouble(),
    description: json["description"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "walletId": walletId,
    "amount": amount,
    "description": description,
    "currency": currency?.number,
  };
}

class UWalletCharitySettlementParams {
  UWalletCharitySettlementParams({required this.userId, required this.amount, this.trackingCode, this.note});

  factory UWalletCharitySettlementParams.fromMap(Map<String, dynamic> json) => UWalletCharitySettlementParams(
    userId: json["userId"],
    amount: (json["amount"] as num).toDouble(),
    trackingCode: json["trackingCode"],
    note: json["note"],
  );

  final String userId;
  final double amount;
  final String? trackingCode;
  final String? note;

  Map<String, dynamic> toMap() => <String, dynamic>{"userId": userId, "amount": amount, "trackingCode": trackingCode, "note": note};
}

class UWalletPurchaseParams {
  UWalletPurchaseParams({required this.tag, required this.amount, this.userId, this.keyValues = const <UKeyValueData>[]});

  factory UWalletPurchaseParams.fromMap(Map<String, dynamic> json) => UWalletPurchaseParams(
    tag: json["tag"],
    amount: (json["amount"] as num).toDouble(),
    userId: json["userId"],
    keyValues: json["keyValues"] == null ? <UKeyValueData>[] : List<UKeyValueData>.from(json["keyValues"].map((dynamic x) => UKeyValueData.fromMap(x))),
  );

  final int tag;
  final double amount;
  final String? userId;
  final List<UKeyValueData> keyValues;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "tag": tag,
    "amount": amount,
    "userId": userId,
    "keyValues": keyValues.map((UKeyValueData x) => x.toMap()).toList(),
  };
}

class UWalletReadParams {
  final int? pageSize;
  final int? pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final int? orderBy;

  final List<int>? tags;
  final List<String>? ids;
  final String? creatorId;
  final String? userId;
  final CurrencyCode? currency;
  final double? minBalance;
  final double? maxBalance;
  final bool? system;
  final String? query;
  final UWalletSelectorArgs? selectorArgs;

  UWalletReadParams({
    this.creatorId,
    this.userId,
    this.currency,
    this.minBalance,
    this.maxBalance,
    this.system,
    this.query,
    this.pageSize,
    this.pageNumber,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.ids,
    this.selectorArgs,
    this.orderBy,
  });

  factory UWalletReadParams.fromJson(String str) => UWalletReadParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletReadParams.fromMap(Map<String, dynamic> json) => UWalletReadParams(
    creatorId: json["creatorId"],
    userId: json["userId"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    minBalance: json["minBalance"]?.toDouble(),
    maxBalance: json["maxBalance"]?.toDouble(),
    system: json["system"],
    query: json["query"],
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    ids: json["ids"] == null ? <String>[] : List<String>.from(json["ids"]!.map((dynamic x) => x)),
    selectorArgs: json["selectorArgs"] == null ? null : UWalletSelectorArgs.fromMap(json["selectorArgs"]),
    orderBy: json["orderBy"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    "toCreatedAt": toCreatedAt?.toIso8601String(),
    "tags": tags == null ? <dynamic>[] : List<dynamic>.from(tags!.map((int x) => x)),
    "ids": ids == null ? <dynamic>[] : List<dynamic>.from(ids!.map((String x) => x)),
    "creatorId": creatorId,
    "userId": userId,
    "currency": currency?.number,
    "minBalance": minBalance,
    "maxBalance": maxBalance,
    "system": system,
    "query": query,
    "selectorArgs": selectorArgs?.toMap(),
    "orderBy": orderBy,
  };
}

class UWalletTxnReadParams {
  final int? pageSize;
  final int? pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final List<int>? tags;
  final List<String>? ids;
  final String? userId;
  final String? senderId;
  final String? receiverId;
  final CurrencyCode? currency;
  final double? minAmount;
  final double? maxAmount;
  final String? query;
  final UWalletTxnSelectorArgs? selectorArgs;
  final int? orderBy;
  final String? creatorId;

  UWalletTxnReadParams({
    this.userId,
    this.senderId,
    this.receiverId,
    this.currency,
    this.minAmount,
    this.maxAmount,
    this.query,
    this.pageSize,
    this.pageNumber,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.tags,
    this.ids,
    this.selectorArgs,
    this.orderBy,
    this.creatorId,
  });

  factory UWalletTxnReadParams.fromJson(String str) => UWalletTxnReadParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletTxnReadParams.fromMap(Map<String, dynamic> json) => UWalletTxnReadParams(
    pageSize: json["pageSize"],
    pageNumber: json["pageNumber"],
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    tags: json["tags"] == null ? <int>[] : List<int>.from(json["tags"]!.map((dynamic x) => x)),
    ids: json["ids"] == null ? <String>[] : List<String>.from(json["ids"]!.map((dynamic x) => x)),
    userId: json["userId"],
    senderId: json["senderId"],
    receiverId: json["receiverId"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    minAmount: json["minAmount"]?.toDouble(),
    maxAmount: json["maxAmount"]?.toDouble(),
    query: json["query"],
    selectorArgs: json["selectorArgs"] == null ? null : UWalletTxnSelectorArgs.fromMap(json["selectorArgs"]),
    orderBy: json["orderBy"],
    creatorId: json["creatorId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "pageSize": pageSize,
    "pageNumber": pageNumber,
    "fromCreatedAt": fromCreatedAt?.toIso8601String(),
    "toCreatedAt": toCreatedAt?.toIso8601String(),
    "tags": tags == null ? <dynamic>[] : List<dynamic>.from(tags!.map((int x) => x)),
    "ids": ids == null ? <dynamic>[] : List<dynamic>.from(ids!.map((String x) => x)),
    "userId": userId,
    "senderId": senderId,
    "receiverId": receiverId,
    "currency": currency?.number,
    "minAmount": minAmount,
    "maxAmount": maxAmount,
    "query": query,
    "selectorArgs": selectorArgs?.toMap(),
    "orderBy": orderBy,
    "creatorId": creatorId,
  };
}

class UWalletTransferParams {
  final String receiverId;
  final double amount;
  final String? senderId;
  final String? detail1;
  final CurrencyCode? currency;
  final List<int> tagWalletTxn;
  final List<UKeyValueData>? keyValues;

  UWalletTransferParams({
    required this.receiverId,
    required this.amount,
    required this.tagWalletTxn,
    this.senderId,
    this.detail1,
    this.currency,
    this.keyValues,
  });

  factory UWalletTransferParams.fromJson(String str) => UWalletTransferParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletTransferParams.fromMap(Map<String, dynamic> json) => UWalletTransferParams(
    receiverId: json["receiverId"],
    amount: json["amount"].toDouble(),
    tagWalletTxn: List<int>.from(json["tagWalletTxn"]!.map((dynamic x) => x)),
    senderId: json["senderId"],
    detail1: json["detail1"],
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    keyValues: json["keyValues"] == null ? null : List<UKeyValueData>.from(json["keyValues"]!.map((dynamic x) => UKeyValueData.fromMap(x))),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "receiverId": receiverId,
    "amount": amount,
    "tagWalletTxn": List<dynamic>.from(tagWalletTxn.map((int x) => x)),
    "senderId": senderId,
    "detail1": detail1,
    "currency": currency?.number,
    if (keyValues != null) "keyValues": List<dynamic>.from(keyValues!.map((UKeyValueData x) => x.toMap())),
  };
}

class UWalletReportParams {
  final CurrencyCode? currency;
  final DateTime? fromDate;
  final DateTime? toDate;

  UWalletReportParams({this.currency, this.fromDate, this.toDate});

  factory UWalletReportParams.fromJson(String str) => UWalletReportParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletReportParams.fromMap(Map<String, dynamic> json) => UWalletReportParams(
    currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]),
    fromDate: json["fromDate"] == null ? null : DateTime.parse(json["fromDate"]),
    toDate: json["toDate"] == null ? null : DateTime.parse(json["toDate"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "currency": currency?.number,
    "fromDate": fromDate?.toIso8601String(),
    "toDate": toDate?.toIso8601String(),
  };
}

class UWalletResolveMismatchParams {
  final String walletId;
  final bool trustBalance;
  final String? counterpartyId;
  final String reason;

  UWalletResolveMismatchParams({required this.walletId, required this.trustBalance, required this.reason, this.counterpartyId});

  factory UWalletResolveMismatchParams.fromJson(String str) => UWalletResolveMismatchParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletResolveMismatchParams.fromMap(Map<String, dynamic> json) => UWalletResolveMismatchParams(
    walletId: json["walletId"],
    trustBalance: json["trustBalance"] ?? false,
    counterpartyId: json["counterpartyId"],
    reason: json["reason"] ?? "",
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "walletId": walletId,
    "trustBalance": trustBalance,
    "counterpartyId": counterpartyId,
    "reason": reason,
  };
}

class UWalletOpenParams {
  final String? userId;
  final CurrencyCode? currency;

  UWalletOpenParams({this.userId, this.currency});

  factory UWalletOpenParams.fromJson(String str) => UWalletOpenParams.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletOpenParams.fromMap(Map<String, dynamic> json) => UWalletOpenParams(userId: json["userId"], currency: json["currency"] == null ? null : CurrencyCode.fromNumber(json["currency"]));

  Map<String, dynamic> toMap() => <String, dynamic>{"userId": userId, "currency": currency?.number};
}

class UWalletMemberSetParams {
  const UWalletMemberSetParams({
    required this.currency,
    required this.tags,
    this.userId,
    this.email,
    this.monthlyLimit,
  });

  final CurrencyCode currency;
  final List<TagWalletMember> tags;
  final String? userId;
  final String? email;
  final double? monthlyLimit;

  factory UWalletMemberSetParams.fromMap(Map<String, dynamic> json) => UWalletMemberSetParams(
    currency: CurrencyCode.values.fromNumericIdOrThrow(json["currency"]),
    tags: TagWalletMember.values.fromNumbers(List<int>.from(json["tags"])),
    userId: json["userId"],
    email: json["email"],
    monthlyLimit: json["monthlyLimit"] == null ? null : (json["monthlyLimit"] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "currency": currency.number,
    "tags": tags.numbers,
    if (userId != null) "userId": userId,
    if (email != null) "email": email,
    if (monthlyLimit != null) "monthlyLimit": monthlyLimit,
  };
}

class UWalletMemberReadParams {
  const UWalletMemberReadParams({
    this.pageSize = 100,
    this.pageNumber = 1,
    this.fromCreatedAt,
    this.toCreatedAt,
    this.creatorId,
    this.orderBy = TagOrderBy.createdAt,
    this.tags,
    this.ids = const <String>[],
    this.sharedWithMe = false,
  });

  final int pageSize;
  final int pageNumber;
  final DateTime? fromCreatedAt;
  final DateTime? toCreatedAt;
  final String? creatorId;
  final TagOrderBy orderBy;
  final List<TagWalletMember>? tags;
  final List<String> ids;
  final bool sharedWithMe;

  factory UWalletMemberReadParams.fromMap(Map<String, dynamic> json) => UWalletMemberReadParams(
    pageSize: json["pageSize"] ?? 100,
    pageNumber: json["pageNumber"] ?? 1,
    fromCreatedAt: json["fromCreatedAt"] == null ? null : DateTime.parse(json["fromCreatedAt"]),
    toCreatedAt: json["toCreatedAt"] == null ? null : DateTime.parse(json["toCreatedAt"]),
    creatorId: json["creatorId"],
    orderBy: json["orderBy"] == null ? TagOrderBy.createdAt : TagOrderBy.values.fromNumericIdOrThrow(json["orderBy"]),
    tags: json["tags"] == null ? null : TagWalletMember.values.fromNumbers(List<int>.from(json["tags"])),
    ids: json["ids"] == null ? const <String>[] : List<String>.from(json["ids"]),
    sharedWithMe: json["sharedWithMe"] ?? false,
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
    "sharedWithMe": sharedWithMe,
  };
}
