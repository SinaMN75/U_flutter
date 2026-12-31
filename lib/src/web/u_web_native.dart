// =============================================================================
// u_web_native — the non-web half of the browser bridge. Nothing to maintain.
//
// Every member is a no-op, so code that talks to the browser compiles and runs
// unchanged on Android, iOS, macOS, Windows and Linux. The real bindings live in
// `u_web_browser.dart`; `u_web.dart` swaps the two with a conditional import on
// `dart.library.js_interop`, which is only true when compiling for the web.
//
// Both files must declare the exact same members — add one here whenever you
// add one there, or the native build stops compiling.
// =============================================================================

import "dart:typed_data";
import "package:flutter/widgets.dart";

abstract class UWebBridge {
  // Native apps draw their own Google button.
  static Widget googleButton(String locale) => const SizedBox.shrink();

  // Native apps are never inside a browser iframe or WebView.
  static bool isEmbedded() => false;

  // Nothing posts messages off the web; returns a no-op disposer.
  static void Function() listenMessage(void Function(String origin, Map<String, dynamic> data) onMessage) => () {};

  // Native apps are never a browser PWA.
  static bool isStandalone() => false;

  // No browser user-agent available.
  static String userAgent() => "";

  // No document to read off the web.
  static String documentUrl() => "";

  // No deployment base off the web.
  static String baseUrl() => "";

  // Nothing to download off the web.
  static Future<String?> fetch(String url, String cacheMode) async => null;

  // No HTTP cache to refresh off the web.
  static Future<void> revalidate(List<String> urls) async {}

  // Native apps never run behind a service worker.
  static String? activeServiceWorkerUrl() => null;

  static Future<bool> serviceWorkerHasPendingUpdate() async => false;

  static Future<void> unregisterServiceWorkers() async {}

  static Future<void> clearCaches() async {}

  // Nothing to reload off the web.
  static void reload(String? url) {}

  // Nothing gets hidden and shown off the web; returns a no-op disposer.
  static void Function() listenVisible(void Function() onVisible) => () {};

  // Native platforms report network state through the "u/device" channel instead.
  static Map<String, Object?> networkStatus() => <String, Object?>{};

  static void Function() listenNetwork(void Function(Map<String, Object?> status) onChange) => () {};

  static Future<bool> probe(String url, int timeoutMs) async => false;

  static Map<String, Object?> deviceInfo() => <String, Object?>{};

  static Future<Map<String, Object?>> deviceStatus() async => <String, Object?>{};

  static Map<String, Object?> integrity() => <String, Object?>{};

  // No screen wake lock off the web; the "u/device" channel handles it natively.
  static Future<bool> keepScreenOn(bool on) async => false;

  // No cookies off the web.
  static Map<String, String> cookies() => <String, String>{};

  static void setCookie(String name, String value, {String? domain, int? maxAgeSeconds}) {}

  static Future<bool> speak(String text, String language, double rate) async => false;

  static Future<bool> playSound(Uint8List bytes, String mimeType, double rate) async => false;

  static void stopSpeaking() {}
}
