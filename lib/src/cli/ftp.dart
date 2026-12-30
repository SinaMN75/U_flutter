import "dart:async";
import "dart:convert";
import "dart:io";
import "dart:math";

import "package:u/src/cli/commands.dart";
import "package:u/src/cli/core.dart";
import "package:u/utils/u_encrypt.dart";

/// Sends a finished web build to a site over FTP (`u:app build web --ftp ...`).
class FtpSite {
  FtpSite._(this.host, this._user, this._password);

  final String host;
  final String _user;
  final String _password;

  /// What an earlier upload left on the site: file name → SHA-256.
  final Map<String, String> _onSite = <String, String>{};

  /// The file SamKirkland/FTP-Deploy-Action also keeps, so the command and that GitHub action can take turns on one site.
  static const String _stateFile = ".ftp-deploy-sync-state.json";

  /// A file that replaces another one waits under this ending until all the others have arrived.
  static const String _waitingEnding = ".new";

  static const int _connections = 4;
  static const int _tries = 6;

  /// Reads the `--ftp` options and signs in once, so a wrong password shows up before the long build. Null without `--ftp`.
  static Future<FtpSite?> open(Project p, Args a) async {
    final String? host = a.option("ftp");
    if (host == null) {
      if (a.flag("ftp") || a.option("ftp-user") != null || a.option("ftp-password") != null) {
        throw CliException("--ftp needs the address of the server, e.g. --ftp 1.2.3.4 --ftp-user <name>");
      }
      return null;
    }
    final String? user = a.option("ftp-user");
    if (user == null) {
      throw CliException("--ftp also needs --ftp-user <name>.");
    }
    if (p.dryRun) {
      return FtpSite._(host, user, "");
    }
    final FtpSite site = FtpSite._(host, user, a.option("ftp-password") ?? askSecret("FTP password of $user"));
    await site._withConnection((_FtpConnection ftp) async => site._readState(await ftp.download(_stateFile)));
    return site;
  }

  /// Sends the changed files of [folder] and deletes the files of the last upload that are gone.
  /// What the site already uses changes only after everything has arrived, so a lost connection leaves it as it was.
  Future<void> upload(String folder) async {
    final Map<String, String> files = <String, String>{};
    final Map<String, int> sizes = <String, int>{};
    for (final File f in Directory(folder).listSync(recursive: true).whereType<File>()) {
      final String name = f.path.substring(folder.length + 1).replaceAll("\\", "/");
      if (!name.endsWith(".DS_Store")) {
        files[name] = UEncryption.hexEncode(UEncryption.sha256Bytes(f.readAsBytesSync()));
        sizes[name] = f.lengthSync();
      }
    }
    final List<String> changed = files.keys.where((String name) => _onSite[name] != files[name]).toList();
    final List<String> removed = _onSite.keys.where((String name) => !files.containsKey(name)).toList();
    if (changed.isEmpty && removed.isEmpty) {
      Out.note("The site already has this build.");
      return;
    }
    Out.note("Sending ${changed.length} changed files, deleting ${removed.length} old ones.");

    // Files of the main folder start the app, so they wait too. New files in other folders go straight to their place, because
    // renaming is one more round trip to the server for each file.
    final Set<String> waiting = changed.where((String name) => _onSite.containsKey(name) || !name.contains("/")).toSet();
    final Set<String> knownFolders = _foldersOf(_onSite.keys);
    final List<String> newFolders = _foldersOf(changed).where((String name) => !knownFolders.contains(name)).toList();
    await _withConnection((_FtpConnection ftp) async {
      for (final String name in newFolders) {
        await ftp.send("MKD $name", ignoreRefusal: true); // refused when the folder is already there
      }
    });

    final _Progress progress = _Progress(changed.length, changed.fold(0, (int sum, String name) => sum + sizes[name]!));
    final List<String> queue = changed.reversed.toList();
    Future<void> sendFiles() async {
      _FtpConnection? ftp;
      while (queue.isNotEmpty) {
        final String name = queue.removeLast();
        try {
          ftp = await _sendFile(ftp, File("$folder/$name"), waiting.contains(name) ? "$name$_waitingEnding" : name, progress);
        } on CliException {
          queue.clear(); // the other connections stop after their current file
          rethrow;
        }
        if (!waiting.contains(name)) {
          _onSite[name] = files[name]!;
        }
      }
      ftp?.close();
    }

    try {
      await Future.wait(<Future<void>>[for (int i = 0; i < _connections; i++) sendFiles()]);
    } on CliException {
      progress.end();
      await _rememberArrived(sizes);
      rethrow;
    }
    progress.end();

    // The page itself comes last, when everything it loads is in place.
    Out.note("Putting the new files in place.");
    final List<String> replace = <String>[...waiting.where((String name) => name != "index.html"), if (waiting.contains("index.html")) "index.html"];
    await _withConnection((_FtpConnection ftp) async {
      while (replace.isNotEmpty) {
        await ftp.send("RNFR ${replace.first}$_waitingEnding");
        await ftp.send("RNTO ${replace.first}");
        replace.removeAt(0);
      }
      for (final String name in removed) {
        await ftp.send("DELE $name", ignoreRefusal: true); // refused when somebody already deleted it
      }
      await ftp.upload(utf8.encode(_state(files, sizes)), _stateFile);
    });
  }

