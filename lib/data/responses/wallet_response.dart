part of "../data.dart";

extension NullableWalletListExtension on Iterable<UWalletResponse>? {
  List<UWalletResponse> whereByTag(int tag) => (this ?? <UWalletResponse>[]).where((UWalletResponse i) => i.tags.contains(tag)).toList();

  UWalletResponse primary() =>
      firstWhereByTagOrNull(TagWallet.primary.number) ??
      (this ?? <UWalletResponse>[]).firstOrNull ??
      UWalletResponse(id: "", tags: <int>[], jsonData: UWalletJson.fromMap(<String, dynamic>{}), balance: 0, creatorId: "", adminUserIds: <String>[]);

  UWalletResponse? firstWhereByTagOrNull(int tag) => (this ?? <UWalletResponse>[]).firstWhereOrNull((UWalletResponse i) => i.tags.contains(tag));
}

extension NullableWalletExtension on UWalletTxnResponse {
  bool isOutgoing({String? userId}) => senderId == (userId ?? U.user.id);

  /// What the movement was, as the user reads it.
  String title() {
    final bool out = isOutgoing();
    return switch (tag) {
      TagWalletTxn.charge => U.s.topUpWallet,
      TagWalletTxn.subscription => U.s.subscription,
      TagWalletTxn.subscriptionRefund => U.s.moneyBackOfAPlan,
      TagWalletTxn.listingFee => U.s.feeOfAListing,
      TagWalletTxn.listingFeeRefund => U.s.feeOfAListingBack,
      TagWalletTxn.promotion => U.s.liftOfAListing,
      TagWalletTxn.promotionRefund => U.s.liftOfAListingBack,
      TagWalletTxn.dealPayment => U.s.paymentOfADeal,
      TagWalletTxn.dealRelease => out ? U.s.paymentOfADeal : U.s.incomeOfADeal,
      TagWalletTxn.dealRefund || TagWalletTxn.dealCredit => U.s.moneyBackFromADeal,
      TagWalletTxn.referralReward => U.s.giftOfAnInvitation,
      TagWalletTxn.platformCommission => U.s.commission,
      TagWalletTxn.transfer || null => U.s.transfer,
      final TagWalletTxn t => t.localizedTitle,
    };
  }

  TagCurrency get ownCurrency => currency ?? TagCurrency.iranianRial;

  /// The amount with + or −, in its own currency.
  String signedAmount({String? userId}) => UFormat.signed(UFormat.money(UFormat.toMinor(amount, ownCurrency), ownCurrency), plus: !isOutgoing(userId: userId));

  /// The app it was made in, when it is another one than this.
  String? get otherApp => jsonData.app == null || jsonData.app == U.app ? null : jsonData.app!.localizedTitle;

  TagWalletTxn? get tag {
    for (final int t in tags) {
      final TagWalletTxn? tag = TagWalletTxn.values.fromNumber(t);
      if (tag != null) return tag;
    }
    return null;
  }

  String? get reference {
    for (final String d in <String>[jsonData.detail1 ?? "", jsonData.detail2 ?? ""]) {
      if (d.toUpperCase().contains("RRN")) return d.split(":").last.trim();
    }
    return null;
  }

