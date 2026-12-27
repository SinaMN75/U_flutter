import "package:u/src/web/u_web_native.dart" if (dart.library.js_interop) "package:u/src/web/u_web_browser.dart";
import "package:u/utilities.dart";

/// Reads a text aloud with the voices the phone, computer or browser already has; nothing is downloaded or sent.
/// `if (!await UVoice.speak("Nerede?", language: "tr-TR")) UToast.warning(message: "No voice for this language");`
abstract class UVoice {
  static const MethodChannel _channel = MethodChannel("u/voice");

  /// Speaks [text] in [language], like `el-GR`, in place of what is being said; [rate] 1 is the normal speed.
  /// False when there is no voice for the language or the platform cannot speak.
  static Future<bool> speak(String text, {required String language, double rate = 1}) async {
    if (kIsWeb) return UWebBridge.speak(text, language, rate);
    try {
      return await _channel.invokeMethod<bool>("speak", <String, dynamic>{"text": text, "language": language, "rate": rate}) ?? false;
    } on Object {
      return false;
    }
  }

  static Future<void> stop() async {
    if (kIsWeb) return UWebBridge.stopSpeaking();
    try {
      await _channel.invokeMethod<void>("stop");
    } on Object {
      return;
    }
  }
}