  /// Sends one file, and connects again when the line drops. Returns the connection for the next file.
  Future<_FtpConnection> _sendFile(_FtpConnection? open, File file, String target, _Progress progress) async {
    _FtpConnection? ftp = open;
    final List<int> bytes = file.readAsBytesSync();
    for (int attempt = 1; ; attempt++) {
      int sent = 0;
      try {
        ftp ??= await _FtpConnection.open(host, _user, _password);
        await ftp.upload(
          bytes,
          target,
          onSent: (int count) {
            sent += count;
            progress.add(count);
          },
        );
        progress.fileDone();
        return ftp;
      } on Exception catch (e) {
        ftp?.close();
        ftp = null;
        progress.add(-sent);
        if (e is CliException) {
          throw CliException("$target: ${e.message}");
        }
        if (attempt == _tries) {
          throw CliException("$target did not arrive after $_tries tries: $e");
        }
        await Future<void>.delayed(Duration(seconds: 2 * attempt));
      }
    }
  }

  /// Runs [work] on a new connection, and once more from where it stopped when the line drops.
  Future<void> _withConnection(Future<void> Function(_FtpConnection ftp) work) async {
    for (int attempt = 1; ; attempt++) {
      _FtpConnection? ftp;
      try {
        ftp = await _FtpConnection.open(host, _user, _password);
        await work(ftp);
        return;
      } on CliException {
        rethrow;
      } on Exception catch (e) {
        if (attempt == _tries) {
          throw CliException("The connection to $host does not work: $e");
        }
        await Future<void>.delayed(Duration(seconds: 2 * attempt));
      } finally {
        ftp?.close();
      }
    }
  }

  /// After a failed upload, keeps the list of the new files that did arrive, so the next run does not send them again.
  Future<void> _rememberArrived(Map<String, int> sizes) async {
    try {
      final _FtpConnection ftp = await _FtpConnection.open(host, _user, _password);
      await ftp.upload(utf8.encode(_state(_onSite, sizes)), _stateFile);
      ftp.close();
      Out.note("The files that arrived are remembered. Run the command again to send the rest.");
    } on Exception {
      Out.note("Run the command again to send all files.");
    }
  }

  void _readState(String? text) {
    if (text == null) {
      return; // nothing was uploaded to this site yet
    }
    final Map<String, dynamic> state = jsonDecode(text) as Map<String, dynamic>;
    for (final Map<String, dynamic> entry in (state["data"] as List<dynamic>).cast<Map<String, dynamic>>()) {
      if (entry["type"] == "file") {
        _onSite[entry["name"] as String] = entry["hash"] as String;
      }
    }
  }

  String _state(Map<String, String> files, Map<String, int> sizes) => jsonEncode(<String, dynamic>{
    "description": "DO NOT DELETE THIS FILE. It lists the files of the last upload, so the next one sends only what changed.",
    "version": "1.0.0",
    "generatedTime": DateTime.now().millisecondsSinceEpoch,
    "data": <Map<String, dynamic>>[
      for (final String name in _foldersOf(files.keys)) <String, dynamic>{"type": "folder", "name": name},
      for (final String name in files.keys) <String, dynamic>{"type": "file", "name": name, "size": sizes[name] ?? 0, "hash": files[name]},
    ],
  });

  /// Every folder of these files, a parent before the folders inside it.
  Set<String> _foldersOf(Iterable<String> files) {
    final Set<String> folders = <String>{};
    for (final String name in files) {
      final List<String> parts = name.split("/");
      for (int i = 1; i < parts.length; i++) {
        folders.add(parts.take(i).join("/"));
      }
    }
    return folders;
  }
}

/// One signed-in FTP connection. Everything is encrypted; the certificate is not checked, because FTP servers sign their own.
class _FtpConnection {
  _FtpConnection._(this._host, this._socket) : _lines = _linesOf(_socket);

  final String _host;
  Socket _socket;
  StreamIterator<String> _lines;

  static const Duration _patience = Duration(seconds: 60);

  static StreamIterator<String> _linesOf(Socket socket) => StreamIterator<String>(socket.cast<List<int>>().transform(const Utf8Decoder(allowMalformed: true)).transform(const LineSplitter()));