  IconData get icon {
    switch (tag) {
      case TagWalletTxn.charge:
        return Icons.add_card_outlined;
      case TagWalletTxn.transfer:
        return Icons.swap_horiz;
      case TagWalletTxn.ledgerCorrection:
        return Icons.rule;
      case TagWalletTxn.chargeSimPin:
      case TagWalletTxn.chargeSimTopup:
        return Icons.sim_card_outlined;
      case TagWalletTxn.internetSim:
        return Icons.wifi;
      case TagWalletTxn.chargeInternetRefund:
        return Icons.replay;
      case TagWalletTxn.vehicleViolationsDetail:
      case TagWalletTxn.licencePlateDetail:
      case TagWalletTxn.freewayTolls:
        return Icons.directions_car_outlined;
      case TagWalletTxn.drivingLicenceStatus:
      case TagWalletTxn.drivingLicenceNegativePoint:
        return Icons.badge_outlined;
      case TagWalletTxn.merchantCreationFee:
        return Icons.storefront_outlined;
      case TagWalletTxn.mobileAndNationalCodeVerification:
      case TagWalletTxn.zipCodeToAddressDetail:
      case TagWalletTxn.iBanToBankAccountDetail:
        return Icons.fact_check_outlined;
      case null:
        return isOutgoing() ? Icons.north_east : Icons.south_west;
      case TagWalletTxn.dormBedInvoice:
        return Icons.fact_check_outlined;
      case TagWalletTxn.hotelReservation:
        return Icons.fact_check_outlined;
      case TagWalletTxn.hotelReservationRefund:
        return Icons.fact_check_outlined;
      case TagWalletTxn.platformCommission:
        return Icons.percent;
      case TagWalletTxn.dormDepositRefund:
      case TagWalletTxn.organizationSettlementRefund:
        return Icons.replay;
      case TagWalletTxn.organizationSettlement:
        return Icons.account_balance_outlined;
      case TagWalletTxn.subscription:
      case TagWalletTxn.subscriptionRefund:
        return Icons.workspace_premium_outlined;
      case TagWalletTxn.charity:
        return Icons.volunteer_activism_outlined;
      case TagWalletTxn.charitySettlement:
        return Icons.account_balance_outlined;
      case TagWalletTxn.listingFee:
        return Icons.post_add_outlined;
      case TagWalletTxn.promotion:
        return Icons.campaign_outlined;
      case TagWalletTxn.dealPayment:
      case TagWalletTxn.dealRelease:
        return Icons.handshake_outlined;
      case TagWalletTxn.listingFeeRefund:
      case TagWalletTxn.promotionRefund:
      case TagWalletTxn.dealRefund:
      case TagWalletTxn.chargeInternetRefunded:
        return Icons.replay;
      case TagWalletTxn.dealCredit:
      case TagWalletTxn.referralReward:
        return Icons.add_card_outlined;
      case TagWalletTxn.chargeInternetPending:
      case TagWalletTxn.chargeInternetDone:
      case TagWalletTxn.chargeInternetUnknown:
        return Icons.wifi;
      case TagWalletTxn.goldPurchase:
      case TagWalletTxn.goldSale:
      case TagWalletTxn.goldPurchaseRefund:
        return Icons.savings_outlined;
    }
  }
}

class UWalletResponse {
  final String id;
  final List<int> tags;
  final UWalletJson jsonData;
  final DateTime? createdAt;
  final double balance;
  final String creatorId;
  final UUserResponse? creator;
  final TagCurrency? currency;
  final List<String> adminUserIds;

  UWalletResponse({
    required this.id,
    required this.tags,
    required this.jsonData,
    required this.balance,
    required this.creatorId,
    required this.adminUserIds,
    this.createdAt,
    this.creator,
    this.currency,
  });

  factory UWalletResponse.fromJson(String str) => UWalletResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletResponse.fromMap(Map<String, dynamic> json) => UWalletResponse(
    id: json["id"],
    tags: List<int>.from(json["tags"]!.map((dynamic x) => x)),
    jsonData: UWalletJson.fromMap(json["jsonData"]),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    balance: json["balance"].toString().toDouble(),
    creatorId: json["creatorId"] ?? "",
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    currency: json["currency"] == null ? null : TagCurrency.fromNumber(json["currency"]),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "jsonData": jsonData.toMap(),
    "createdAt": createdAt?.toIso8601String(),
    "currency": currency?.number,
    "balance": balance,
    "creatorId": creatorId,
    "creator": creator?.toMap(),
    "adminUserIds": List<dynamic>.from(adminUserIds.map((String x) => x)),
  };

  /// Whether the balance may go below zero.
  bool get allowMinusBalance => tags.contains(TagWallet.allowMinusBalance.number);
}

class UWalletTxnResponse {
  final String id;
  final List<int> tags;
  final UWalletTxnJson jsonData;
  final DateTime createdAt;
  final double amount;
  final UUserResponse? sender;
  final String senderId;
  final UUserResponse? receiver;
  final String receiverId;
  final UUserResponse? creator;
  final String? creatorId;
  final String? trackingNumber;
  final TagCurrency? currency;
  final List<String> adminUserIds;

  UWalletTxnResponse({
    required this.id,
    required this.tags,
    required this.jsonData,
    required this.createdAt,
    required this.amount,
    required this.senderId,
    required this.receiverId,
    required this.adminUserIds,
    this.sender,
    this.receiver,
    this.creator,
    this.creatorId,
    this.trackingNumber,
    this.currency,
  });

