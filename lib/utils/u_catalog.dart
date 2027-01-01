import "dart:developer" as developer;

import "package:u/utilities.dart";

/// The content of an app, which is made in the admin panel and never packed in the app. What was read once stays on the device, so it works without the internet, and only what changed is read again.
/// `final UCatalog catalog = UCatalog(TagApp.zaban); await catalog.load(); unawaited(catalog.refresh());`
class UCatalog {
  UCatalog(this.app);

  final TagApp app;

  /// Everything down to the branches, parents first.
  List<UCatalogNode> outline = <UCatalogNode>[];

  /// Goes up when something here is new, for the pages that show it.
  final URxInt version = 0.obs;
  final URxBool working = false.obs;

  /// True when the last try could not reach the server.
  final URxBool failed = false.obs;

  String? _outlineVersion;

  /// The revision of each branch that is on this device.
  Map<String, int> _saved = <String, int>{};
  final Map<String, Future<List<UCatalogNode>?>> _reading = <String, Future<List<UCatalogNode>?>>{};
  Future<bool>? _refreshing;

  /// What may be opened differs from one account to another; the content itself is the same.
  String get _outlineKey => "catalog-${app.number}-outline-${ULocalStorage.getUserId() ?? "guest"}";

  String get _savedKey => "catalog-${app.number}-saved";

  String _branchKey(String id) => "catalog-${app.number}-branch-$id";

  bool get isEmpty => outline.isEmpty;

  /// Opens what is on this device; needs no internet.
  Future<void> load() async {
    final dynamic saved = await UFileStorage.getJson(_savedKey);
    if (saved != null) _saved = Map<String, int>.from(saved);
    final dynamic map = await UFileStorage.getJson(_outlineKey);
    if (map == null) return;
    final UCatalogOutlineResponse response = UCatalogOutlineResponse.fromMap(map);
    _outlineVersion = response.version;
    outline = response.items ?? <UCatalogNode>[];
    version(version.value + 1);
  }

  /// The account changed: its own locks are opened from the device and then asked from the server.
  Future<bool> accountChanged() async {
    await _refreshing;
    _outlineVersion = null;
    await load();
    return refresh();
  }

  /// Asks the server what is new. False when it could not be reached; what is on the device still works.
  Future<bool> refresh() => _refreshing ??= _refresh().whenComplete(() => _refreshing = null);

  Future<bool> _refresh() async {
    working(true);
    final (UResponse<UCatalogOutlineResponse>? ok, _, _) = await UServices.catalog.outline(p: UCatalogOutlineParams(app: app, version: _outlineVersion));
    final UCatalogOutlineResponse? response = ok?.result;
    if (response?.items != null) {
      outline = response!.items!;
      _outlineVersion = response.version;
      await UFileStorage.setJson(_outlineKey, response.toMap());
      version(version.value + 1);
    }
    failed(response == null);
    working(false);
    return response != null;
  }

  List<UCatalogNode> branches() => outline.where((UCatalogNode n) => n.isBranch).toList();

  bool isSaved(UCatalogNode branch) => _saved.containsKey(branch.id);

  bool isLatest(UCatalogNode branch) => _saved[branch.id] == branch.revision;

  /// Everything under a branch: from the device when it is the latest, else from the server. Without the internet an older one is given; null when there is none, or it is not open to this user.
  Future<List<UCatalogNode>?> branch(UCatalogNode branch) async {
    if (branch.isOpen != true) return null;
    final List<UCatalogNode>? here = isSaved(branch) ? await _read(branch.id) : null;
    if (here != null && isLatest(branch)) return here;
    return await (_reading[branch.id] ??= _fetch(branch).whenComplete(() {
      // Without the braces it would wait for the removed future, which is itself.
      _reading.remove(branch.id);
    })) ?? here;
  }

  /// What is on this device under a branch, also when it is not the latest.
  Future<List<UCatalogNode>?> saved(UCatalogNode branch) => _read(branch.id);

  Future<List<UCatalogNode>?> _read(String id) async {
    final dynamic map = await UFileStorage.getJson(_branchKey(id));
    return map == null ? null : UCatalogBranchResponse.fromMap(map).items;
  }

