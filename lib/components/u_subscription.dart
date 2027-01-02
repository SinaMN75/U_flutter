import "package:u/utilities.dart";

/// Buys plans the same way in every app: the price with its discount and what the old plan gives back, then the wallet, the card, or both.
abstract final class USubscriptions {
  /// A purchase that never ends is a term of this many months.
  static const int foreverMonths = 1200;

  /// What a period is called: «monthly», «yearly», «forever», or its number of months.
  static String periodName(int months) => switch (months) {
    1 => U.s.everyMonth,
    3 => U.s.everyThreeMonths,
    6 => U.s.everySixMonths,
    12 => U.s.everyYear,
    >= foreverMonths => U.s.forever,
    _ => U.s.monthsCount(months),
  };

  /// The plans [app] offers, in order: the free level first, then the ones to buy, with the periods that are sold now. [personal] keeps only the plans a person holds, or only the ones of a business.
  static Future<List<USubscriptionPlanResponse>?> plans(TagApp app, {bool? personal, TagModule? module}) async {
    final List<USubscriptionPlanResponse>? list = await _read(app, personal: personal, module: module);
    list?.removeWhere((USubscriptionPlanResponse p) {
      final bool wasSold = p.prices.isNotEmpty;
      p.prices.removeWhere((UPlanPrice x) => x.hidden);
      return wasSold && p.prices.isEmpty;
    });
    return list;
  }

  /// The same with the periods that are not sold any more, which someone may still hold.
  static Future<List<USubscriptionPlanResponse>?> _read(TagApp app, {bool? personal, TagModule? module}) async {
    final List<USubscriptionPlanResponse>? all = (await UServices.organization.readPlans(
      p: USubscriptionPlanReadParams(app: app, module: module?.number, automotive: app == TagApp.rydeMe ? true : null),
    )).$1?.result;
    if (all == null) return null;
    final List<USubscriptionPlanResponse> list = all
        .where((USubscriptionPlanResponse p) => p.isDefault || p.prices.isNotEmpty || p.tags.contains(TagSubscriptionPlan.free.number))
        .where((USubscriptionPlanResponse p) => personal == null || p.isDefault || p.tags.contains(TagSubscriptionPlan.personal.number) == personal)
        .toList();
    return list..sort((USubscriptionPlanResponse a, USubscriptionPlanResponse b) => a.order.compareTo(b.order));
  }

  static UPlanPrice? priceOf(USubscriptionPlanResponse p, int months, {TagCurrency? currency}) =>
      p.prices.where((UPlanPrice x) => x.months == months && (currency == null || (x.currency ?? U.appCurrency) == currency)).firstOrNull;

  /// [v] of a plan as text, in its own currency.
  static String money(double v, TagCurrency? currency) => UFormat.money(UFormat.toMinor(v, currency ?? U.appCurrency), currency ?? U.appCurrency);

  static double balanceIn(List<UWalletResponse>? wallets, TagCurrency? currency) =>
      (wallets ?? <UWalletResponse>[]).where((UWalletResponse w) => w.currency == (currency ?? U.appCurrency)).firstOrNull?.balance ?? 0;

  /// Buys the plan and pays what it costs; null when it is on, or the reason it is not. The card pays only what the wallet does not cover when [fromWallet].
  /// [pay] is the app's own payment step for what is left; without it the card gateway opens.
  /// The server refuses when the price went above [seenPrice] meanwhile.
  /// The edition of an app store pays in that store instead, and only a personal plan.
  static Future<String?> buy({
    required USubscriptionPlanResponse plan,
    required int months,
    required bool fromWallet,
    String? organizationId,
    TagCurrency? currency,
    String? discountCode,
    double? seenPrice,
    bool trial = false,
    bool autoRenew = false,
    bool afterCurrent = false,
    Future<bool> Function(USubscriptionBuyResponse order)? pay,
  }) async {
    if (!TagAppEdition.current.paysByGateway) return _buyInStore(plan, months, currency);
    final (UResponse<USubscriptionBuyResponse>? ok, UEmptyResponse? error, String? exception) = await UServices.organization.buySubscription(
      p: USubscriptionBuyParams(
        planId: plan.id,
        months: months,
        trial: trial,
        fromWallet: fromWallet,
        organizationId: organizationId,
        currency: currency,
        autoRenew: autoRenew,
        afterCurrent: afterCurrent,
        discountCode: discountCode.nullIfEmpty(),
        seenPrice: seenPrice,
      ),
    );
    final USubscriptionBuyResponse? r = ok?.result;
    if (r == null) return error?.message.nullIfEmpty() ?? exception.nullIfEmpty() ?? U.s.somethingWentWrong;
    if (r.active || r.payable <= 0) return null;
    if (pay != null) return await pay(r) ? null : U.s.paymentFailed;
    double card = r.payable;
    if (fromWallet) {
      final double balance = balanceIn((await UServices.wallet.read(p: UWalletReadParams(userId: U.user.id))).$1?.result, currency);
      if (balance > 0 && balance < r.payable) card = r.payable - balance;
    }
    final bool paid = await UIpgFlow.pay(p: UIpgPayParams(amount: card, tag: TagTxn.subscription, invoiceId: r.subscriptionId, currency: currency));
    return paid ? null : U.s.paymentFailed;
  }

