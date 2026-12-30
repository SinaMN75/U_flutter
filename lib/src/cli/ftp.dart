import "dart:convert";
import "dart:io";

import "package:u/src/cli/commands.dart";
import "package:u/src/cli/core.dart";
import "package:u/utils/u_encrypt.dart";

/// Sends a finished web build to a site over FTP (`u:app build web --ftp ...`). `curl` does the transfer, because every OS has it.
class FtpSite {
  FtpSite._(this.host, this._login);

  final String host;
  final String _login;

  /// What an earlier upload left on the site: file name → SHA-256.
  final Map<String, String> _onSite = <String, String>{};

  /// The file SamKirkland/FTP-Deploy-Action also keeps, so the command and that GitHub action can take turns on one site.
  static const String _stateFile = ".ftp-deploy-sync-state.json";

  /// A new file waits under this ending until all the others have arrived.
  static const String _waiting = ".new";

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
      return FtpSite._(host, "");
    }
    final String password = a.option("ftp-password") ?? askSecret("FTP password of $user");
    final FtpSite site = FtpSite._(host, "user = ${jsonEncode("$user:$password")}");
    await site._readState();
    return site;
  }

  /// Sends the changed files of [folder] and deletes the files of the last upload that are gone.
  /// The site changes only after everything has arrived, so a lost connection leaves it as it was.
  Future<void> upload(String folder) async {
    final Map<String, String> files = <String, String>{};
    for (final File f in Directory(folder).listSync(recursive: true).whereType<File>()) {
      final String name = f.path.substring(folder.length + 1).replaceAll("\\", "/");
      if (!name.endsWith(".DS_Store")) {
        files[name] = UEncryption.hexEncode(UEncryption.sha256Bytes(f.readAsBytesSync()));
      }
    }
    final List<String> changed = files.keys.where((String name) => _onSite[name] != files[name]).toList();
    final List<String> removed = _onSite.keys.where((String name) => !files.containsKey(name)).toList();
    if (changed.isEmpty && removed.isEmpty) {
      Out.note("The site already has this build.");
      return;
    }
    Out.note("Sending ${changed.length} changed files, deleting ${removed.length} old ones.");

    if (changed.isNotEmpty) {
      await _curl(<String>[
        "ftp-create-dirs",
        "parallel",
        "parallel-max = 4",
        "fail-early",
        "retry = 3",
        "retry-all-errors",
        for (final String name in changed) ...<String>["upload-file = ${jsonEncode("$folder/$name")}", "url = ${jsonEncode(_url("$name$_waiting"))}"],
      ], showProgress: true);
    }

    final File state = File("${Directory(folder).parent.path}/ftp-state.json")..writeAsStringSync(_state(folder, files));
    // The page itself comes last, when everything it loads is in place.
    changed.sort((String a, String b) => (a == "index.html" ? 1 : 0) - (b == "index.html" ? 1 : 0));
    await _curl(<String>[
      for (final String name in changed) ...<String>["quote = ${jsonEncode("RNFR $name$_waiting")}", "quote = ${jsonEncode("RNTO $name")}"],
      for (final String name in removed) "quote = ${jsonEncode("*DELE $name")}",
      "upload-file = ${jsonEncode(state.path)}",
      "url = ${jsonEncode(_url(_stateFile))}",
    ]);
  }

  Future<void> _readState() async {
    final String? text = await _curl(<String>["url = ${jsonEncode(_url(_stateFile))}"], missingIsNull: true);
    if (text == null) {
      return;
    }
    final Map<String, dynamic> state = jsonDecode(text) as Map<String, dynamic>;
    for (final Map<String, dynamic> entry in (state["data"] as List<dynamic>).cast<Map<String, dynamic>>()) {
      if (entry["type"] == "file") {
        _onSite[entry["name"] as String] = entry["hash"] as String;
      }
    }
  }

  String _state(String folder, Map<String, String> files) {
    final Set<String> folders = <String>{};
    for (final String name in files.keys) {
      final List<String> parts = name.split("/");
      for (int i = 1; i < parts.length; i++) {
        folders.add(parts.take(i).join("/"));
      }
    }
    return jsonEncode(<String, dynamic>{
      "description": "DO NOT DELETE THIS FILE. It lists the files of the last upload, so the next one sends only what changed.",
      "version": "1.0.0",
      "generatedTime": DateTime.now().millisecondsSinceEpoch,
      "data": <Map<String, dynamic>>[
        for (final String name in folders) <String, dynamic>{"type": "folder", "name": name},
        for (final String name in files.keys) <String, dynamic>{"type": "file", "name": name, "size": File("$folder/$name").lengthSync(), "hash": files[name]},
      ],
    });
  }

  String _url(String name) => "ftp://$host/${name.split("/").map(Uri.encodeComponent).join("/")}";

  /// Runs curl and returns what it downloaded. The options go through its input, so the password never appears in the process list.
  /// The connection is always encrypted; the certificate is not checked, because FTP servers sign their own.
  Future<String?> _curl(List<String> options, {bool showProgress = false, bool missingIsNull = false}) async {
    final Process process = await Process.start("curl", <String>["-q", "-K", "-"]);
    process.stdin.writeln(
      <String>[
        _login,
        "ssl-reqd",
        "insecure",
        "connect-timeout = 20",
        "speed-limit = 1",
        "speed-time = 60",
        if (!showProgress) ...<String>["silent", "show-error"],
        ...options,
      ].join("\n"),
    );
    await process.stdin.close();
    final Future<String> output = process.stdout.transform(utf8.decoder).join();
    final StringBuffer errors = StringBuffer();
    await process.stderr.transform(const SystemEncoding().decoder).forEach(showProgress ? stderr.write : errors.write);
    final int code = await process.exitCode;
    if (code == 0) {
      return output;
    }
    if (code == 78 && missingIsNull) {
      return null; // nothing was uploaded to this site yet
    }
    if (code == 67) {
      throw CliException("The FTP server refused the user name or the password.");
    }
    if (code == 64) {
      throw CliException("The FTP server does not offer an encrypted connection (FTP over TLS). Turn it on in the panel of the server.");
    }
    throw CliException("FTP to $host failed (curl error $code). $errors".trim());
  }
}