  factory UWalletTxnResponse.fromJson(String str) => UWalletTxnResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletTxnResponse.fromMap(Map<String, dynamic> json) => UWalletTxnResponse(
    id: json["id"],
    tags: List<int>.from(json["tags"]!.map((dynamic x) => x)),
    jsonData: UWalletTxnJson.fromMap(json["jsonData"]),
    createdAt: DateTime.parse(json["createdAt"]),
    amount: (json["amount"] as num).toDouble(),
    sender: json["sender"] == null ? null : UUserResponse.fromMap(json["sender"]),
    senderId: json["senderId"] as String,
    receiver: json["receiver"] == null ? null : UUserResponse.fromMap(json["receiver"]),
    receiverId: json["receiverId"] as String,
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    creatorId: json["creatorId"],
    trackingNumber: json["trackingNumber"],
    currency: json["currency"] == null ? null : TagCurrency.fromNumber(json["currency"]),
    adminUserIds: json["adminUserIds"] == null ? <String>[] : List<String>.from(json["adminUserIds"]!.map((dynamic x) => x)),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "tags": List<dynamic>.from(tags.map((int x) => x)),
    "jsonData": jsonData.toMap(),
    "createdAt": createdAt.toIso8601String(),
    "trackingNumber": trackingNumber,
    "currency": currency?.number,
    "amount": amount,
    "sender": sender?.toMap(),
    "senderId": senderId,
    "receiver": receiver?.toMap(),
    "receiverId": receiverId,
    "creator": creator?.toMap(),
    "creatorId": creatorId,
    "adminUserIds": List<dynamic>.from(adminUserIds.map((String x) => x)),
  };
}

class UWalletJson {
  final String? detail1;
  final String? detail2;

  UWalletJson({
    this.detail1,
    this.detail2,
  });

  factory UWalletJson.fromJson(String str) => UWalletJson.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletJson.fromMap(Map<String, dynamic> json) => UWalletJson(
    detail1: json["detail1"],
    detail2: json["detail2"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "detail1": detail1,
    "detail2": detail2,
  };
}

class UWalletTxnJson {
  final List<UKeyValueData> keyValues;
  final String? detail1;
  final String? detail2;
  final double? senderBalance;
  final double? receiverBalance;

  UWalletTxnJson({
    this.keyValues = const <UKeyValueData>[],
    this.detail1,
    this.detail2,
    this.senderBalance,
    this.receiverBalance,
    this.app,
  });

  /// Where it was made: one wallet serves every app.
  final TagApp? app;

  factory UWalletTxnJson.fromJson(String str) => UWalletTxnJson.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletTxnJson.fromMap(Map<String, dynamic> json) => UWalletTxnJson(
    keyValues: json["keyValues"] == null ? <UKeyValueData>[] : List<UKeyValueData>.from(json["keyValues"]!.map((dynamic x) => UKeyValueData.fromMap(x))),
    detail1: json["detail1"],
    detail2: json["detail2"],
    senderBalance: json["senderBalance"]?.toString().toDouble(),
    receiverBalance: json["receiverBalance"]?.toString().toDouble(),
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "keyValues": List<dynamic>.from(keyValues.map((UKeyValueData x) => x.toMap())),
    "detail1": detail1,
    "detail2": detail2,
    "app": app?.number,
    "senderBalance": senderBalance,
    "receiverBalance": receiverBalance,
  };
}

class UWalletReportResponse {
  final TagCurrency currency;
  final double totalBalance;
  final double usersBalance;
  final double systemBalance;
  final int walletsCount;
  final int negativeWalletsCount;
  final int mismatchedWalletsCount;
  final double mismatchedAmount;
  final int txnCount;
  final double txnAmount;
  final double chargeAmount;
  final int chargeCount;
  final double paidAmount;
  final int paidCount;
  final List<UWalletReportWallet> systemWallets;
  final List<UBreakdownItem> txnsByTag;
  final List<UBreakdownItem> paymentsByStatus;
  final List<UBreakdownItem> paymentsByKind;
  final List<UWalletReportDay> daily;

  UWalletReportResponse({
    required this.currency,
    required this.totalBalance,
    required this.usersBalance,
    required this.systemBalance,
    required this.walletsCount,
    required this.negativeWalletsCount,
    required this.mismatchedWalletsCount,
    required this.mismatchedAmount,
    required this.txnCount,
    required this.txnAmount,
    required this.chargeAmount,
    required this.chargeCount,
    required this.paidAmount,
    required this.paidCount,
    required this.systemWallets,
    required this.txnsByTag,
    required this.paymentsByStatus,
    required this.paymentsByKind,
    required this.daily,
  });