  static Future<String?> _buyInStore(USubscriptionPlanResponse plan, int months, TagCurrency? currency) async {
    final UPlanPrice? price = priceOf(plan, months, currency: currency);
    if (!UStoreBilling.isSupported || price == null) return U.s.buyingInThisVersionIsNotReadyYet;
    try {
      final UStorePurchase? purchase = await UStoreBilling.buy(price);
      if (purchase == null) return U.s.paymentFailed;
      return await _confirm(plan, price, purchase);
    } on PlatformException catch (error) {
      if (error.code != "owned") return UStoreBilling.messageOf(error);
      final int restored = await restore(plan.apps.first);
      return restored > 0 ? null : U.s.paymentFailed;
    }
  }

  /// Tells the server about a purchase of the store; null when its plan is on, or the reason it is not. The store keeps the purchase, so it can be told again.
  static Future<String?> _confirm(USubscriptionPlanResponse plan, UPlanPrice price, UStorePurchase purchase) async {
    final (UResponse<USubscriptionBuyResponse>? ok, UEmptyResponse? error, String? exception) = await UServices.organization.buySubscription(
      p: USubscriptionBuyParams(planId: plan.id, months: price.months, currency: price.currency, store: UStoreBilling.payment, purchaseToken: purchase.token),
    );
    if (ok?.result?.active ?? false) {
      await _consume(price, purchase);
      return null;
    }
    return error?.message.nullIfEmpty() ?? exception.nullIfEmpty() ?? U.s.somethingWentWrong;
  }

  /// A failure here takes nothing from the person; it is tried again with the next [restore].
  static Future<void> _consume(UPlanPrice price, UStorePurchase purchase) async {
    try {
      await UStoreBilling.consume(price, purchase);
    } on PlatformException catch (error) {
      debugPrint("The purchase could not be made ready to buy again: ${error.code} ${error.message}");
    }
  }

  /// Gives the signed-in user what they own in the app store of this edition, like after a new phone or a lost connection while buying. Returns how many plans are on.
  static Future<int> restore(TagApp app) async {
    if (!UStoreBilling.isSupported) return 0;
    int restored = 0;
    try {
      final List<UStorePurchase> purchases = await UStoreBilling.purchases();
      if (purchases.isEmpty) return 0;
      for (final USubscriptionPlanResponse plan in await _read(app, personal: true) ?? <USubscriptionPlanResponse>[]) {
        for (final UPlanPrice price in plan.prices) {
          for (final UStorePurchase purchase in purchases.where((UStorePurchase item) => item.productId == price.productId)) {
            if (UStoreBilling.isOver(price, purchase)) {
              await _consume(price, purchase);
            } else if (await _confirm(plan, price, purchase) == null) {
              restored++;
            }
          }
        }
      }
    } on PlatformException catch (error) {
      debugPrint("The purchases of the store could not be read: ${error.code} ${error.message}");
    }
    return restored;
  }
}

/// One purchase of a plan, from picking it to paying. Every app shows the price the server gives and pays the same way; the page draws it.
class UPlanPurchase {
  UPlanPurchase({this.organizationId, this.onQuoted, bool autoRenew = false}) : autoRenew = autoRenew.obs;

  /// The business that holds the plan; empty for a personal plan.
  String? organizationId;
  final VoidCallback? onQuoted;

  final URxn<USubscriptionPlanResponse> plan = URxn<USubscriptionPlanResponse>();
  final URxn<USubscriptionQuoteResponse> quote = URxn<USubscriptionQuoteResponse>();
  final URxInt months = 1.obs;
  final URxBool autoRenew;

  /// Starts when the plans it replaces end, instead of now.
  final URxBool afterCurrent = false.obs;
  final URxBool pricing = false.obs;
  final URxString error = "".obs;
  final TextEditingController codeController = TextEditingController();
  final URxString codeError = "".obs;
  final URxBool codeApplied = false.obs;
  TagCurrency? currency;
  bool trial = false;
  String? _code;
  int _asked = 0;

