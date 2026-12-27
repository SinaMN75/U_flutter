import "package:u/src/live/u_live_socket.dart" if (dart.library.js_interop) "package:u/src/live/u_live_socket_web.dart";
import "package:u/utilities.dart";

/// One live event pushed by the server, like a new message: `kind` says what happened and `payload` carries its ids.
/// `deal` (its `dealId` changed) comes for every deal. The vehicle market sends `urgentRequest`, `dealPosition` (a helper on the way), `ride` (lock and unlock commands for the owner's system), `auction`, and `call` (WebRTC messages).
class ULiveEvent {
  const ULiveEvent({required this.kind, required this.payload});

  final String kind;
  final Map<String, dynamic> payload;
}

/// The signed-in user's live connection to the server's /hubs/live (SignalR over WebSocket, JSON protocol).
/// It reconnects by itself while started; a missed event is read later from the API, so pushing is only a shortcut.
/// `ULive.start(); ULive.events.where((ULiveEvent e) => e.kind == "message").listen(...)`
abstract class ULive {
  static const String _end = "\u001e";
  static final StreamController<ULiveEvent> _events = StreamController<ULiveEvent>.broadcast();
  static ULiveSocket? _socket;
  static Timer? _ping;

  /// The one waiting try to connect again.
  static Timer? _retry;
  static bool _running = false;
  static int _attempt = 0;

  static Stream<ULiveEvent> get events => _events.stream;

  static bool get connected => _socket != null;

  /// The hub address of the API base url: https://host/api → wss://host/hubs/live.
  static String get _url {
    final Uri base = Uri.parse(U.baseUrl);
    final String path = base.path.endsWith("/api") ? base.path.substring(0, base.path.length - 4) : base.path;
    return base
        .replace(scheme: base.scheme == "https" ? "wss" : "ws", path: "$path/hubs/live", queryParameters: <String, String>{"apiKey": U.apiKey, "access_token": ULocalStorage.getToken() ?? ""})
        .toString();
  }

  static Future<void> start() async {
    if (_running) return;
    _running = true;
    await _connect();
  }

  static Future<void> stop() async {
    _running = false;
    _ping?.cancel();
    _retry?.cancel();
    _attempt = 0;
    final ULiveSocket? s = _socket;
    _socket = null;
    await s?.close();
  }

  static Future<void> _connect() async {
    if (!_running || (ULocalStorage.getToken() ?? "").isEmpty) return;
    try {
      final ULiveSocket s = await ULiveSocket.connect(_url);
      // The user signed out, or another try was faster.
      if (!_running || _socket != null) return await s.close();
      _socket = s;
      s.send('{"protocol":"json","version":1}$_end');
      _ping?.cancel();
      _ping = Timer.periodic(const Duration(seconds: 15), (Timer _) {
        _attempt = 0;
        s.send('{"type":6}$_end');
      });
      s.messages.listen((String t) => _read(s, t), onDone: () => _lost(s), onError: (Object _) => _lost(s), cancelOnError: true);
    } catch (_) {
      _lost(null);
    }
  }

  static void _read(ULiveSocket s, String text) {
    for (final String frame in text.split(_end)) {
      if (frame.trim().isEmpty) continue;
      final dynamic m = jsonDecode(frame);
      if (m is! Map<String, dynamic>) continue;
      if (m["type"] == 7) {
        unawaited(s.close());
        return _lost(s);
      }
      if (m["type"] != 1 || m["target"] != "event") continue;
      final List<dynamic> args = m["arguments"] ?? <dynamic>[];
      final dynamic e = args.firstOrNull;
      if (e is Map<String, dynamic>) _events.add(ULiveEvent(kind: e["kind"] ?? "", payload: e["payload"] is Map<String, dynamic> ? e["payload"] : <String, dynamic>{}));
    }
  }

  /// Tries again after 2, 4, 8 … up to 60 seconds. A closed connection reports itself more than once, but only the one in use counts, and only one try waits.
  static void _lost(ULiveSocket? s) {
    if (s != _socket) return;
    _ping?.cancel();
    _socket = null;
    if (!_running) return;
    _attempt++;
    _retry?.cancel();
    _retry = Timer(Duration(seconds: min(60, 1 << min(_attempt, 6))), _connect);
  }
}
