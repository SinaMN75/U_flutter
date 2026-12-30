import "package:u/utilities.dart";

/// Keeps the data of an app that works offline the same on every device of the user. The app says how to read, write, and join its data; the server only stores it.
/// `final UAppSync sync = UAppSync(app: TagApp.harakat, dataKey: "training", read: Store.export, write: Store.import, merge: Store.merge);`
class UAppSync {
  UAppSync({required this.app, required this.dataKey, required this.read, required this.write, required this.merge});

  final TagApp app;
  final String dataKey;

  /// All the data of this device as text; the same data must always give the same text.
  final String Function() read;
  final void Function(String content) write;

  /// Joins the data of this device with that of the server, so nothing of either is lost.
  final String Function(String device, String server) merge;

  static const int _tries = 3;

  final URxBool working = false.obs;

  /// True when the last try could not reach the server.
  final URxBool failed = false.obs;
  late final URxn<DateTime> syncedAt = URxn<DateTime>(DateTime.tryParse(ULocalStorage.getString(_key("At")) ?? ""));

  /// Each account has its own marks, so another person who signs in on this device starts from nothing.
  String _key(String part) => "uSync$part-${app.number}-$dataKey-${ULocalStorage.getUserId() ?? ""}";

  /// Reads the server, joins both sides, and saves what is new. True when both are the same now.
  Future<bool> run() async {
    if (working.value || !UAuth.isSignedIn) return false;
    working(true);
    bool done = false;
    for (int i = 0; i < _tries && !done; i++) {
      final bool? result = await _once();
      if (result == null) break;
      done = result;
    }
    if (done) {
      final DateTime now = DateTime.now();
      ULocalStorage.set(_key("At"), now.toIso8601String());
      syncedAt(now);
    }
    failed(!done);
    working(false);
    return done;
  }

  /// True when it is done, false when another device was faster, null when the server did not answer.
  Future<bool?> _once() async {
    final (UResponse<List<UAppDataResponse>>? ok, UEmptyResponse? _, String? _) = await UServices.appData.read(p: UAppDataReadParams(app: app, key: dataKey));
    if (ok == null) return null;
    final UAppDataResponse? server = ok.result?.firstOrNull;
    String content = read();
    int version = 0;
    if (server != null) {
      version = server.version;
      content = merge(content, server.jsonData.content);
      if (content != read()) write(content);
      if (content == server.jsonData.content) return true;
    }
    final (UResponse<int>? saved, UEmptyResponse? error, String? _) = await UServices.appData.save(
      p: UAppDataSaveParams(app: app, key: dataKey, content: content, version: version),
    );
    if (saved != null) return true;
    return error == null ? null : false;
  }
}
