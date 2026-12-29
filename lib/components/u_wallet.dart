import "package:u/utilities.dart";

/// The wallet of the account, the same in every app: the balance in each currency, topping up, and every movement with the app it was made in.
/// `UWalletView(onTopUp: UWalletView.topUpTomans)`
class UWalletView extends StatefulWidget {
  const UWalletView({super.key, this.onTopUp, this.gradient, this.onCard, this.radius = 20, this.padding = const EdgeInsets.all(16), this.maxWidth = 760});

  /// Tops the wallet up; true when it was paid. The button is hidden without it.
  final Future<bool> Function()? onTopUp;

  /// The look of the balance card; the primary color when empty.
  final Gradient? gradient;
  final Color? onCard;
  final double radius;
  final EdgeInsets padding;
  final double maxWidth;

  /// Asks for an amount in tomans and pays it by card.
  static Future<bool> topUpTomans() async {
    final String? value = await UNavigator.inputDialog(title: U.s.topUpWallet, hint: "${U.s.amount} (${U.s.toman})", keyboardType: TextInputType.number, lines: 1);
    if (value == null || value.trim().isEmpty) return false;
    final double toman = double.tryParse(value.toLatinNumber().replaceAll(RegExp("[,٬]"), "").trim()) ?? 0;
    if (toman < 1000 || toman > 50000000) {
      UToast.error(message: U.s.topUpAmountRange);
      return false;
    }
    return UIpgFlow.pay(
      p: UIpgPayParams(amount: toman * 10, tag: TagTxn.chargeWallet, currency: TagCurrency.iranianRial),
      receipt: UReceipt(title: U.s.topUpWallet, amount: (toman * 10).toInt(), icon: Icons.add_card_outlined, method: U.s.onlinePayment),
    );
  }

  @override
  State<UWalletView> createState() => _UWalletViewState();
}

enum _Side { all, moneyIn, moneyOut }

class _UWalletViewState extends State<UWalletView> {
  static const int _size = 30;

  final URxState state = URxState();
  List<UWalletResponse> wallets = <UWalletResponse>[];
  List<UWalletTxnResponse> txns = <UWalletTxnResponse>[];
  _Side side = _Side.all;
  int page = 1;
  int total = 0;
  bool more = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  Future<UResponse<List<UWalletTxnResponse>>?> _read(int number) async => (await UServices.wallet.readTxn(
    p: UWalletTxnReadParams(
      userId: U.user.id, // the server refuses a list that names no owner
      receiverId: side == _Side.moneyIn ? U.user.id : null,
      senderId: side == _Side.moneyOut ? U.user.id : null,
      pageSize: _size,
      pageNumber: number,
      orderBy: TagOrderBy.createdAtDescending.number,
    ),
  )).$1;

  Future<void> _load() async {
    if (txns.isEmpty) state.loading();
    final ((UResponse<List<UWalletResponse>>?, UEmptyResponse?, String?) w, UResponse<List<UWalletTxnResponse>>? t) = await (UServices.wallet.read(p: UWalletReadParams(userId: U.user.id)), _read(1)).wait;
    if (!mounted) return;
    if (w.$1 == null || t == null) {
      state.error();
      return;
    }
    setState(() {
      wallets = w.$1!.result ?? <UWalletResponse>[];
      txns = t.result ?? <UWalletTxnResponse>[];
      total = t.totalCount;
      page = 1;
    });
    state.loaded();
  }

  Future<void> _more() async {
    setState(() => more = true);
    final UResponse<List<UWalletTxnResponse>>? t = await _read(page + 1);
    if (!mounted) return;
    setState(() {
      more = false;
      if (t == null) return;
      page++;
      txns = <UWalletTxnResponse>[...txns, ...?t.result];
    });
  }

  Future<void> _topUp() async {
    if (await widget.onTopUp!()) await _load();
  }

  Future<void> _receipt(UWalletTxnResponse t) => UReceiptSheet.show(
    UReceipt(
      title: t.title(),
      amount: t.amount.round(),
      amountText: UFormat.money(UFormat.toMinor(t.amount, t.ownCurrency), t.ownCurrency),
      icon: t.icon,
      method: t.tag == TagWalletTxn.charge ? U.s.onlinePayment : U.s.wallet,
      date: t.createdAt,
      rows: <UReceiptRow>[
        if ((t.jsonData.detail1 ?? "").isNotEmpty) UReceiptRow(label: U.s.description, value: t.jsonData.detail1!),
        if (t.jsonData.app != null) UReceiptRow(label: U.s.app, value: t.jsonData.app!.localizedTitle),
        ...t.receiptRows,
      ],
    ),
  );

