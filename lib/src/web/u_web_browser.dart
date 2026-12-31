import "dart:async";
import "dart:js_interop";
import "dart:js_interop_unsafe";
import "dart:typed_data";

import "package:flutter/widgets.dart" show Widget;
import "package:flutter_web_plugins/flutter_web_plugins.dart";
import "package:google_sign_in_web/web_only.dart" as google;
import "package:u/src/media/u_media_web.dart";
import "package:u/src/ar/u_ar_web.dart";
import "package:u/src/camera/u_camera_web.dart";
import "package:u/src/files/u_files_web.dart";
import "package:web/web.dart" as web;

// =============================================================================
// u_web_browser — the browser half of the `u` plugin. Nothing to maintain.
//
// Compiled only when `dart.library.js_interop` is available, i.e. for dart2js,
// DDC and dart2wasm. It holds two things that never need touching:
//
//   * [UWeb]        — the plugin's web entry point. `pubspec.yaml` points
//                     `plugin.platforms.web.fileName` at this file and Flutter's
//                     generated registrant calls `UWeb.registerWith` before main().
//   * [UWebBridge]  — raw browser bindings behind the same member names as the
//                     no-ops in `u_web_native.dart`. Keep the two in lockstep.
//
// Everything a caller should ever touch lives in `u_web.dart` instead.
// =============================================================================

/// Registers every web implementation of the `u` plugin with the Flutter engine.
/// `pubspec.yaml` points `plugin.platforms.web.fileName` here and Flutter's
/// generated registrant calls [registerWith] before `main()`.
abstract class UWeb {
  static void registerWith(Registrar registrar) {
    UMediaWeb.registerWith(registrar);
    UCameraWeb.registerWith(registrar);
    UArWeb.registerWith(registrar);
    UFilesWeb.registerWith(registrar);
  }
}

/// Thin, dependency-free wrappers over the browser APIs the rest of `u` needs.
abstract class UWebBridge {
  /// The sign-in button Google itself draws; no other one is allowed on the web.
  static Widget googleButton(String locale) => google.renderButton(configuration: google.GSIButtonConfiguration(locale: locale, size: google.GSIButtonSize.large, text: google.GSIButtonText.continueWith));

  // ---------------------------------------------------------------------------
  // Embed detection
  // ---------------------------------------------------------------------------

  /// True when the page runs inside an iframe or a native WebView user-agent.
  static bool isEmbedded() => _isInIframe() || _isWebViewUserAgent();

  static bool _isInIframe() {
    try {
      return web.window.self != web.window.top;
    } catch (_) {
      // Cross-origin access to window.top throws, which itself means we are framed.
      return true;
    }
  }

  static bool _isWebViewUserAgent() {
    final String ua = web.window.navigator.userAgent.toLowerCase();
    final bool androidWebView = ua.contains("; wv") || ua.contains(" wv)");
    final bool iosWebView = ua.contains("applewebkit") && !ua.contains("safari") && (ua.contains("mobile") || ua.contains("iphone") || ua.contains("ipad"));
    return androidWebView || iosWebView;
  }

  // ---------------------------------------------------------------------------
  // window "message" events
  // ---------------------------------------------------------------------------

  /// Subscribes to browser window "message" events; returns a disposer that removes the listener.
  static void Function() listenMessage(void Function(String origin, Map<String, dynamic> data) onMessage) {
    void handle(web.Event event) {
      final web.MessageEvent e = event as web.MessageEvent;
      final Object? decoded = e.data.dartify();
      if (decoded is! Map) return;
      onMessage(e.origin, decoded.map((Object? k, Object? v) => MapEntry<String, dynamic>(k.toString(), v)));
    }

    final JSExportedDartFunction<void Function(web.Event event)> listener = handle.toJS;
    web.window.addEventListener("message", listener);
    return () => web.window.removeEventListener("message", listener);
  }

  // ---------------------------------------------------------------------------
  // PWA / install state
  // ---------------------------------------------------------------------------

