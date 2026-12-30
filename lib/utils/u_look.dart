import "package:u/utilities.dart";

/// How the app looks on this device: light, dark or like the phone, the text size, and less motion. Kept on the device, also for guests.
/// `UMaterialApp(builder: ULook.wrap)` after `ULook.load()`
abstract class ULook {
  static const String _scale = "uTextScale";
  static const String _motion = "uReduceMotion";

  /// The keys of these choices, for `UAuth.keepOnSignOut`.
  static const Set<String> deviceKeys = <String>{_scale, _motion};

  /// The text sizes offered, as a factor of the normal size.
  static const List<double> scales = <double>[0.9, 1, 1.15, 1.3];

  static final ValueNotifier<double> scale = ValueNotifier<double>(1);
  static final ValueNotifier<bool> reduceMotion = ValueNotifier<bool>(false);

  static ThemeMode get theme => UAppState.themeMode.value;

  /// Applies the saved text size and motion; the theme is restored by the app itself.
  static void load() {
    scale.value = ULocalStorage.getDouble(_scale) ?? 1;
    reduceMotion.value = ULocalStorage.getBool(_motion) ?? false;
  }

  static void setScale(double v) {
    ULocalStorage.set(_scale, v);
    scale.value = v;
  }

  static void setReduceMotion(bool v) {
    ULocalStorage.set(_motion, v);
    reduceMotion.value = v;
  }

  /// True when nothing should move: the choice of the app, or Reduce Motion of the device (iOS and macOS tell it apart from [MediaQueryData.disableAnimations]).
  static bool still(BuildContext context) => MediaQuery.disableAnimationsOf(context) || WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.reduceMotion;

  /// Wraps the app so the chosen text size and motion apply to every page.
  static Widget wrap(BuildContext context, Widget? child) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[scale, reduceMotion]),
    builder: (BuildContext context, Widget? _) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale.value), disableAnimations: reduceMotion.value || MediaQuery.of(context).disableAnimations),
      child: child ?? const SizedBox.shrink(),
    ),
  );
}