  factory UWalletReportResponse.fromJson(String str) => UWalletReportResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletReportResponse.fromMap(Map<String, dynamic> json) => UWalletReportResponse(
    currency: TagCurrency.fromNumber(json["currency"]),
    totalBalance: (json["totalBalance"] ?? 0).toString().toDouble(),
    usersBalance: (json["usersBalance"] ?? 0).toString().toDouble(),
    systemBalance: (json["systemBalance"] ?? 0).toString().toDouble(),
    walletsCount: json["walletsCount"] ?? 0,
    negativeWalletsCount: json["negativeWalletsCount"] ?? 0,
    mismatchedWalletsCount: json["mismatchedWalletsCount"] ?? 0,
    mismatchedAmount: (json["mismatchedAmount"] ?? 0).toString().toDouble(),
    txnCount: json["txnCount"] ?? 0,
    txnAmount: (json["txnAmount"] ?? 0).toString().toDouble(),
    chargeAmount: (json["chargeAmount"] ?? 0).toString().toDouble(),
    chargeCount: json["chargeCount"] ?? 0,
    paidAmount: (json["paidAmount"] ?? 0).toString().toDouble(),
    paidCount: json["paidCount"] ?? 0,
    systemWallets: json["systemWallets"] == null ? <UWalletReportWallet>[] : List<UWalletReportWallet>.from(json["systemWallets"]!.map((dynamic x) => UWalletReportWallet.fromMap(x))),
    txnsByTag: json["txnsByTag"] == null ? <UBreakdownItem>[] : List<UBreakdownItem>.from(json["txnsByTag"]!.map((dynamic x) => UBreakdownItem.fromMap(x))),
    paymentsByStatus: json["paymentsByStatus"] == null ? <UBreakdownItem>[] : List<UBreakdownItem>.from(json["paymentsByStatus"]!.map((dynamic x) => UBreakdownItem.fromMap(x))),
    paymentsByKind: json["paymentsByKind"] == null ? <UBreakdownItem>[] : List<UBreakdownItem>.from(json["paymentsByKind"]!.map((dynamic x) => UBreakdownItem.fromMap(x))),
    daily: json["daily"] == null ? <UWalletReportDay>[] : List<UWalletReportDay>.from(json["daily"]!.map((dynamic x) => UWalletReportDay.fromMap(x))),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "currency": currency.number,
    "totalBalance": totalBalance,
    "usersBalance": usersBalance,
    "systemBalance": systemBalance,
    "walletsCount": walletsCount,
    "negativeWalletsCount": negativeWalletsCount,
    "mismatchedWalletsCount": mismatchedWalletsCount,
    "mismatchedAmount": mismatchedAmount,
    "txnCount": txnCount,
    "txnAmount": txnAmount,
    "chargeAmount": chargeAmount,
    "chargeCount": chargeCount,
    "paidAmount": paidAmount,
    "paidCount": paidCount,
    "systemWallets": List<dynamic>.from(systemWallets.map((UWalletReportWallet x) => x.toMap())),
    "txnsByTag": List<dynamic>.from(txnsByTag.map((UBreakdownItem x) => x.toMap())),
    "paymentsByStatus": List<dynamic>.from(paymentsByStatus.map((UBreakdownItem x) => x.toMap())),
    "paymentsByKind": List<dynamic>.from(paymentsByKind.map((UBreakdownItem x) => x.toMap())),
    "daily": List<dynamic>.from(daily.map((UWalletReportDay x) => x.toMap())),
  };
}

class UWalletReportWallet {
  final String userId;
  final UUserResponse? user;
  final double balance;
  final double inAmount;
  final double outAmount;
  final int count;

  UWalletReportWallet({
    required this.userId,
    required this.balance,
    required this.inAmount,
    required this.outAmount,
    required this.count,
    this.user,
  });