  /// True when the site is running as an installed PWA (launched from the home screen).
  static bool isStandalone() => _iosLegacyStandalone() || _displayModeStandalone();

  // Legacy iOS Safari flag exposed as `navigator.standalone`, undefined everywhere else.
  static bool _iosLegacyStandalone() {
    try {
      final JSObject navigator = web.window.navigator as JSObject;
      if (!navigator.has("standalone")) return false;
      return navigator.getProperty<JSBoolean>("standalone".toJS).toDart;
    } catch (_) {
      return false;
    }
  }

  static bool _displayModeStandalone() {
    try {
      return web.window.matchMedia("(display-mode: standalone)").matches || web.window.matchMedia("(display-mode: fullscreen)").matches;
    } catch (_) {
      return false;
    }
  }

  static String userAgent() => web.window.navigator.userAgent;

  // ---------------------------------------------------------------------------
  // Build freshness / cache control
  // ---------------------------------------------------------------------------

  /// Absolute URL of the document currently shown, including query and fragment.
  static String documentUrl() => web.window.location.href;

  /// Absolute URL the app is deployed under, always with a trailing slash.
  static String baseUrl() {
    final String base = web.document.baseURI;
    return base.endsWith("/") ? base : "$base/";
  }

  /// Downloads [url] with the given HTTP cache mode ("no-store", "force-cache", "reload", ...).
  /// Null on any failure, so callers can treat "offline" and "missing" the same way.
  static Future<String?> fetch(String url, String cacheMode) async {
    try {
      final web.Response response = await web.window.fetch(url.toJS, web.RequestInit(cache: cacheMode)).toDart;
      if (!response.ok) return null;
      return (await response.text().toDart).toDart;
    } catch (_) {
      return null;
    }
  }

  /// Re-downloads [urls] and overwrites their HTTP cache entries, so the next
  /// navigation reads the server copy even for `Cache-Control: immutable` assets.
  static Future<void> revalidate(List<String> urls) async {
    await Future.wait(
      urls.map((String url) async {
        try {
          await web.window.fetch(url.toJS, web.RequestInit(cache: "reload")).toDart;
        } catch (_) {}
      }),
    );
  }

  /// Script URL of the service worker serving this page, e.g. ".../flutter_service_worker.js?v=123".
  static String? activeServiceWorkerUrl() {
    try {
      return web.window.navigator.serviceWorker.controller?.scriptURL;
    } catch (_) {
      return null;
    }
  }

  /// Asks every registration to re-check the server; true when a newer worker is installing or waiting.
  static Future<bool> serviceWorkerHasPendingUpdate() async {
    try {
      final List<web.ServiceWorkerRegistration> registrations = (await web.window.navigator.serviceWorker.getRegistrations().toDart).toDart;
      bool pending = false;
      for (final web.ServiceWorkerRegistration registration in registrations) {
        try {
          await registration.update().toDart;
        } catch (_) {}
        if (registration.waiting != null || registration.installing != null) pending = true;
      }
      return pending;
    } catch (_) {
      return false;
    }
  }

  /// Releases any waiting worker and unregisters every service worker of this origin.
  static Future<void> unregisterServiceWorkers() async {
    try {
      final List<web.ServiceWorkerRegistration> registrations = (await web.window.navigator.serviceWorker.getRegistrations().toDart).toDart;
      for (final web.ServiceWorkerRegistration registration in registrations) {
        try {
          // Flutter's generated service worker activates immediately on this message.
          registration.waiting?.postMessage("skipWaiting".toJS);
          await registration.unregister().toDart;
        } catch (_) {}
      }
    } catch (_) {}
  }

  /// Deletes every CacheStorage bucket, including the ones the Flutter service worker fills.
  static Future<void> clearCaches() async {
    try {
      final List<JSString> keys = (await web.window.caches.keys().toDart).toDart;
      for (final JSString key in keys) {
        try {
          await web.window.caches.delete(key.toDart).toDart;
        } catch (_) {}
      }
    } catch (_) {}
  }

