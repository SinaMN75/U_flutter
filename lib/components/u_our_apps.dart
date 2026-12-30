import "package:u/utilities.dart";

/// The apps of the maker, read from the server, so a new app shows up without an update. `UOurAppsList(thisApp: U.s.moveApp)`
class UOurAppsList extends StatelessWidget {
  const UOurAppsList({super.key, this.thisApp});

  /// The name of the open app, as the server writes it.
  final String? thisApp;

  static const Map<String, TagLanguage> _languages = <String, TagLanguage>{"fa": TagLanguage.persian, "en": TagLanguage.english, "tr": TagLanguage.turkish, "ar": TagLanguage.arabic};

  static Future<List<UContentItem>> load() async {
    final TagLanguage language = _languages[UApp.locale()] ?? TagLanguage.english;
    final (UResponse<List<UContentResponse>>? ok, UEmptyResponse? refused, String? exception) = await UServices.content.read(
      p: UContentReadParams(tags: <int>[TagContent.ourApps.number], language: language, pageSize: 1, pageNumber: 1),
    );
    if (ok == null) throw Exception(refused?.message ?? exception);
    return (ok.result?.firstOrNull?.jsonData.items ?? <UContentItem>[])..sort((UContentItem a, UContentItem b) => (a.order ?? 0).compareTo(b.order ?? 0));
  }

  @override
  Widget build(BuildContext context) => UAsyncBuilder<List<UContentItem>>(
    load: load,
    builder: (BuildContext context, List<UContentItem> apps) => Column(
      children: <Widget>[for (final UContentItem app in apps) _row(context, app).pOnly(bottom: 10)],
    ),
  );

  Widget _row(BuildContext context, UContentItem app) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isOpen = app.title == thisApp;
    final bool isOut = !app.link.isNullOrEmpty();
    String? state;
    if (isOpen) {
      state = U.s.thisApp;
    } else if (!isOut) {
      state = U.s.soon;
    }
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isOut && !isOpen ? () => ULaunch.url(app.link!) : null,
        child: Row(
          children: <Widget>[
            UImage(app.iconBase64 ?? "", width: 48, height: 48, borderRadius: 12).pDirectional(end: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  UTextTitleSmall(app.title ?? "", fontWeight: FontWeight.w700, maxLines: 1),
                  UTextBodySmall(app.subTitle ?? "", color: scheme.onSurfaceVariant, maxLines: 3),
                ],
              ),
            ),
            if (state != null) UTextLabelSmall(state, color: isOpen ? scheme.secondary : scheme.onSurfaceVariant).pDirectional(start: 8),
            if (state == null) Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
          ],
        ).pSymmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}
