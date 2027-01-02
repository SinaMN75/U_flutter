import "package:u/utilities.dart";

/// A period of a plan that a person can pick on the price page of an app.
class UFullVersionChoice {
  UFullVersionChoice({required this.plan, required this.price, this.storePrice});

  final USubscriptionPlanResponse plan;
  final UPlanPrice price;

  /// What the app store of this edition asks; it wants its own price to be shown, and our promotions are not in it.
  final String? storePrice;

  UPlanOffer? get offer => storePrice == null ? plan.offerOf(price.months, currency: price.currency ?? U.appCurrency) : null;

  double get amount => offer?.price ?? price.price;
}

/// The price page of an app with a full version: what the panel sells for it now, a promotion, a discount code, and buying. Nothing about the periods or the prices is written in the app.
class UFullVersion extends UBaseController {
  UFullVersion({required this.app, required this.isGuest, required this.isFull, required this.signIn, required this.refresh, this.currency = TagCurrency.iranianRial});

  final TagApp app;
  final TagCurrency currency;
  final bool Function() isGuest;
  final bool Function() isFull;

  /// Opens the sign-in page of the app; whether the person signed in.
  final Future<bool> Function() signIn;

  /// Reads again whether the person has the full version.
  final Future<void> Function() refresh;

  List<UFullVersionChoice> choices = <UFullVersionChoice>[];
  final URxn<UFullVersionChoice> chosen = URxn<UFullVersionChoice>();
  final URxBool fromWallet = false.obs;
  final URxDouble balance = 0.0.obs;

  /// The purchase of this visit was paid.
  final URxBool bought = false.obs;

  /// Why the prices could not be loaded.
  String problem = "";

  final TextEditingController codeController = TextEditingController();
  final URxBool isCodeOpen = false.obs;
  final URxString codeError = "".obs;

  /// The price of the chosen period with the code; empty without a code that fits.
  final URxn<USubscriptionQuoteResponse> withCode = URxn<USubscriptionQuoteResponse>();

  Future<void> init() async {
    state.loading();
    problem = U.s.pricesCouldNotBeLoaded;
    if (!await _readChoices()) return setError();
    state.loaded();
    await _readBalance();
  }

  Future<bool> _readChoices() async {
    final List<USubscriptionPlanResponse>? plans = await USubscriptions.plans(app, personal: true);
    final List<(USubscriptionPlanResponse, UPlanPrice)> sold = <(USubscriptionPlanResponse, UPlanPrice)>[
      for (final USubscriptionPlanResponse plan in plans ?? <USubscriptionPlanResponse>[])
        for (final UPlanPrice price in plan.prices.reversed)
          if ((price.currency ?? U.appCurrency) == currency) (plan, price),
    ];
    Map<String, String>? storePrices;
    if (UStoreBilling.isSupported) {
      try {
        storePrices = await UStoreBilling.prices(<UPlanPrice>[for (final (USubscriptionPlanResponse, UPlanPrice) x in sold) x.$2]);
      } on PlatformException catch (error) {
        if (error.code == "notInstalled") problem = UStoreBilling.messageOf(error);
        return false;
      }
    }
    final List<UFullVersionChoice> found = <UFullVersionChoice>[
      for (final (USubscriptionPlanResponse plan, UPlanPrice price) in sold)
        // A store sells only the products that were made in its panel.
        if (storePrices == null || storePrices.containsKey(price.productId)) UFullVersionChoice(plan: plan, price: price, storePrice: storePrices?[price.productId]),
    ];
    if (found.isEmpty) return false;
    final UFullVersionChoice? before = chosen.value;
    choices = found;
    chosen(
      found.where((UFullVersionChoice x) => x.plan.id == before?.plan.id && x.price.months == before?.price.months).firstOrNull ??
          found.where((UFullVersionChoice x) => x.price.featured).firstOrNull ??
          found.first,
    );
    return true;
  }

  Future<void> _readBalance() async {
    if (isGuest()) return;
    balance(USubscriptions.balanceIn((await UServices.wallet.read(p: UWalletReadParams(userId: U.user.id))).$1?.result, currency));
  }

  bool get hasSeveralPlans => choices.any((UFullVersionChoice x) => x.plan.id != choices.first.plan.id);

  double amountOf(UFullVersionChoice x) => x == chosen.value ? withCode.value?.price ?? x.amount : x.amount;

  String priceText(UFullVersionChoice x) => x.storePrice ?? USubscriptions.money(amountOf(x), currency);

  /// The price before the promotion or the code; null when nothing makes it cheaper.
  String? oldPriceText(UFullVersionChoice x) => x.storePrice == null && amountOf(x) < x.price.price ? USubscriptions.money(x.price.price, currency) : null;

  /// How much this period costs less than as many single months.
  int savingOf(UFullVersionChoice x) {
    final UFullVersionChoice? month = choices.where((UFullVersionChoice y) => y.plan.id == x.plan.id && y.price.months == 1).firstOrNull;
    if (month == null || month.price.price == 0 || x.price.months <= 1 || x.price.months >= USubscriptions.foreverMonths) return 0;
    return ((1 - x.price.price / (month.price.price * x.price.months)) * 100).round();
  }