  static Future<_FtpConnection> open(String address, String user, String password) async {
    final List<String> parts = address.split(":");
    final int port = parts.length > 1 ? int.parse(parts[1]) : 21;
    final Socket socket = await Socket.connect(parts.first, port, timeout: _patience);
    socket.done.ignore(); // a broken line is reported by the reply that does not come
    final _FtpConnection ftp = _FtpConnection._(parts.first, socket);
    try {
      await ftp._reply();
      await ftp.send("AUTH TLS", refusal: "The FTP server does not offer an encrypted connection (FTP over TLS). Turn it on in the panel of the server.");
      ftp._socket = await ftp._encrypt(socket);
      ftp._lines = _linesOf(ftp._socket);
      await ftp.send("USER $user");
      await ftp.send("PASS $password", refusal: "The FTP server refused the user name or the password.");
      await ftp.send("PBSZ 0");
      await ftp.send("PROT P");
      await ftp.send("TYPE I");
      return ftp;
    } on Exception {
      ftp.close();
      rethrow;
    }
  }

  void close() => _socket.destroy();

  /// Sends a command and returns the answer. A refusal (5xx) is an error with the text [refusal], or null with [ignoreRefusal].
  Future<String?> send(String command, {String? refusal, bool ignoreRefusal = false}) async {
    _socket.write("$command\r\n");
    return _reply(refusal: refusal, ignoreRefusal: ignoreRefusal);
  }

  Future<String?> _reply({String? refusal, bool ignoreRefusal = false, Duration patience = _patience}) async {
    // An answer can have several lines; the last one has a space after its number.
    String line = "";
    while (!RegExp(r"^\d{3} ").hasMatch(line)) {
      if (!await _lines.moveNext().timeout(patience)) {
        throw const SocketException("the server closed the connection");
      }
      line = _lines.current;
    }
    if (line.startsWith("4")) {
      throw SocketException(line); // a passing problem, worth another try
    }
    if (line.startsWith("5")) {
      if (ignoreRefusal) {
        return null;
      }
      throw CliException(refusal ?? "The FTP server answered: $line");
    }
    return line;
  }

  Future<void> upload(List<int> bytes, String name, {void Function(int count)? onSent}) async {
    final SecureSocket data = (await _openData("STOR $name"))!;
    try {
      final Future<void> serverClosed = data.drain<void>();
      serverClosed.ignore();
      const int step = 32 * 1024;
      for (int start = 0; start < bytes.length; start += step) {
        final int end = min(start + step, bytes.length);
        data.add(bytes.sublist(start, end));
        await data.flush().timeout(_patience);
        onSent?.call(end - start);
      }
      // Says that the file is over and then waits for the server: closing at once can cut the end of the file.
      unawaited(data.close());
      await _reply(patience: _patience * 3);
    } finally {
      data.destroy();
    }
  }

  /// The text of a file, or null when it is not there.
  Future<String?> download(String name) async {
    final SecureSocket? data = await _openData("RETR $name", ignoreRefusal: true);
    if (data == null) {
      return null;
    }
    try {
      final String text = await utf8.decodeStream(data).timeout(_patience);
      await _reply();
      return text;
    } finally {
      data.destroy();
    }
  }

  /// Starts a transfer on a second connection; every file has its own.
  Future<SecureSocket?> _openData(String command, {bool ignoreRefusal = false}) async {
    final String passive = (await send("PASV"))!;
    final List<String> numbers = RegExp(r"\d+").allMatches(passive.substring(4)).map((Match m) => m.group(0)!).toList();
    final int port = int.parse(numbers[4]) * 256 + int.parse(numbers[5]);
    final Socket socket = await Socket.connect(_host, port, timeout: _patience);
    socket.done.ignore();
    try {
      if (await send(command, ignoreRefusal: ignoreRefusal) == null) {
        socket.destroy();
        return null;
      }
      return await _encrypt(socket);
    } on Exception {
      socket.destroy();
      rethrow;
    }
  }

  Future<SecureSocket> _encrypt(Socket socket) async {
    final SecureSocket secure = await SecureSocket.secure(socket, host: _host, onBadCertificate: (X509Certificate _) => true).timeout(_patience);
    secure.done.ignore();
    return secure;
  }
}

/// One line that counts the files and megabytes while they are sent.
class _Progress {
  _Progress(this._files, this._bytes);

  final int _files;
  final int _bytes;
  int _filesDone = 0;
  int _bytesSent = 0;
  final Stopwatch _sinceShown = Stopwatch()..start();

  void add(int bytes) {
    _bytesSent += bytes;
    if (stdout.hasTerminal && _sinceShown.elapsedMilliseconds > 200) {
      _show();
    }
  }

  void fileDone() => _filesDone++;

  void end() {
    _show();
    Out.line();
  }

  void _show() {
    _sinceShown.reset();
    stdout.write("\r  $_filesDone of $_files files, ${_megabytes(_bytesSent)} of ${_megabytes(_bytes)} MB   ");
  }

  String _megabytes(int bytes) => (bytes / 1024 / 1024).toStringAsFixed(1);
}