  bool get canRenewItself => quote.value != null && !quote.value!.trial && quote.value!.months > 0 && quote.value!.months < 1200;

  /// Whether there is a running plan this one could wait for.
  bool get canWait => afterCurrent.value || (quote.value?.replaces.isNotEmpty ?? false);

  Future<String?> pick(USubscriptionPlanResponse p, {int? months, TagCurrency? currency, bool trial = false}) {
    if (plan.value?.id != p.id) {
      afterCurrent(false);
      quote(null);
    }
    plan(p);
    if (months != null) this.months(months);
    this.currency = currency;
    this.trial = trial;
    return price();
  }

  /// Checks the typed discount code. A refused one says why and does not stay on the price.
  Future<void> applyCode() async {
    final String typed = codeController.text.trim();
    if (typed.isEmpty && _code == null || pricing.value) return;
    _code = typed.nullIfEmpty();
    codeError("");
    codeApplied(false);
    final String? refused = await price();
    if (refused == null) {
      codeApplied(_code != null);
      return;
    }
    _code = null;
    codeError(refused);
    await price();
  }

  Future<String?> setAfterCurrent({required bool on}) {
    afterCurrent(on);
    return price();
  }

  Future<String?> price() async {
    final USubscriptionPlanResponse? p = plan.value;
    if (p == null) return null;
    final int asked = ++_asked;
    pricing(true);
    final (UResponse<USubscriptionQuoteResponse>? ok, UEmptyResponse? e, String? x) = await UServices.organization.quoteSubscription(
      p: USubscriptionQuoteParams(planId: p.id, months: months.value, trial: trial, organizationId: organizationId, currency: currency, discountCode: _code, afterCurrent: afterCurrent.value),
    );
    // A slower answer of an earlier choice must not replace the price of this one.
    if (asked != _asked) return null;
    // A refused code keeps the price it had.
    if (ok != null) quote(ok.result);
    error(ok == null ? e?.message.nullIfEmpty() ?? x.nullIfEmpty() ?? U.s.somethingWentWrong : "");
    pricing(false);
    onQuoted?.call();
    return error.value.nullIfEmpty();
  }

  /// Buys and pays; null when the plan is on, or the reason it is not.
  Future<String?> buy({required bool fromWallet, Future<bool> Function(USubscriptionBuyResponse order)? pay}) => USubscriptions.buy(
    plan: plan.value!,
    months: months.value,
    fromWallet: fromWallet,
    organizationId: organizationId,
    currency: currency,
    discountCode: _code,
    seenPrice: quote.value?.price,
    trial: trial,
    autoRenew: autoRenew.value && canRenewItself,
    afterCurrent: afterCurrent.value,
    pay: pay,
  );

  void dispose() {
    plan.dispose();
    quote.dispose();
    months.dispose();
    autoRenew.dispose();
    afterCurrent.dispose();
    pricing.dispose();
    error.dispose();
    codeController.dispose();
    codeError.dispose();
    codeApplied.dispose();
  }
}

/// The choices of a purchase: a discount code, waiting for the current plan to end, and renewing by itself.
class UPlanOptions extends StatelessWidget {
  const UPlanOptions({required this.purchase, super.key});

  final UPlanPurchase purchase;

  @override
  Widget build(BuildContext context) => UObx(() {
    final USubscriptionQuoteResponse? q = purchase.quote.value;
    return UColumn(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: <Widget>[
        if (q == null || !q.trial) ...<Widget>[
          URow(
            spacing: 8,
            children: <Widget>[
              Expanded(child: UTextField(controller: purchase.codeController, labelText: U.s.discountCode, onFieldSubmitted: (_) => purchase.applyCode())),
              UButton(title: U.s.apply, type: UButtonType.outlined, isLoading: purchase.pricing.value, onTap: purchase.applyCode),
            ],
          ),
          if (purchase.codeError.value.isNotEmpty)
            UTextBodySmall(purchase.codeError.value, color: Theme.of(context).colorScheme.error, maxLines: 3)
          else if (purchase.codeApplied.value)
            UTextBodySmall(U.s.theDiscountIsApplied, color: Theme.of(context).colorScheme.primary, maxLines: 2),
        ],
        if (q != null && q.afterCurrent && !purchase.afterCurrent.value)
          UTextBodySmall(U.s.itStartsWhenYourCurrentPlanEnds, color: Theme.of(context).colorScheme.primary, maxLines: 3)
        else if (purchase.canWait)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: purchase.afterCurrent.value,
            onChanged: (bool on) => purchase.setAfterCurrent(on: on),
            title: UTextBodyLarge(U.s.startAfterMyCurrentPlan, maxLines: 2),
            subtitle: UTextBodySmall(U.s.otherwiseItStartsNowAndTheRemainingDaysAreDeductedFromThePrice, maxLines: 3),
          ),
        if (purchase.canRenewItself)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: purchase.autoRenew.value,
            onChanged: purchase.autoRenew.call,
            title: UTextBodyLarge(U.s.renewAutomatically, maxLines: 2),
            subtitle: UTextBodySmall(U.s.thePriceIsTakenFromYourWalletWhenThePlanEnds, maxLines: 3),
          ),
      ],
    );
  });
}