  Future<void> pick(UFullVersionChoice x) async {
    if (working.value) return;
    chosen(x);
    if (withCode.value != null || codeError.value.isNotEmpty) await applyCode();
  }

  /// Checks the typed code for the chosen period.
  Future<void> applyCode() async {
    final String code = codeController.text.trim();
    withCode(null);
    codeError("");
    if (code.isEmpty || working.value || !await _signIn()) return;
    final UFullVersionChoice choice = chosen.value!;
    working(true);
    final (UResponse<USubscriptionQuoteResponse>? ok, UEmptyResponse? error, String? exception) = await UServices.organization.quoteSubscription(
      p: USubscriptionQuoteParams(planId: choice.plan.id, months: choice.price.months, currency: currency, discountCode: code),
    );
    working(false);
    withCode(ok?.result);
    if (ok == null) codeError(error?.message.nullIfEmpty() ?? exception.nullIfEmpty() ?? U.s.somethingWentWrong);
  }

  Future<void> buy() async {
    if (working.value) return;
    final UFullVersionChoice choice = chosen.value!;
    final double seen = amountOf(choice);
    if (!await _signIn() || isFull()) return;
    working(true);
    final String? error = await USubscriptions.buy(
      plan: choice.plan,
      months: choice.price.months,
      fromWallet: fromWallet.value,
      currency: currency,
      discountCode: withCode.value == null ? null : codeController.text.trim(),
      seenPrice: seen,
    );
    await refresh();
    if (error != null) {
      // The price may be what changed.
      await _readChoices();
      withCode(null);
      state.refresh();
      UToast.error(message: error);
    } else {
      bought(true);
    }
    working(false);
  }

  Future<bool> _signIn() async {
    if (!isGuest()) return true;
    UToast.info(message: U.s.signInFirstSoYourPurchaseStaysYoursOnEveryDevice);
    if (!await signIn()) return false;
    await _readBalance();
    return true;
  }

  Future<void> restore() async {
    if (working.value || !await _signIn()) return;
    working(true);
    await refresh();
    working(false);
    if (!isFull()) UToast.info(message: U.s.noEarlierPurchaseWasFound);
  }

  @override
  void dispose() {
    chosen.dispose();
    fromWallet.dispose();
    balance.dispose();
    bought.dispose();
    codeController.dispose();
    isCodeOpen.dispose();
    codeError.dispose();
    withCode.dispose();
    super.dispose();
  }
}

/// The periods with their prices, the discount code, and the wallet. The page puts [UFullVersionButton] where it wants it.
class UFullVersionPrices extends StatelessWidget {
  const UFullVersionPrices(this.c, {super.key});

  final UFullVersion c;

