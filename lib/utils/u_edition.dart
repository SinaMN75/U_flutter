import "package:u/utilities.dart";

/// Where a build of the app is given out, read from its Android flavor. Every other build is [direct].
enum TagAppEdition {
  direct(null),
  play(UAppStore.googlePlay),
  bazaar(UAppStore.bazaar),
  myket(UAppStore.myket);

  const TagAppEdition(this.store);

  /// The only store this edition may sell in; null sells with the gateway of the server and the wallet.
  final UAppStore? store;

  static final TagAppEdition current = values.firstWhere((TagAppEdition item) => item.name == appFlavor, orElse: () => direct);

  /// The wallet and the gateway are hidden in the editions of the stores, because the stores only allow their own payment.
  bool get paysByGateway => store == null;

  /// Asks for a rating on the page of the store this edition came from.
  Future<bool> rate() => ULaunch.store(store: store ?? UAppStore.auto, review: true);
}
