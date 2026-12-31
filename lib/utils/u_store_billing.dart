import "package:u/utilities.dart";

/// What a person bought in the app store of this edition; the server decides what it is worth.
class UStorePurchase {
  UStorePurchase({required this.productId, required this.token, this.userId, this.boughtAt});

  factory UStorePurchase.fromJson(String json) {
    final Map<String, dynamic> map = jsonDecode(json);
    final int? time = (map["purchaseTime"] as num?)?.toInt();
    return UStorePurchase(productId: map["productId"], token: map["purchaseToken"], userId: (map["developerPayload"] as String?)?.nullIfEmpty(), boughtAt: time == null ? null : DateTime.fromMillisecondsSinceEpoch(time));
  }

  final String productId;
  final String token;

  /// The account that was signed in when it was bought.
  final String? userId;
  final DateTime? boughtAt;
}

/// Buying in the app store of this edition. Bazaar and Myket work; the server already knows Google Play and the App Store, the apps do not sell in them yet.
///
/// The flavor of the store needs its own `android/app/src/<flavor>/AndroidManifest.xml`, with the permission of the store and the meta-data
/// `u.store.package` and `u.store.action`. Apps buy plans with [USubscriptions.buy], which comes here by itself.
abstract final class UStoreBilling {
  static const MethodChannel _channel = MethodChannel("u/store");

  static bool get isSupported => UApp.isAndroid && payment != null;

  /// How the server names a payment in the store of this edition; null when the app cannot sell there yet.
  static TagSubscription? get payment => switch (TagAppEdition.current) {
    TagAppEdition.bazaar => TagSubscription.paidByBazaar,
    TagAppEdition.myket => TagSubscription.paidByMyket,
    TagAppEdition.play || TagAppEdition.direct => null,
  };

  /// Whether the store renews a month or a year by itself. Myket has no subscriptions: there they are products to buy again.
  static bool get renews => payment != TagSubscription.paidByMyket;

  /// A plan that never ends is a product to buy once; the others are subscriptions of the store.
  static String _typeOf(UPlanPrice price) => price.months >= 1200 || !renews ? "inapp" : "subs";

  static List<String> get _types => <String>["inapp", if (renews) "subs"];

  /// The prices the store shows for [prices], by product id. Throws the reason when the store cannot be asked.
  static Future<Map<String, String>> prices(List<UPlanPrice> prices) async {
    final Map<String, String> texts = <String, String>{};
    for (final String type in _types) {
      final List<String> ids = <String>[
        for (final UPlanPrice price in prices)
          if (_typeOf(price) == type && price.productId != null) price.productId!,
      ];
      if (ids.isEmpty) continue;
      final List<String>? products = await _channel.invokeListMethod<String>("products", <String, Object?>{"ids": ids, "type": type});
      for (final String product in products ?? <String>[]) {
        final Map<String, dynamic> map = jsonDecode(product);
        texts[map["productId"]] = map["price"];
      }
    }
    return texts;
  }

  /// Opens the payment of the store; null when the person closed it.
  static Future<UStorePurchase?> buy(UPlanPrice price) async {
    final String? purchase = await _channel.invokeMethod<String>("buy", <String, Object?>{"id": price.productId, "type": _typeOf(price), "payload": U.user.id});
    if (purchase == null) return null;
    return UStorePurchase.fromJson(purchase);
  }

  /// Makes a month or a year of a store without subscriptions ready to be bought again. Only after the server gave its plan, or after its time is over.
  static Future<void> consume(UPlanPrice price, UStorePurchase purchase) async {
    if (renews || price.months >= 1200) return;
    await _channel.invokeMethod<void>("consume", <String, Object?>{"token": purchase.token});
  }

  /// Whether [purchase] is a month or a year of a store without subscriptions that is already over.
  static bool isOver(UPlanPrice price, UStorePurchase purchase) {
    final DateTime? start = purchase.boughtAt;
    if (renews || price.months >= 1200 || start == null) return false;
    return DateTime(start.year, start.month + price.months, start.day + 1).isBefore(DateTime.now());
  }

  /// What the person owns in the store now, without the purchases of another account of this phone.
  static Future<List<UStorePurchase>> purchases() async {
    final List<UStorePurchase> owned = <UStorePurchase>[];
    for (final String type in _types) {
      final List<String>? list = await _channel.invokeListMethod<String>("purchases", <String, Object?>{"type": type});
      for (final String purchase in list ?? <String>[]) {
        owned.add(UStorePurchase.fromJson(purchase));
      }
    }
    return owned.where((UStorePurchase purchase) => purchase.userId == null || purchase.userId == U.user.id).toList();
  }

  /// The message for a [PlatformException] of this class.
  static String messageOf(PlatformException error) => error.code == "notInstalled" ? U.s.installOrUpdateTheStoreAndSignInToItToBuy(payment?.localizedTitle ?? "") : U.s.paymentFailed;
}