/// The lines of the price of [quote], ready for any bill: the price before the discount, the discount, and what is left of the old plan.
extension UPlanQuoteLines on USubscriptionQuoteResponse {
  /// [money] and [date] write an amount and a day the way the app does.
  List<(String, String)> lines({String Function(double v)? money, String Function(DateTime d)? date}) {
    String amount(double v) => money?.call(v) ?? USubscriptions.money(v, currency);
    String day(DateTime d) => date?.call(d) ?? UFormat.date(d);
    return <(String, String)>[
      if (listPrice != null && listPrice! > price || credit > 0) (U.s.price, amount(listPrice ?? price)),
      if (listPrice != null && listPrice! > price)
        (discountPercent == null ? U.s.discount : U.s.discountPercent(UFormat.number(discountPercent!)), UFormat.signed(amount(listPrice! - price), plus: false)),
      if (credit > 0) (U.s.creditFromYourCurrentPlan, UFormat.signed(amount(credit), plus: false)),
      if (startsAt != null && startsAt!.isAfter(DateTime.now().add(const Duration(hours: 1)))) (U.s.startsOn, day(startsAt!)),
      if (expiresAt != null && months < 1200) (U.s.endsOn, day(expiresAt!)),
    ];
  }
}

/// How much of each limit of the plan is used: a bar for each, red when it is full.
class UPlanUsageList extends StatelessWidget {
  const UPlanUsageList({required this.usage, super.key, this.kinds, this.onUpgrade});

  final List<UPlanUsage> usage;

  /// Only these, in this order; every one when null.
  final List<TagPlanLimit>? kinds;
  final VoidCallback? onUpgrade;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<(TagPlanLimit, UPlanUsage)> rows = <(TagPlanLimit, UPlanUsage)>[
      for (final TagPlanLimit k in kinds ?? TagPlanLimit.values)
        for (final UPlanUsage u in usage.where((UPlanUsage u) => u.kind == k.number && k != TagPlanLimit.photosPerListing)) (k, u),
    ];
    return UColumn(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: <Widget>[
        for (final (TagPlanLimit k, UPlanUsage u) in rows)
          Semantics(
            label: "${k.label}: ${_text(u)}",
            excludeSemantics: true,
            child: UColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 6,
              children: <Widget>[
                URow(
                  spacing: 8,
                  children: <Widget>[
                    Expanded(child: UTextBodyMedium(k.label, maxLines: 2)),
                    UTextBodyMedium(_text(u), fontWeight: FontWeight.w700, color: u.isFull ? scheme.error : scheme.onSurface),
                  ],
                ),
                if (u.max != null)
                  LinearProgressIndicator(
                    value: u.max == 0 ? (u.used > 0 ? 1 : 0) : (u.used / u.max!).clamp(0, 1).toDouble(),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                    color: u.isFull ? scheme.error : scheme.primary,
                    backgroundColor: scheme.outlineVariant.withValues(alpha: 0.5),
                  ),
              ],
            ),
          ),
        if (onUpgrade != null && rows.any(((TagPlanLimit, UPlanUsage) r) => r.$2.isFull && r.$2.max != 0))
          URow(
            spacing: 8,
            children: <Widget>[
              Expanded(child: UTextBodySmall(U.s.yourPlanAllowsNoMoreChooseABiggerOne, color: scheme.error, maxLines: 3)),
              UButton(title: U.s.upgrade, size: UButtonSize.small, onTap: onUpgrade),
            ],
          ),
      ],
    );
  }

  String _text(UPlanUsage u) => u.max == null ? "${UFormat.number(u.used)} · ${U.s.unlimited}" : U.s.usedOfMax(UFormat.number(u.used), UFormat.number(u.max!));
}
