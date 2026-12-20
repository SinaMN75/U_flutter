import "dart:async";
import "dart:js_interop";

import "package:web/web.dart" as web;

/// A text WebSocket in the browser.
class ULiveSocket {
  ULiveSocket._(this._socket);

  final web.WebSocket _socket;
  final StreamController<String> _messages = StreamController<String>.broadcast();

  static Future<ULiveSocket> connect(String url) {
    final Completer<ULiveSocket> done = Completer<ULiveSocket>();
    final web.WebSocket s = web.WebSocket(url);
    final ULiveSocket live = ULiveSocket._(s);
    s.onopen = ((web.Event _) => done.complete(live)).toJS;
    s.onerror = ((web.Event _) {
      if (!done.isCompleted) done.completeError(StateError("WebSocket failed"));
      live._messages.close();
    }).toJS;
    s.onclose = ((web.Event _) {
      live._messages.close();
    }).toJS;
    s.onmessage = ((web.MessageEvent e) {
      final JSAny? data = e.data;
      if (data != null && data.isA<JSString>()) live._messages.add((data as JSString).toDart);
    }).toJS;
    return done.future;
  }

  Stream<String> get messages => _messages.stream;

  void send(String text) => _socket.send(text.toJS);

  Future<void> close() async {
    _socket.close();
    await _messages.close();
  }
}
