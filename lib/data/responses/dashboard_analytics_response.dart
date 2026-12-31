part of "../data.dart";

class URecentUserItem {
  final String id;
  final String displayName;
  final String? userName;
  final String? phoneNumber;
  final DateTime createdAt;

  URecentUserItem({
    required this.id,
    required this.displayName,
    required this.createdAt,
    this.userName,
    this.phoneNumber,
  });

  factory URecentUserItem.fromMap(Map<String, dynamic> json) => URecentUserItem(
    id: json["id"] as String,
    displayName: json["displayName"] ?? "",
    userName: json["userName"],
    phoneNumber: json["phoneNumber"],
    createdAt: DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toMap() => <String, dynamic>{
    "id": id,
    "displayName": displayName,
    "userName": userName,
    "phoneNumber": phoneNumber,
    "createdAt": createdAt.toIso8601String(),
  };

  String toJson() => json.encode(toMap());

  factory URecentUserItem.fromJson(String str) => URecentUserItem.fromMap(json.decode(str));
}

/// Every app at a glance.
class UOverviewResponse {
  const UOverviewResponse({
    required this.fromDate,
    required this.toDate,
    required this.users,
    required this.newUsers,
    required this.previousNewUsers,
    required this.activeUsers,
    required this.requests,
    required this.serverErrors,
    required this.income,
    required this.apps,
    required this.daily,
    required this.waiting,
  });

  factory UOverviewResponse.fromMap(Map<String, dynamic> json) => UOverviewResponse(
    fromDate: DateTime.parse(json["fromDate"]),
    toDate: DateTime.parse(json["toDate"]),
    users: json["users"],
    newUsers: json["newUsers"],
    previousNewUsers: json["previousNewUsers"],
    activeUsers: json["activeUsers"],
    requests: json["requests"],
    serverErrors: json["serverErrors"],
    income: <UOverviewMoney>[for (final dynamic x in json["income"]) UOverviewMoney.fromMap(x)],
    apps: <UOverviewApp>[for (final dynamic x in json["apps"]) UOverviewApp.fromMap(x)],
    daily: <UOverviewDay>[for (final dynamic x in json["daily"]) UOverviewDay.fromMap(x)],
    waiting: <UOverviewTask>[for (final dynamic x in json["waiting"]) UOverviewTask.fromMap(x)],
  );

  final DateTime fromDate;
  final DateTime toDate;
  final int users;
  final int newUsers;
  final int previousNewUsers;
  final int activeUsers;
  final int requests;
  final int serverErrors;
  final List<UOverviewMoney> income;
  final List<UOverviewApp> apps;
  final List<UOverviewDay> daily;
  final List<UOverviewTask> waiting;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "fromDate": fromDate.toIso8601String(),
    "toDate": toDate.toIso8601String(),
    "users": users,
    "newUsers": newUsers,
    "previousNewUsers": previousNewUsers,
    "activeUsers": activeUsers,
    "requests": requests,
    "serverErrors": serverErrors,
    "income": <dynamic>[for (final UOverviewMoney x in income) x.toMap()],
    "apps": <dynamic>[for (final UOverviewApp x in apps) x.toMap()],
    "daily": <dynamic>[for (final UOverviewDay x in daily) x.toMap()],
    "waiting": <dynamic>[for (final UOverviewTask x in waiting) x.toMap()],
  };
}

/// What the platform earned in one currency; `amount` is less the refunds.
class UOverviewMoney {
  const UOverviewMoney({
    required this.currency,
    required this.amount,
    required this.previousAmount,
    required this.subscriptions,
    required this.fees,
    required this.refunds,
  });

  factory UOverviewMoney.fromMap(Map<String, dynamic> json) => UOverviewMoney(
    currency: TagCurrency.values.fromNumericIdOrThrow(json["currency"]),
    amount: (json["amount"] as num).toDouble(),
    previousAmount: (json["previousAmount"] as num).toDouble(),
    subscriptions: (json["subscriptions"] as num).toDouble(),
    fees: (json["fees"] as num).toDouble(),
    refunds: (json["refunds"] as num).toDouble(),
  );

  final TagCurrency currency;
  final double amount;
  final double previousAmount;
  final double subscriptions;
  final double fees;
  final double refunds;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "currency": currency.number,
    "amount": amount,
    "previousAmount": previousAmount,
    "subscriptions": subscriptions,
    "fees": fees,
    "refunds": refunds,
  };
}

/// One app; `app` is null for an income that belongs to no single app.
class UOverviewApp {
  const UOverviewApp({
    required this.users,
    required this.newUsers,
    required this.activeUsers,
    required this.subscribers,
    required this.income,
    this.app,
  });

  factory UOverviewApp.fromMap(Map<String, dynamic> json) => UOverviewApp(
    app: json["app"] == null ? null : TagApp.values.fromNumericIdOrThrow(json["app"]),
    users: json["users"],
    newUsers: json["newUsers"],
    activeUsers: json["activeUsers"],
    subscribers: json["subscribers"],
    income: <USubscriptionMoney>[for (final dynamic x in json["income"]) USubscriptionMoney.fromMap(x)],
  );

  final TagApp? app;
  final int users;
  final int newUsers;
  final int activeUsers;
  final int subscribers;
  final List<USubscriptionMoney> income;

  Map<String, dynamic> toMap() => <String, dynamic>{
    if (app != null) "app": app!.number,
    "users": users,
    "newUsers": newUsers,
    "activeUsers": activeUsers,
    "subscribers": subscribers,
    "income": <dynamic>[for (final USubscriptionMoney x in income) x.toMap()],
  };
}

class UOverviewDay {
  const UOverviewDay({
    required this.date,
    required this.newUsers,
    required this.income,
  });

  factory UOverviewDay.fromMap(Map<String, dynamic> json) => UOverviewDay(
    date: DateTime.parse(json["date"]),
    newUsers: json["newUsers"],
    income: <USubscriptionMoney>[for (final dynamic x in json["income"]) USubscriptionMoney.fromMap(x)],
  );

  final DateTime date;
  final int newUsers;
  final List<USubscriptionMoney> income;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "date": date.toIso8601String(),
    "newUsers": newUsers,
    "income": <dynamic>[for (final USubscriptionMoney x in income) x.toMap()],
  };
}

class UOverviewTask {
  const UOverviewTask({
    required this.kind,
    required this.count,
  });

  factory UOverviewTask.fromMap(Map<String, dynamic> json) => UOverviewTask(
    kind: TagOverviewTask.values.fromNumericIdOrThrow(json["kind"]),
    count: json["count"],
  );

  final TagOverviewTask kind;
  final int count;

  Map<String, dynamic> toMap() => <String, dynamic>{
    "kind": kind.number,
    "count": count,
  };
}