  Future<List<UCatalogNode>?> _fetch(UCatalogNode branch) async {
    final (UResponse<UCatalogBranchResponse>? ok, _, _) = await UServices.catalog.branch(p: UIdParams(id: branch.id));
    final UCatalogBranchResponse? response = ok?.result;
    if (response == null) return null;
    await UFileStorage.setJson(_branchKey(branch.id), response.toMap());
    _saved[branch.id] = response.revision;
    await UFileStorage.setJson(_savedKey, _saved);
    return response.items;
  }

  /// Reads the branches that are not here yet or are old, one after another, so they work later without the internet. [onBranch] gets each one; the count of those that could not be read is returned.
  Future<int> keep(Iterable<UCatalogNode> branches, {void Function(UCatalogNode branch, List<UCatalogNode> items)? onBranch, Iterable<String> Function(UCatalogNode branch, List<UCatalogNode> items)? files}) async {
    int missed = 0;
    for (final UCatalogNode b in branches) {
      if (b.isOpen != true) continue;
      final bool isNew = !isLatest(b);
      final List<UCatalogNode>? items = await branch(b);
      if (items == null || !isLatest(b)) {
        missed++;
        continue;
      }
      if (isNew) onBranch?.call(b, items);
      for (final String path in files?.call(b, items) ?? const <String>[]) {
        await file(path);
      }
    }
    return missed;
  }

  // --- Files ----------------------------------------------------------------------------------

  /// The address of a file of the content. The panel writes it without the server, so the same content works on every server.
  static String urlOf(String path) => path.startsWith("http") ? path : "${U.baseUrl.replaceFirst(RegExp(r"/api/?$"), "")}/Media/$path";

  static final Map<String, Future<Uint8List?>> _loading = <String, Future<Uint8List?>>{};

  /// A sound, a picture, or any other file: from the device, else from the server and kept. A changed file has a new name, so an old one is never wrong.
  static Future<Uint8List?> file(String path) => _loading[path] ??= _file(path).whenComplete(() {
    _loading.remove(path);
  });

  static Future<Uint8List?> _file(String path) async {
    final String key = "catalog-file-$path";
    try {
      final Uint8List? here = await UFileStorage.getBytes(key);
      if (here != null) return here;
    } on Object catch (e) {
      developer.log("Catalog file cannot be read: $e");
    }
    final Uint8List bytes;
    try {
      final Response response = await get(Uri.parse(urlOf(path))).timeout(const Duration(seconds: 60));
      if (response.statusCode != 200) return null;
      bytes = response.bodyBytes;
    } on Object {
      return null;
    }
    try {
      await UFileStorage.setBytes(key, bytes);
    } on Object catch (e) {
      // A full disk: it is still shown now, and read again next time.
      developer.log("Catalog file cannot be kept: $e");
    }
    return bytes;
  }

  static bool hasFile(String path) => UFileStorage.contains("catalog-file-$path");
}

/// A picture of the content; the one that was seen once is shown without the internet too.
class UCatalogImage extends StatefulWidget {
  const UCatalogImage(this.path, {super.key, this.width, this.height, this.fit = BoxFit.cover, this.alignment = Alignment.center, this.placeholder});

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final Widget? placeholder;

  @override
  State<UCatalogImage> createState() => _UCatalogImageState();
}

class _UCatalogImageState extends State<UCatalogImage> {
  /// The pictures that were shown last, so a list does not blink while it scrolls.
  static final Map<String, Uint8List> _recent = <String, Uint8List>{};
  static const int _mostRecent = 60;
  Uint8List? bytes;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(UCatalogImage old) {
    super.didUpdateWidget(old);
    if (old.path != widget.path) unawaited(_load());
  }

  Future<void> _load() async {
    final String path = widget.path;
    bytes = _recent[path];
    if (bytes != null) return;
    final Uint8List? loaded = await UCatalog.file(path);
    if (loaded == null) return;
    _recent[path] = loaded;
    if (_recent.length > _mostRecent) _recent.remove(_recent.keys.first);
    if (mounted && widget.path == path) setState(() => bytes = loaded);
  }

  @override
  Widget build(BuildContext context) {
    final Widget empty = widget.placeholder ?? ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest);
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: bytes == null
          ? empty
          : Image.memory(bytes!, width: widget.width, height: widget.height, fit: widget.fit, alignment: widget.alignment, gaplessPlayback: true, excludeFromSemantics: true, errorBuilder: (_, _, _) => empty),
    );
  }
}
