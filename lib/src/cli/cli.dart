import "dart:async";
import "dart:io";

import "package:u/src/cli/build.dart";
import "package:u/src/cli/commands.dart";
import "package:u/src/cli/core.dart";
import "package:u/src/cli/icons.dart";
import "package:u/src/cli/report.dart";
import "package:u/src/cli/splash.dart";
import "package:u/src/cli/toolchain.dart";

class _Command {
  const _Command(this.name, this.usage, this.summary, this.run, {this.examples = const <String>[], this.aliases = const <String>[]});

  final String name;
  final String usage;
  final String summary;
  final FutureOr<void> Function(Project p, Args a) run;
  final List<String> examples;
  final List<String> aliases;
}

const List<_Command> _commands = <_Command>[
  _Command("info", "info", "Show the name, id, version, SDK levels, permissions… of every platform", cmdInfo, aliases: <String>["show", "status"]),
  _Command("doctor", "doctor", "Find template leftovers and settings that disagree across platforms", cmdDoctor, aliases: <String>["check"]),
  _Command(
    "name",
    "name <name> [--short <web short name>]",
    "App name users see (launcher, home screen, window title, browser tab)",
    cmdName,
    examples: <String>["name \"My Shop\"", "name \"فروشگاه من\" --platforms android,ios"],
    aliases: <String>["rename", "label"],
  ),
  _Command(
    "id",
    "id <com.company.app> [--android <id>] [--ios <id>] [--macos <id>] [--linux <id>]",
    "applicationId / bundle id (moves MainActivity into the new package)",
    cmdId,
    examples: <String>["id com.sinamn75.shop", "id com.sinamn75.shop --ios com.sinamn75.shopIos"],
    aliases: <String>["bundle-id", "package", "app-id"],
  ),
  _Command(
    "min-sdk",
    "min-sdk <platform> <version> [<platform> <version> ...]",
    "Minimum OS version: android (API level), ios, macos",
    cmdMinSdk,
    examples: <String>["min-sdk android 24", "min-sdk ios 18", "min-sdk android 24 ios 16 macos 12", "min-sdk android default"],
    aliases: <String>["min", "minsdk", "min-os"],
  ),
  _Command("target-sdk", "target-sdk <level|default>", "Android targetSdk", cmdTargetSdk, examples: <String>["target-sdk 36"]),
  _Command("compile-sdk", "compile-sdk <level|default>", "Android compileSdk", cmdCompileSdk, examples: <String>["compile-sdk 36"]),
  _Command("ndk", "ndk <version|default>", "Android ndkVersion (fixes \"plugin requires a newer NDK\" errors)", cmdNdk, examples: <String>["ndk 27.0.12077973"]),
  _Command("java", "java <8|11|17|21>", "Android Java source/target + Kotlin jvmTarget", cmdJava, examples: <String>["java 17"]),
  _Command(
    "toolchain",
    "toolchain [--agp <ver>] [--gradle <ver>] [--kotlin <ver>] [--java <17|21>] [--compile-sdk <level>] [--target-sdk <level>] [--ndk <ver>]",
    "Raise Android Gradle, Kotlin and Java to the versions this Flutter SDK ships",
    cmdToolchain,
    examples: <String>["toolchain", "toolchain --agp 9.5.2 --gradle 9.6.0 --kotlin 2.4.21", "toolchain --java 21"],
    aliases: <String>["gradle"],
  ),
  _Command("version", "version <x.y.z+build>", "Set the app version in pubspec.yaml (every platform reads it)", cmdVersion, examples: <String>["version 1.4.0+27"]),
  _Command(
    "bump",
    "bump [major|minor|patch|build]",
    "Increase the version; the build number always goes up",
    cmdBump,
    examples: <String>["bump", "bump patch", "bump minor", "bump major"],
  ),
  _Command("description", "description <text>", "pubspec + web manifest / meta description", cmdDescription, examples: <String>["description \"Order food in two taps\""]),
  _Command(
    "permission",
    "permission [add|remove|list] <names...> [--message <iOS/macOS prompt text>]",
    "Friendly cross-platform permissions: camera, internet, location, photos…",
    cmdPermission,
    examples: <String>[
      "permission list",
      "permission add camera microphone",
      "permission add internet,location,notifications",
      "permission add location --message \"We show stores near you\"",
      "permission remove contacts",
    ],
    aliases: <String>["permissions", "perm"],
  ),
  _Command("orientation", "orientation <portrait|landscape|all>", "Lock or free screen orientation (Android, iOS, web)", cmdOrientation, examples: <String>["orientation portrait"]),
  _Command(
    "deep-link",
    "deep-link [add|remove] <scheme> [--host <host>]",
    "Register a custom URL scheme (myapp://) on Android, iOS, macOS",
    cmdDeepLink,
    examples: <String>["deep-link myapp", "deep-link myapp --host open", "deep-link remove myapp"],
    aliases: <String>["scheme", "url-scheme"],
  ),
  _Command(
    "share-target",
    "share-target [add|remove] [image|video|audio|text|pdf|any|<mime>...]",
    "Receive shares and \"Open with\" files (Android, iOS, macOS) for UShare.onReceive",
    cmdShareTarget,
    examples: <String>["share-target", "share-target image pdf", "share-target remove"],
    aliases: <String>["open-with", "receive-share"],
  ),
  _Command(
    "query-schemes",
    "query-schemes [add|remove] [<scheme>|<android.package>...]",
    "Let ULaunch.canOpen / isInstalled see other apps (iOS LSApplicationQueriesSchemes, Android <queries>)",
    cmdQuerySchemes,
    examples: <String>["query-schemes", "query-schemes whatsapp tg", "query-schemes ir.eitaa.messenger", "query-schemes remove waze"],
    aliases: <String>["can-open", "queries"],
  ),
  _Command("binary", "binary <name>", "Linux / Windows executable file name", cmdBinary, examples: <String>["binary my_shop"], aliases: <String>["exe"]),
  _Command("team", "team <TEAM_ID>", "Apple DEVELOPMENT_TEAM for iOS + macOS signing", cmdTeam, examples: <String>["team ABCDE12345"]),
  _Command(
    "spm",
    "spm [--force]",
    "Swift Package Manager instead of CocoaPods on iOS + macOS (no `pod` needed)",
    cmdSpm,
    examples: <String>["spm", "spm --platforms macos", "spm --dry-run"],
    aliases: <String>["swift-package-manager", "no-pods"],
  ),
  _Command("company", "company <name>", "Windows CompanyName", cmdCompany, examples: <String>["company \"Sina Co.\""]),
  _Command("copyright", "copyright <text>", "macOS PRODUCT_COPYRIGHT + Windows LegalCopyright", cmdCopyright, examples: <String>["copyright \"© 2026 Sina Co.\""]),
  _Command("web-color", "web-color <#hex> [--background <#hex>]", "Web manifest theme/background color + <meta theme-color>", cmdWebColor, examples: <String>["web-color \"#0175C2\""]),
  _Command(
    "icon",
    "icon <image.png> [--background <#hex|image.png>] [--foreground <image.png>] [--monochrome [image.png]] [--inset <percent>] [--ios-background <#hex>]",
    "App icon for all 6 platforms from one PNG (adaptive + themed Android icons, no package needed)",
    cmdIcon,
    examples: <String>[
      "icon assets/icon.png",
      "icon assets/icon.png --background \"#FFFFFF\"",
      "icon assets/icon.png --background \"#0175C2\" --foreground assets/icon_foreground.png --monochrome",
      "icon assets/icon.png --background assets/icon_background.png --inset 20",
      "icon assets/icon.png --ios-background \"#000000\" --platforms android,ios",
    ],
    aliases: <String>["icons", "launcher-icon", "app-icon"],
  ),
  _Command(
    "splash",
    "splash [--color <#hex>] [--image <png>] [--size <dp>] [--dark-color <#hex>] [--dark-image <png>] [--branding <png>] [--fullscreen] ...   |   splash remove",
    "Native launch screen on Android (incl. 12+), iOS and web, light and dark (no package needed)",
    cmdSplash,
    examples: <String>[
      "splash --color \"#FFFFFF\"",
      "splash --color \"#FFFFFF\" --image assets/logo.png",
      "splash --color \"#FFFFFF\" --image assets/logo.png --size 160",
      "splash --color \"#FFFFFF\" --image assets/logo.png --dark-color \"#121212\" --dark-image assets/logo_dark.png",
      "splash --color \"#FFFFFF\" --image assets/logo.png --branding assets/brand.png --fullscreen",
      "splash --background-image assets/splash_bg.png --image assets/logo.png",
      "splash --image assets/logo.png --android12-image assets/logo_a12.png --icon-background \"#0175C2\"",
      "splash remove",
    ],
    aliases: <String>["launch-screen", "splash-screen"],
  ),
  _Command(
    "build",
    "build <apk|aab|ios|ipa|macos|windows|linux|web|all>... [--out <folder>] [--no-clean] [--fail-fast] [--web all|js|wasm-all|cdn,no-cdn,wasm,wasm-no-cdn] [--ftp <address> --ftp-user <name> [--ftp-password <password>]] [--args=\"<flutter build flags>\"]",
    "Clean, build release files and copy them to the Desktop as <name>-<version>; a failed target doesn't stop the others (any OS)",
    cmdBuild,
    examples: <String>[
      "build apk",
      "build apk ios",
      "build apk web",
      "build apk ios macos web",
      "build all",
      "build aab --no-clean",
      "build all --fail-fast",
      "build web",
      "build web --web js",
      "build web --web wasm-all",
      "build web --web wasm,wasm-no-cdn",
      "build web --web no-cdn --out build/release",
      "build web --ftp 1.2.3.4 --ftp-user ftp_shop --ftp-password 'secret'",
      "build apk --args=\"--obfuscate --split-debug-info=build/symbols\"",
    ],
    aliases: <String>["release"],
  ),
  _Command(
    "signing",
    "signing --create   |   signing",
    "Android release signing: create a .jks step by step (like Android Studio) or use an existing one",
    cmdSigning,
    examples: <String>["signing --create", "signing"],
  ),
];

