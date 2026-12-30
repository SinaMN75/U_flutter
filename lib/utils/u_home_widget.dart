import "package:u/utilities.dart";

/// What a home screen widget shows from [from] on, so it is also right on the days the app is not opened.
class UHomeWidgetEntry {
  const UHomeWidgetEntry({required this.from, this.label = "", this.title = "", this.text = "", this.action = "", this.image, this.bars = const <bool>[]});

  final DateTime from;

  /// A small line above [title].
  final String label;
  final String title;

  /// A small line under [title].
  final String text;

  /// Looks like a link; the whole widget opens the app.
  final String action;

  /// A PNG picture; a widget with only a picture shows it over its whole size.
  final Uint8List? image;

  /// A row of steps, colored when done.
  final List<bool> bars;

  Map<String, Object?> toMap() => <String, Object?>{
    "from": from.millisecondsSinceEpoch,
    "label": label,
    "title": title,
    "text": text,
    "action": action,
    "image": image,
    "bars": bars,
  };
}

/// The widgets of the app on the home screen of Android and iOS. Other platforms have none and do nothing.
///
/// Android: a class for each widget, `class TodayWidget : UHomeWidgetProvider("today")`, declared in the manifest with `@xml/u_widget_small` or `@xml/u_widget_wide`.
/// iOS: a widget extension that uses `ios/widgets/UHomeWidget.swift` of this package, and one app group for the app and the extension.
abstract final class UHomeWidget {
  static const MethodChannel _channel = MethodChannel("u/home_widget");

  /// The iOS app group, like "group.com.sinamn75.harakat".
  static String appGroup = "";

  static bool get isSupported => UApp.isAndroid || UApp.isIos;

  /// Draws the widget [kind] again with [entries], the oldest first.
  static Future<void> save(String kind, List<UHomeWidgetEntry> entries, {required ColorScheme scheme}) async {
    if (!isSupported) return;
    await _call("save", <String, Object?>{
      "kind": kind,
      "group": appGroup,
      "rtl": const <String>{"fa", "ar"}.contains(UApp.locale()),
      "background": scheme.surfaceContainer.toARGB32(),
      "ink": scheme.onSurface.toARGB32(),
      "muted": scheme.onSurfaceVariant.toARGB32(),
      "accent": scheme.secondary.toARGB32(),
      "off": scheme.surfaceContainerHighest.toARGB32(),
      "entries": <Map<String, Object?>>[for (final UHomeWidgetEntry entry in entries) entry.toMap()],
    });
  }

  /// Asks Android to put the widget on the home screen; false when the user has to do it by hand.
  static Future<bool> pin(String kind) async {
    if (!UApp.isAndroid) return false;
    return await _call("pin", <String, Object?>{"kind": kind}) ?? false;
  }

  static Future<bool?> _call(String method, Map<String, Object?> arguments) async {
    try {
      return await _channel.invokeMethod<bool>(method, arguments);
    } on PlatformException catch (e) {
      debugPrint("u/home_widget.$method failed: ${e.code} ${e.message ?? ""}");
      return null;
    }
  }
}

/// How a home screen widget looks, drawn inside the app.
class UHomeWidgetPreview extends StatelessWidget {
  const UHomeWidgetPreview(this.entry, {super.key});

  final UHomeWidgetEntry entry;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Widget words = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (entry.label.isNotEmpty) UTextBodySmall(entry.label, color: scheme.onSurfaceVariant, maxLines: 1),
        UTextTitleMedium(entry.title, fontWeight: FontWeight.w800, maxLines: 2),
        if (entry.text.isNotEmpty) UTextBodySmall(entry.text, color: scheme.onSurfaceVariant, maxLines: 2),
        if (entry.bars.isNotEmpty)
          Row(
            spacing: 6,
            children: <Widget>[
              for (final bool isDone in entry.bars)
                Expanded(
                  child: Container(height: 8, decoration: ShapeDecoration(shape: const StadiumBorder(), color: isDone ? scheme.secondary : scheme.surfaceContainerHighest)),
                ),
            ],
          ).pOnly(top: 10),
        if (entry.action.isNotEmpty) UTextLabelMedium(entry.action, color: scheme.secondary),
      ],
    );
    return Card(
      child: SizedBox(
        height: 150,
        child: Row(
          children: <Widget>[
            if (entry.image != null) Expanded(flex: 2, child: UImageMemory(entry.image!)),
            if (entry.title.isNotEmpty) Expanded(flex: 3, child: words.pDirectional(start: entry.image == null ? 0 : 8)),
          ],
        ).pAll(14),
      ),
    );
  }
}