  /// Reloads the page, or navigates to [url] without adding a history entry.
  static void reload(String? url) {
    if (url == null) {
      web.window.location.reload();
    } else {
      web.window.location.replace(url);
    }
  }

  /// Runs [onVisible] every time the tab comes back to the foreground; returns a disposer.
  static void Function() listenVisible(void Function() onVisible) {
    void handle(web.Event event) {
      if (!web.document.hidden) onVisible();
    }

    final JSExportedDartFunction<void Function(web.Event event)> listener = handle.toJS;
    web.document.addEventListener("visibilitychange", listener);
    return () => web.document.removeEventListener("visibilitychange", listener);
  }

  // ---------------------------------------------------------------------------
  // Device and network (UDevice, UConnectivity)
  // ---------------------------------------------------------------------------

  static JSObject get _nav => web.window.navigator as JSObject;

  static JSObject? _wakeLock;
  static void Function()? _wakeVisible;

  // Screen Wake Lock API (Chromium, Safari 16.4+). The browser drops the lock when the tab is
  // hidden, so it is taken again each time the page becomes visible.
  static Future<bool> keepScreenOn(bool on) async {
    if (!_nav.has("wakeLock")) return false;
    if (!on) {
      _wakeVisible?.call();
      _wakeVisible = null;
      final JSObject? lock = _wakeLock;
      _wakeLock = null;
      if (lock != null) {
        try {
          await lock.callMethod<JSPromise<JSAny?>>("release".toJS).toDart;
        } catch (_) {}
      }
      return true;
    }
    Future<bool> acquire() async {
      try {
        final JSObject wakeLock = _nav.getProperty<JSObject>("wakeLock".toJS);
        _wakeLock = await wakeLock.callMethod<JSPromise<JSObject>>("request".toJS, "screen".toJS).toDart;
        return true;
      } catch (_) {
        return false;
      }
    }

    _wakeVisible ??= listenVisible(() => unawaited(acquire()));
    return acquire();
  }

  static Object? _prop(JSObject? o, String name) {
    try {
      if (o == null || !o.has(name)) return null;
      return o.getProperty<JSAny?>(name.toJS).dartify();
    } catch (_) {
      return null;
    }
  }

  static JSObject? _connection() {
    try {
      for (final String name in const <String>["connection", "mozConnection", "webkitConnection"]) {
        if (_nav.has(name)) return _nav.getProperty<JSObject?>(name.toJS);
      }
    } catch (_) {}
    return null;
  }

  /// navigator.onLine plus the Network Information API where the browser has it (Chromium).
  static Map<String, Object?> networkStatus() {
    final bool online = web.window.navigator.onLine;
    final JSObject? c = _connection();
    final String? type = _prop(c, "type") as String?;
    final bool saveData = _prop(c, "saveData") == true;
    final num? downlink = _prop(c, "downlink") as num?;
    final num? rtt = _prop(c, "rtt") as num?;
    final String? kind = switch (type) {
      "wifi" || "cellular" || "ethernet" || "bluetooth" => type,
      "wimax" || "mixed" || "other" => "other",
      _ => null,
    };
    return <String, Object?>{
      "types": <String>[if (online && kind != null) kind],
      "connected": online && type != "none",
      // onLine=true only means "a network exists"; false is reliable.
      "internet": online ? null : false,
      "metered": type == "cellular" || saveData,
      "constrained": saveData,
      "cellular": _prop(c, "effectiveType"),
      "downKbps": downlink == null ? null : (downlink * 1000).round(),
      "rttMs": rtt?.round(),
    };
  }