  Widget _card(ColorScheme scheme) {
    final Color ink = widget.onCard ?? scheme.onPrimary;
    final List<UWalletResponse> others = wallets.where((UWalletResponse w) => w.currency != null && w.currency != U.appCurrency && w.balance != 0).toList();
    String text(double v, TagCurrency c) => UFormat.money(UFormat.toMinor(v, c), c);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: widget.gradient == null ? scheme.primary : null, gradient: widget.gradient, borderRadius: BorderRadius.circular(widget.radius)),
      child: UColumn(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: <Widget>[
          UTextLabelLarge(U.s.walletBalance, color: ink.withValues(alpha: 0.85)),
          FittedBox(child: UTextDisplaySmall(text(USubscriptions.balanceIn(wallets, null), U.appCurrency), color: ink)),
          for (final UWalletResponse w in others) UTextTitleSmall(text(w.balance, w.currency!), color: ink),
          UTextBodySmall(U.s.oneBalanceForVitrinKhabroomAtlasAndRydeMe, color: ink.withValues(alpha: 0.85), maxLines: 3),
          if (widget.onTopUp != null)
            UButton(title: U.s.topUpWallet, icon: const Icon(Icons.add_rounded), backgroundColor: ink, foregroundColor: scheme.primary, onTap: _topUp).pOnly(top: 6),
        ],
      ),
    );
  }

  /// Apps of Iran write dates in its calendar.
  static String _when(DateTime d) => U.rialInTomans && UApp.locale() == "fa" ? d.toLocal().toJalaliDateTime().toPersianNumber() : UFormat.dateTime(d);

  Widget _txn(ColorScheme scheme, UWalletTxnResponse t) {
    final bool out = t.isOutgoing();
    return ListTile(
      onTap: () => _receipt(t),
      leading: UIconBackground(t.icon, color: out ? scheme.onSurfaceVariant : scheme.primary, size: 38),
      title: UTextTitleSmall(t.title(), maxLines: 2),
      subtitle: UTextBodySmall(UFormat.list(<String?>[_when(t.createdAt), t.otherApp]), color: scheme.onSurfaceVariant, maxLines: 2),
      trailing: UTextTitleSmall(t.signedAmount(), color: out ? null : scheme.primary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: widget.padding,
        children: <Widget>[
          UObx(() {
            if (state.isError()) {
              return UEmptyState(icon: Icons.cloud_off_rounded, title: U.s.errorReadingData, action: UButton(title: U.s.retry, onTap: _load)).pAll(24);
            }
            if (!state.isLoaded()) return const CircularProgressIndicator().alignAtCenter().pAll(48);
            return UColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _card(scheme),
                const SizedBox(height: 20),
                UTextTitleMedium(U.s.transactions),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    for (final _Side s in _Side.values)
                      ChoiceChip(
                        // The chip's own theme colors its text when it is selected.
                        label: Text(switch (s) {
                          _Side.all => U.s.all,
                          _Side.moneyIn => U.s.moneyIn,
                          _Side.moneyOut => U.s.moneyOut,
                        }),
                        selected: side == s,
                        onSelected: (_) {
                          setState(() => side = s);
                          _load();
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                if (txns.isEmpty)
                  UEmptyState(icon: Icons.receipt_long_outlined, title: U.s.noTransactionsYet, message: U.s.yourTopUpsAndPaymentsShowHere).pAll(24)
                else
                  Material(
                    color: scheme.surface,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(widget.radius), side: BorderSide(color: scheme.outlineVariant)),
                    child: UColumn(children: <Widget>[for (final UWalletTxnResponse t in txns) _txn(scheme, t)]),
                  ),
                if (txns.length < total) UButton(title: U.s.loadMore, type: UButtonType.text, isLoading: more, onTap: more ? null : _more).alignAtCenter().pOnly(top: 8),
              ],
            );
          }),
        ].map((Widget w) => Align(alignment: Alignment.topCenter, child: ConstrainedBox(constraints: BoxConstraints(maxWidth: widget.maxWidth), child: w))).toList(),
      ),
    );
  }
}