_Command? _find(String name) {
  final String n = name.toLowerCase();
  for (final _Command c in _commands) {
    if (c.name == n || c.aliases.contains(n)) {
      return c;
    }
  }
  return null;
}

void _help() {
  Out.line("${Out.bold("u app")}: change your Flutter app's native settings on all 6 platforms from one command.\n");
  Out.line("${Out.bold("Usage")}  dart run u:app <command> [arguments] [--platforms android,ios,...] [--dry-run]\n");
  Out.line(Out.bold("Commands"));
  for (final _Command c in _commands) {
    Out.line("  ${Out.cyan(c.name.padRight(13))}${c.summary}");
  }
  Out.line("\n${Out.bold("Global options")}");
  Out.line("  ${"--platforms".padRight(13)}Only touch these platforms, e.g. --platforms android,ios");
  Out.line("  ${"--dry-run".padRight(13)}Show what would change without writing anything (-n)");
  Out.line("  ${"--help".padRight(13)}Help for a command, e.g. dart run u:app min-sdk --help");
  Out.line("\n${Out.bold("Examples")}");
  for (final String e in <String>[
    "info",
    "name \"My Shop\"",
    "id com.sinamn75.shop",
    "min-sdk android 24 ios 18",
    "toolchain",
    "permission add camera location internet",
    "icon assets/icon.png --background \"#FFFFFF\"",
    "splash --color \"#FFFFFF\" --image assets/logo.png",
    "bump patch",
    "build apk ios web",
  ]) {
    Out.line("  dart run u:app $e");
  }
  Out.line();
}