  /// Calls [onChange] with a fresh [networkStatus] on online/offline and connection changes.
  static void Function() listenNetwork(void Function(Map<String, Object?> status) onChange) {
    void handle(web.Event _) => onChange(networkStatus());
    final JSExportedDartFunction<void Function(web.Event)> listener = handle.toJS;
    final JSObject? c = _connection();
    web.window.addEventListener("online", listener);
    web.window.addEventListener("offline", listener);
    if (c != null && c.has("addEventListener")) c.callMethod<JSAny?>("addEventListener".toJS, "change".toJS, listener);
    return () {
      web.window.removeEventListener("online", listener);
      web.window.removeEventListener("offline", listener);
      if (c != null && c.has("removeEventListener")) c.callMethod<JSAny?>("removeEventListener".toJS, "change".toJS, listener);
    };
  }

  /// True when [url] answers at all. `no-cors` makes cross-origin hosts usable as probes:
  /// the response is opaque, but getting one proves the round trip.
  static Future<bool> probe(String url, int timeoutMs) async {
    try {
      await web.window.fetch(url.toJS, web.RequestInit(mode: "no-cors", cache: "no-store")).toDart.timeout(Duration(milliseconds: timeoutMs));
      return true;
    } catch (_) {
      return false;
    }
  }

  static String? _timeZone() {
    try {
      final JSObject intl = globalContext.getProperty<JSObject>("Intl".toJS);
      final JSObject format = intl.callMethod<JSObject>("DateTimeFormat".toJS);
      return format.callMethod<JSObject>("resolvedOptions".toJS).getProperty<JSString?>("timeZone".toJS)?.toDart;
    } catch (_) {
      return null;
    }
  }

  static bool? _is24h() {
    try {
      final JSObject intl = globalContext.getProperty<JSObject>("Intl".toJS);
      final JSObject options = JSObject()..["hour"] = "numeric".toJS;
      final JSObject format = intl.callMethod<JSObject>("DateTimeFormat".toJS, JSArray<JSString>(), options);
      final String? cycle = format.callMethod<JSObject>("resolvedOptions".toJS).getProperty<JSString?>("hourCycle".toJS)?.toDart;
      return cycle == null ? null : cycle == "h23" || cycle == "h24";
    } catch (_) {
      return null;
    }
  }

  /// Raw navigator facts; UDevice parses the user agent into os / browser / type.
  static Map<String, Object?> deviceInfo() {
    final web.Navigator n = web.window.navigator;
    final Object? uaData = _prop(_nav, "userAgentData");
    final num? memoryGb = _prop(_nav, "deviceMemory") as num?;
    List<String> languages = const <String>[];
    try {
      languages = n.languages.toDart.map((JSString l) => l.toDart).toList();
    } catch (_) {}
    return <String, Object?>{
      "userAgent": n.userAgent,
      "vendor": n.vendor,
      "uaPlatform": uaData is Map ? uaData["platform"] as String? : n.platform,
      "mobile": uaData is Map ? uaData["mobile"] as bool? : null,
      "touchPoints": n.maxTouchPoints,
      "webdriver": n.webdriver,
      "cores": n.hardwareConcurrency,
      "memory": memoryGb == null ? null : (memoryGb * 1024 * 1024 * 1024).round(),
      "locales": languages.isEmpty ? <String>[n.language] : languages,
      "timeZone": _timeZone(),
      "is24h": _is24h(),
      "extra": <String, Object?>{
        "screenWidth": web.window.screen.width,
        "screenHeight": web.window.screen.height,
        "pixelRatio": web.window.devicePixelRatio,
        "cookiesEnabled": n.cookieEnabled,
        "standalone": isStandalone(),
        "embedded": isEmbedded(),
      },
    };
  }

