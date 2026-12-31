import "package:u/src/web/u_web_native.dart" if (dart.library.js_interop) "package:u/src/web/u_web_browser.dart";
import "package:u/utilities.dart";

/// Reads a text aloud with the voices the phone, computer or browser already has, or plays a short recording; nothing is downloaded or sent.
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

  static UMediaController? _desktop;

  /// Plays a short recording, like one sentence in AAC (ADTS) or WAV, in place of what is being said; the pitch stays the same at any [rate].
  /// False when it cannot be played.
  static Future<bool> play(Uint8List bytes, {double rate = 1, String mimeType = "audio/aac"}) async {
    if (kIsWeb) return UWebBridge.playSound(bytes, mimeType, rate);
    try {
      if (Platform.isWindows || Platform.isLinux) return await _playFile(bytes, rate, mimeType);
      return await _channel.invokeMethod<bool>("play", <String, dynamic>{"bytes": bytes, "rate": rate}) ?? false;
    } on Object {
      return false;
    }
  }

  /// Windows and Linux play files only; two take turns, so one that is still open is never written.
  static bool _isSecond = false;

  static Future<bool> _playFile(Uint8List bytes, double rate, String mimeType) async {
    _isSecond = !_isSecond;
    final File file = File("${Directory.systemTemp.path}/u_voice_$pid${_isSecond ? "b" : "a"}.${mimeType == "audio/aac" ? "aac" : mimeType.split("/").last}");
    await file.writeAsBytes(bytes, flush: true);
    final UMediaController player = _desktop ??= UMedia.audio();
    await player.open(UMediaSource.file(file.path));
    await player.setSpeed(rate);
    await player.play();
    return player.value.error == null;
  }

  static Future<void> stop() async {
    if (kIsWeb) return UWebBridge.stopSpeaking();
    await _desktop?.stop();
    try {
      await _channel.invokeMethod<void>("stop");
    } on Object {
      return;
    }
  }
}