  factory UWalletReportWallet.fromJson(String str) => UWalletReportWallet.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletReportWallet.fromMap(Map<String, dynamic> json) => UWalletReportWallet(
    userId: json["userId"] ?? "",
    user: json["user"] == null ? null : UUserResponse.fromMap(json["user"]),
    balance: (json["balance"] ?? 0).toString().toDouble(),
    inAmount: (json["in"] ?? 0).toString().toDouble(),
    outAmount: (json["out"] ?? 0).toString().toDouble(),
    count: json["count"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "userId": userId,
    "user": user?.toMap(),
    "balance": balance,
    "in": inAmount,
    "out": outAmount,
    "count": count,
  };
}

class UWalletReportDay {
  final DateTime date;
  final int count;
  final double amount;
  final double chargeAmount;
  final double paidAmount;

  UWalletReportDay({
    required this.date,
    required this.count,
    required this.amount,
    required this.chargeAmount,
    required this.paidAmount,
  });

  factory UWalletReportDay.fromJson(String str) => UWalletReportDay.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletReportDay.fromMap(Map<String, dynamic> json) => UWalletReportDay(
    date: DateTime.parse(json["date"]),
    count: json["count"] ?? 0,
    amount: (json["amount"] ?? 0).toString().toDouble(),
    chargeAmount: (json["chargeAmount"] ?? 0).toString().toDouble(),
    paidAmount: (json["paidAmount"] ?? 0).toString().toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "date": date.toIso8601String(),
    "count": count,
    "amount": amount,
    "chargeAmount": chargeAmount,
    "paidAmount": paidAmount,
  };
}

class UWalletLedgerCheckResponse {
  final double totalBalance;
  final List<UWalletCurrencyTotal> totals;
  final int walletsCount;
  final int mismatchedCount;
  final double mismatchedAmount;
  final List<UWalletLedgerItem> wallets;

  UWalletLedgerCheckResponse({
    required this.totalBalance,
    required this.walletsCount,
    required this.mismatchedCount,
    required this.mismatchedAmount,
    required this.wallets,
    this.totals = const <UWalletCurrencyTotal>[],
  });

  factory UWalletLedgerCheckResponse.fromJson(String str) => UWalletLedgerCheckResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletLedgerCheckResponse.fromMap(Map<String, dynamic> json) => UWalletLedgerCheckResponse(
    totalBalance: (json["totalBalance"] ?? 0).toString().toDouble(),
    totals: json["totals"] == null ? <UWalletCurrencyTotal>[] : List<UWalletCurrencyTotal>.from(json["totals"]!.map((dynamic x) => UWalletCurrencyTotal.fromMap(x))),
    walletsCount: json["walletsCount"] ?? 0,
    mismatchedCount: json["mismatchedCount"] ?? 0,
    mismatchedAmount: (json["mismatchedAmount"] ?? 0).toString().toDouble(),
    wallets: json["wallets"] == null ? <UWalletLedgerItem>[] : List<UWalletLedgerItem>.from(json["wallets"]!.map((dynamic x) => UWalletLedgerItem.fromMap(x))),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "totalBalance": totalBalance,
    "totals": List<dynamic>.from(totals.map((UWalletCurrencyTotal x) => x.toMap())),
    "walletsCount": walletsCount,
    "mismatchedCount": mismatchedCount,
    "mismatchedAmount": mismatchedAmount,
    "wallets": List<dynamic>.from(wallets.map((UWalletLedgerItem x) => x.toMap())),
  };
}

class UWalletCurrencyTotal {
  final TagCurrency currency;
  final double totalBalance;
  final int walletsCount;

  UWalletCurrencyTotal({required this.currency, required this.totalBalance, required this.walletsCount});

  factory UWalletCurrencyTotal.fromMap(Map<String, dynamic> json) => UWalletCurrencyTotal(
    currency: TagCurrency.fromNumber(json["currency"]),
    totalBalance: (json["totalBalance"] ?? 0).toString().toDouble(),
    walletsCount: json["walletsCount"] ?? 0,
  );

  Map<String, dynamic> toMap() => <String, dynamic>{"currency": currency.number, "totalBalance": totalBalance, "walletsCount": walletsCount};
}

class UWalletLedgerItem {
  final String walletId;
  final String userId;
  final TagCurrency currency;
  final UUserResponse? user;
  final double balance;
  final double ledgerBalance;
  final double difference;

  UWalletLedgerItem({
    required this.walletId,
    required this.userId,
    required this.currency,
    required this.balance,
    required this.ledgerBalance,
    required this.difference,
    this.user,
  });