  /// Battery (Chromium's getBattery), storage quota and approximate RAM.
  static Future<Map<String, Object?>> deviceStatus() async {
    final Map<String, Object?> out = <String, Object?>{};
    try {
      if (_nav.has("getBattery")) {
        final JSObject battery = await _nav.callMethod<JSPromise<JSObject>>("getBattery".toJS).toDart;
        final num level = (_prop(battery, "level") as num?) ?? 0;
        final bool charging = _prop(battery, "charging") == true;
        out["battery"] = (level * 100).round();
        out["batteryState"] = charging ? (level >= 1 ? "full" : "charging") : "discharging";
      }
    } catch (_) {}
    try {
      final web.StorageEstimate estimate = await web.window.navigator.storage.estimate().toDart;
      final int quota = estimate.quota.round();
      out["diskTotal"] = quota;
      out["diskFree"] = quota - estimate.usage.round();
    } catch (_) {}
    final num? memoryGb = _prop(_nav, "deviceMemory") as num?;
    if (memoryGb != null) out["memTotal"] = (memoryGb * 1024 * 1024 * 1024).round();
    return out;
  }

  /// The only integrity signal a page can see: whether automation drives the browser.
  static Map<String, Object?> integrity() {
    final bool automated = web.window.navigator.webdriver;
    return <String, Object?>{
      "automation": automated,
      "reasons": <String>[if (automated) "navigator.webdriver is set"],
    };
  }

  // ---------------------------------------------------------------------------
  // Cookies
  // ---------------------------------------------------------------------------

  /// The page's readable cookies, URI-decoded.
  static Map<String, String> cookies() {
    final Map<String, String> result = <String, String>{};
    for (final String part in web.document.cookie.split(";")) {
      final int eq = part.indexOf("=");
      if (eq <= 0) continue;
      try {
        result[part.substring(0, eq).trim()] = Uri.decodeComponent(part.substring(eq + 1).trim());
      } catch (_) {}
    }
    return result;
  }

  /// Reads [text] aloud; false when the browser has no voice for [language].
  static Future<bool> speak(String text, String language, double rate) async {
    final web.SpeechSynthesis synthesis = web.window.speechSynthesis;
    final String code = language.split("-").first.toLowerCase();
    // Some browsers list their voices a moment after the first question.
    for (int i = 0; i < 10; i++) {
      final List<web.SpeechSynthesisVoice> voices = synthesis.getVoices().toDart;
      if (voices.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        continue;
      }
      for (final web.SpeechSynthesisVoice v in voices) {
        if (!v.lang.toLowerCase().startsWith(code)) continue;
        stopSpeaking();
        synthesis.speak(
          web.SpeechSynthesisUtterance(text)
            ..voice = v
            ..lang = v.lang
            ..rate = rate,
        );
        return true;
      }
      return false;
    }
    return false;
  }

  static web.HTMLAudioElement? _sound;

  /// Plays a short recording; false when the browser cannot, or waits for a first touch.
  static Future<bool> playSound(Uint8List bytes, String mimeType, double rate) async {
    stopSpeaking();
    final String url = web.URL.createObjectURL(web.Blob(<JSAny>[bytes.toJS].toJS, web.BlobPropertyBag(type: mimeType)));
    final web.HTMLAudioElement sound = web.HTMLAudioElement()
      ..src = url
      ..playbackRate = rate;
    _sound = sound;
    try {
      await sound.play().toDart;
      sound.onended = ((web.Event _) => web.URL.revokeObjectURL(url)).toJS;
      return true;
    } on Object {
      web.URL.revokeObjectURL(url);
      // Stopped by the next one: nothing is wrong with the recording.
      return _sound != sound;
    }
  }

  static void stopSpeaking() {
    _sound?.pause();
    _sound = null;
    web.window.speechSynthesis.cancel();
  }

  /// Writes a cookie; [domain] shares it with every subdomain, [maxAgeSeconds] 0 deletes it.
  static void setCookie(String name, String value, {String? domain, int? maxAgeSeconds}) {
    final StringBuffer cookie = StringBuffer("$name=${Uri.encodeComponent(value)}; path=/; SameSite=Lax");
    if (domain != null && domain.isNotEmpty) cookie.write("; domain=$domain");
    if (maxAgeSeconds != null) cookie.write("; max-age=$maxAgeSeconds");
    if (web.window.location.protocol == "https:") cookie.write("; Secure");
    web.document.cookie = cookie.toString();
  }
}