  @override
  Widget build(BuildContext context) => UObx(() {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    if (c.state.isError()) {
      return UEmptyState(
        title: c.problem,
        icon: Icons.wifi_off_rounded,
        action: TextButton(onPressed: c.init, child: UTextLabelMedium(U.s.retry, color: scheme.secondary)),
      );
    }
    if (!c.state.isLoaded()) return const Center(child: UProgressCircular()).pAll(24);
    final bool inStore = UStoreBilling.isSupported;
    return UColumn(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final UFullVersionChoice x in c.choices)
          UPriceChoice(
            title: c.hasSeveralPlans ? "${x.plan.title} · ${USubscriptions.periodName(x.price.months)}" : USubscriptions.periodName(x.price.months),
            text: _text(x),
            price: c.priceText(x),
            oldPrice: c.oldPriceText(x),
            sale: _sale(x),
            badge: x.price.featured && c.choices.length > 1 ? U.s.ourSuggestion : null,
            isChosen: c.chosen.value == x,
            onTap: () => c.pick(x),
          ),
        if (TagAppEdition.current.paysByGateway) ..._code(scheme),
        if (inStore) ...<Widget>[
          const SizedBox(height: 6),
          UTextBodySmall(
            UStoreBilling.renews ? U.s.theMonthlyAndYearlyPlansRenewByThemselvesYouCanTurnItOffInBazaar : U.s.theMonthlyAndYearlyPlansDoNotRenewByThemselvesBuyAgainWhenTheyEnd,
            color: scheme.onSurfaceVariant,
            maxLines: 4,
          ),
          TextButton(onPressed: c.restore, child: UTextLabelMedium(U.s.restoreMyPurchases, color: scheme.secondary)),
        ],
        if (TagAppEdition.current.paysByGateway && !c.isGuest())
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: UTextTitleSmall(U.s.payFromTheWallet, maxLines: 2),
            subtitle: UTextBodySmall("${U.s.walletBalance}: ${USubscriptions.money(c.balance.value, c.currency)}", color: scheme.onSurfaceVariant, maxLines: 2),
            value: c.fromWallet.value,
            onChanged: c.fromWallet.call,
          ),
      ],
    );
  });

  String _text(UFullVersionChoice x) {
    if (x.price.months >= USubscriptions.foreverMonths) return U.s.payOnceKeepItForever;
    final int saving = c.savingOf(x);
    if (saving > 0) return U.s.cheaperThanMonthly(UFormat.number(saving));
    return UStoreBilling.isSupported && UStoreBilling.renews ? U.s.renewsByItself : U.s.doesNotRenewByItself;
  }

  /// Like «Nowruz sale · 40% off · until 5 April».
  String? _sale(UFullVersionChoice x) {
    if (c.oldPriceText(x) == null) return null;
    final String percent = U.s.discountPercent(UFormat.number(((1 - c.amountOf(x) / x.price.price) * 100).round()));
    if (x == c.chosen.value && c.withCode.value != null) return percent;
    final DateTime? end = x.offer?.endsAt?.toLocal();
    return <String>[?x.offer?.title.nullIfEmpty(), percent, if (end != null) U.s.untilTheDay(_day(end))].join(" · ");
  }

  /// In the calendar of the language: Jalali in Persian.
  String _day(DateTime d) {
    if (UApp.locale() != "fa") return UFormat.dayMonth(d);
    final UJalali jalali = d.toJalali();
    return UFormat.digits("${jalali.day} ${jalali.formatter.mN}");
  }

  List<Widget> _code(ColorScheme scheme) => <Widget>[
    if (!c.isCodeOpen.value)
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton(onPressed: () => c.isCodeOpen(true), child: UTextLabelMedium(U.s.iHaveADiscountCode, color: scheme.secondary)),
      )
    else ...<Widget>[
      URow(
        spacing: 8,
        children: <Widget>[
          Expanded(child: UTextField(controller: c.codeController, labelText: U.s.discountCode, onFieldSubmitted: (_) => c.applyCode())),
          TextButton(onPressed: c.working.value ? null : c.applyCode, child: UTextLabelLarge(U.s.apply, color: scheme.secondary)),
        ],
      ),
      if (c.codeError.value.isNotEmpty)
        UTextBodySmall(c.codeError.value, color: scheme.error, maxLines: 3).pOnly(top: 4)
      else if (c.withCode.value != null)
        UTextBodySmall(U.s.theDiscountIsApplied, color: scheme.secondary, maxLines: 2).pOnly(top: 4),
      const SizedBox(height: 8),
    ],
  ];
}

/// Buys what is chosen in [UFullVersionPrices].
class UFullVersionButton extends StatelessWidget {
  const UFullVersionButton(this.c, {super.key});

  final UFullVersion c;

  @override
  Widget build(BuildContext context) => UObx(() {
    final UFullVersionChoice? choice = c.chosen.value;
    if (!c.state.isLoaded() || choice == null) return const SizedBox.shrink();
    final String text = !TagAppEdition.current.paysByGateway
        ? U.s.buy
        : c.amountOf(choice) <= 0
        ? U.s.getItForFree
        : c.fromWallet.value
        ? U.s.payFromTheWallet
        : U.s.payByBankCard;
    return FilledButton(
      onPressed: c.working.value ? null : c.buy,
      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(58)),
      child: c.working.value ? const UProgressCircular() : UTextLabelLarge(text, color: Theme.of(context).colorScheme.onPrimary),
    );
  });
}

/// One period with its price, and what it cost before a sale.
class UPriceChoice extends StatelessWidget {
  const UPriceChoice({required this.title, required this.text, required this.price, required this.isChosen, required this.onTap, super.key, this.oldPrice, this.sale, this.badge});

  final String title;
  final String text;
  final String price;
  final String? oldPrice;
  final String? sale;
  final String? badge;
  final bool isChosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: isChosen,
      button: true,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: isChosen ? scheme.secondary : scheme.outline, width: isChosen ? 2 : 1),
        ),
        child: InkWell(
          onTap: onTap,
          child: UColumn(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 4,
            children: <Widget>[
              URow(
                spacing: 8,
                children: <Widget>[
                  Expanded(child: UTextTitleSmall(title, maxLines: 2)),
                  if (badge != null)
                    UContainer(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      radius: 20,
                      color: scheme.secondary.withValues(alpha: 0.14),
                      child: UTextLabelSmall(badge!, color: scheme.secondary),
                    ),
                ],
              ),
              URow(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Expanded(child: UTextBodySmall(text, color: scheme.onSurfaceVariant, maxLines: 2)),
                  UColumn(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      if (oldPrice != null) UTextBodySmall(oldPrice!, color: scheme.onSurfaceVariant, decoration: TextDecoration.lineThrough),
                      UTextTitleSmall(price, fontWeight: FontWeight.w800),
                    ],
                  ),
                ],
              ),
              if (sale != null) UTextLabelSmall(sale!, color: scheme.secondary, maxLines: 2),
            ],
          ).pAll(16),
        ),
      ),
    ).pOnly(bottom: 10);
  }
}