void _commandHelp(_Command c) {
  Out.line("${Out.bold(c.name)}: ${c.summary}\n");
  Out.line("${Out.bold("Usage")}  dart run u:app ${c.usage}");
  if (c.aliases.isNotEmpty) {
    Out.line("${Out.bold("Aliases")}  ${c.aliases.join(", ")}");
  }
  if (c.examples.isNotEmpty) {
    Out.line("\n${Out.bold("Examples")}");
    for (final String e in c.examples) {
      Out.line("  dart run u:app $e");
    }
  }
  Out.line("\nAdd --dry-run to preview, --platforms android,ios to limit the platforms.\n");
}

/// Entry point for `dart run u:app`. Returns the process exit code.
Future<int> runCli(List<String> raw) async {
  final Args args = Args(raw);
  if (args.positional.isEmpty || args.positional.first == "help") {
    final _Command? c = args.positional.length > 1 ? _find(args.positional[1]) : null;
    if (c != null) {
      _commandHelp(c);
    } else {
      _help();
    }
    return 0;
  }
  final _Command? command = _find(args.positional.first);
  if (command == null) {
    Out.error("Unknown command \"${args.positional.first}\". Run `dart run u:app help` to see all commands.");
    return 64;
  }
  if (args.flag("help")) {
    _commandHelp(command);
    return 0;
  }
  args.positional.removeAt(0);
  try {
    final Project project = Project.find(dryRun: args.flag("dry-run"), only: args.platforms, allowPlugin: command.name == "toolchain");
    await command.run(project, args);
    if (project.dryRun) {
      Out.line("\n${Out.yellow("Dry run: nothing was written.")} ${project.changes} change(s) would be made.");
    } else if (command.name != "info" && command.name != "doctor" && command.name != "build" && !(command.name == "permission" && (args.positional.isEmpty || args.positional.first == "list"))) {
      Out.line("\n${project.changes == 0 ? Out.dim("Nothing to change.") : Out.green("Done: ${project.changes} change(s).")}");
    }
    return 0;
  } on CliException catch (e) {
    Out.error(e.message);
    return 1;
  } on FileSystemException catch (e) {
    Out.error("${e.message}: ${e.path ?? ""} ${e.osError?.message ?? ""}");
    return 1;
  }
}