  factory UWalletLedgerItem.fromJson(String str) => UWalletLedgerItem.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UWalletLedgerItem.fromMap(Map<String, dynamic> json) => UWalletLedgerItem(
    walletId: json["walletId"] ?? "",
    userId: json["userId"] ?? "",
    currency: TagCurrency.fromNumber(json["currency"]),
    user: json["user"] == null ? null : UUserResponse.fromMap(json["user"]),
    balance: (json["balance"] ?? 0).toString().toDouble(),
    ledgerBalance: (json["ledgerBalance"] ?? 0).toString().toDouble(),
    difference: (json["difference"] ?? 0).toString().toDouble(),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "walletId": walletId,
    "userId": userId,
    "currency": currency.number,
    "user": user?.toMap(),
    "balance": balance,
    "ledgerBalance": ledgerBalance,
    "difference": difference,
  };
}

class UWalletPayment {
  const UWalletPayment({
    required this.amount,
    required this.currency,
    required this.payerId,
    required this.paidAt,
    required this.trackingNumber,
    this.startedAt,
    this.memberId,
  });

  final double amount;
  final TagCurrency currency;
  final String payerId;
  final DateTime paidAt;
  final String trackingNumber;
  final DateTime? startedAt;
  final String? memberId;

  factory UWalletPayment.fromMap(Map<String, dynamic> json) => UWalletPayment(
    amount: (json["amount"] as num).toDouble(),
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    payerId: json["payerId"],
    paidAt: DateTime.parse(json["paidAt"]),
    trackingNumber: json["trackingNumber"],
    startedAt: json["startedAt"] == null ? null : DateTime.parse(json["startedAt"]),
    memberId: json["memberId"],
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "amount": amount,
    "currency": currency.number,
    "payerId": payerId,
    "paidAt": paidAt.toIso8601String(),
    "trackingNumber": trackingNumber,
    if (startedAt != null) "startedAt": startedAt!.toIso8601String(),
    if (memberId != null) "memberId": memberId,
  };
}

class UWalletMemberResponse {
  const UWalletMemberResponse({
    required this.jsonData,
    required this.id,
    required this.createdAt,
    required this.tags,
    required this.memberId,
    required this.currency,
    this.creatorId,
    this.creator,
    this.adminUserIds = const <String>[],
    this.monthlyLimit,
    this.spent = 0.0,
    this.payments = 0,
    this.member,
    this.owner,
  });

  final UBaseJson jsonData;
  final String id;
  final DateTime createdAt;
  final List<TagWalletMember> tags;
  final String memberId;
  final TagCurrency currency;
  final String? creatorId;
  final UUserResponse? creator;
  final List<String> adminUserIds;
  final double? monthlyLimit;
  final double spent;
  final int payments;
  final UUserResponse? member;
  final UUserResponse? owner;

  factory UWalletMemberResponse.fromMap(Map<String, dynamic> json) => UWalletMemberResponse(
    jsonData: UBaseJson.fromMap(json["jsonData"]),
    id: json["id"],
    createdAt: DateTime.parse(json["createdAt"]),
    tags: TagWalletMember.values.fromNumbers(List<int>.from(json["tags"])),
    memberId: json["memberId"],
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    creatorId: json["creatorId"],
    creator: json["creator"] == null ? null : UUserResponse.fromMap(json["creator"]),
    adminUserIds: json["adminUserIds"] == null ? const <String>[] : List<String>.from(json["adminUserIds"]),
    monthlyLimit: json["monthlyLimit"] == null ? null : (json["monthlyLimit"] as num).toDouble(),
    spent: json["spent"] == null ? 0.0 : (json["spent"] as num).toDouble(),
    payments: json["payments"] ?? 0,
    member: json["member"] == null ? null : UUserResponse.fromMap(json["member"]),
    owner: json["owner"] == null ? null : UUserResponse.fromMap(json["owner"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "jsonData": jsonData.toMap(),
    "id": id,
    "createdAt": createdAt.toIso8601String(),
    "tags": tags.numbers,
    "memberId": memberId,
    "currency": currency.number,
    if (creatorId != null) "creatorId": creatorId,
    if (creator != null) "creator": creator!.toMap(),
    "adminUserIds": adminUserIds,
    if (monthlyLimit != null) "monthlyLimit": monthlyLimit,
    "spent": spent,
    "payments": payments,
    if (member != null) "member": member!.toMap(),
    if (owner != null) "owner": owner!.toMap(),
  };
}
