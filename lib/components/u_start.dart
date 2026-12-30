import "dart:ui" as ui;

import "package:u/utilities.dart";

/// The small mark of the maker and the name SinaMN75, the same in every app. `const UMakerSign()`
class UMakerSign extends StatelessWidget {
  const UMakerSign({super.key, this.height = 23, this.color});

  final double height;

  /// Default: the theme's onSurfaceVariant.
  final Color? color;

  /// The name is drawn as a shape, so it looks the same whatever the app's font is.
  static const String _svg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 155 32"><rect x="1.5" y="1.5" width="29" height="29" rx="8.5" fill="none" stroke="#000" stroke-width="3"/>
<path d="M10 10.5v5.500a6 6 0 0 0 12 0v-5.500" fill="none" stroke="#000" stroke-width="3" stroke-linecap="round"/>
<path transform="translate(43 24.4) scale(.739)" d="M13.88 -5.95Q13.88 -6.78 13.53 -7.38Q13.19 -7.98 12.23 -8.52Q11.27 -9.05 9.41 -9.62Q7.33 -10.3 5.59 -11.2Q3.86 -12.11 2.82 -13.45Q1.78 -14.78 1.78 -16.73Q1.78 -18.62 2.87 -20.05Q3.95 -21.48 5.85 -22.27Q7.75 -23.06 10.2 -23.06Q12.72 -23.06 14.59 -22.16Q16.47 -21.25 17.51 -19.67Q18.55 -18.09 18.55 -16.06H13.89Q13.89 -17.06 13.48 -17.82Q13.06 -18.58 12.23 -19.02Q11.39 -19.45 10.12 -19.45Q8.91 -19.45 8.09 -19.09Q7.28 -18.72 6.88 -18.1Q6.47 -17.48 6.47 -16.72Q6.47 -15.95 6.98 -15.36Q7.5 -14.77 8.51 -14.27Q9.52 -13.78 11 -13.33Q13.48 -12.58 15.16 -11.58Q16.84 -10.58 17.7 -9.22Q18.56 -7.86 18.56 -5.98Q18.56 -4 17.54 -2.59Q16.52 -1.17 14.66 -0.43Q12.81 0.31 10.31 0.31Q8.62 0.31 6.98 -0.13Q5.34 -0.58 4.01 -1.48Q2.67 -2.39 1.88 -3.8Q1.08 -5.2 1.08 -7.12H5.78Q5.78 -6.06 6.11 -5.33Q6.44 -4.59 7.04 -4.14Q7.64 -3.69 8.48 -3.48Q9.31 -3.28 10.31 -3.28Q11.53 -3.28 12.32 -3.62Q13.11 -3.97 13.49 -4.58Q13.88 -5.19 13.88 -5.95ZM26.2 -16.91V0H21.69V-16.91ZM21.41 -21.31Q21.41 -22.3 22.09 -22.94Q22.78 -23.58 23.94 -23.58Q25.08 -23.58 25.77 -22.94Q26.47 -22.3 26.47 -21.31Q26.47 -20.33 25.77 -19.69Q25.08 -19.05 23.94 -19.05Q22.78 -19.05 22.09 -19.69Q21.41 -20.33 21.41 -21.31ZM34.33 -13.3V0H29.83V-16.91H34.05ZM33.67 -9.05H32.45Q32.47 -11.55 33.3 -13.38Q34.12 -15.22 35.62 -16.22Q37.11 -17.22 39.09 -17.22Q40.69 -17.22 41.89 -16.6Q43.09 -15.98 43.77 -14.57Q44.44 -13.16 44.44 -10.78V0H39.91V-10.8Q39.91 -11.92 39.59 -12.55Q39.28 -13.17 38.68 -13.43Q38.08 -13.69 37.2 -13.69Q36.3 -13.69 35.63 -13.33Q34.97 -12.97 34.54 -12.34Q34.11 -11.7 33.89 -10.86Q33.67 -10.02 33.67 -9.05ZM56.98 -3.81V-11.34Q56.98 -12.55 56.38 -13.27Q55.78 -13.98 54.47 -13.98Q53.72 -13.98 53.17 -13.73Q52.62 -13.47 52.33 -12.99Q52.03 -12.52 52.03 -11.88H47.53Q47.53 -13.33 48.41 -14.54Q49.3 -15.75 50.91 -16.48Q52.53 -17.22 54.72 -17.22Q56.69 -17.22 58.22 -16.56Q59.75 -15.91 60.63 -14.59Q61.52 -13.28 61.52 -11.31V-4.08Q61.52 -2.69 61.69 -1.8Q61.86 -0.92 62.19 -0.27V0H57.64Q57.31 -0.69 57.15 -1.73Q56.98 -2.77 56.98 -3.81ZM57.58 -10.3 57.61 -7.75H55.09Q53.3 -7.75 52.48 -6.99Q51.66 -6.23 51.66 -5.06Q51.66 -4.19 52.25 -3.62Q52.84 -3.05 53.86 -3.05Q54.88 -3.05 55.62 -3.45Q56.38 -3.86 56.79 -4.45Q57.2 -5.05 57.22 -5.58L58.41 -3.67Q58.16 -3.03 57.73 -2.34Q57.3 -1.66 56.64 -1.05Q55.98 -0.45 55.06 -0.07Q54.14 0.31 52.88 0.31Q51.27 0.31 49.96 -0.34Q48.66 -0.98 47.9 -2.13Q47.14 -3.28 47.14 -4.75Q47.14 -7.39 49.11 -8.84Q51.08 -10.3 54.97 -10.3ZM67.41 -22.75H71.38L77.22 -6.05L83.06 -22.75H87.03L78.81 0H75.62ZM65.27 -22.75H69.22L69.94 -6.47V0H65.27ZM85.22 -22.75H89.19V0H84.5V-6.47ZM111.8 -22.75V0H107.11L97.97 -15.25V0H93.28V-22.75H97.97L107.12 -7.48V-22.75ZM130.84 -22.75V-20.33L122.05 0H117.3L126.09 -19.23H114.77V-22.75ZM137.98 -10.36 134.39 -11.22 135.69 -22.75H148.47V-19.11H139.39L138.83 -14.06Q139.28 -14.33 140.2 -14.63Q141.12 -14.94 142.27 -14.94Q144.47 -14.94 146.02 -14.03Q147.58 -13.12 148.4 -11.41Q149.22 -9.7 149.22 -7.3Q149.22 -5.28 148.38 -3.54Q147.55 -1.8 145.85 -0.74Q144.16 0.31 141.53 0.31Q140.06 0.31 138.7 -0.12Q137.33 -0.56 136.24 -1.42Q135.16 -2.28 134.51 -3.51Q133.86 -4.73 133.83 -6.31H138.3Q138.44 -4.84 139.29 -4.02Q140.14 -3.2 141.52 -3.2Q142.67 -3.2 143.37 -3.77Q144.06 -4.34 144.38 -5.33Q144.7 -6.31 144.7 -7.53Q144.7 -8.77 144.3 -9.68Q143.91 -10.59 143.1 -11.12Q142.3 -11.64 141.05 -11.64Q139.8 -11.64 139.12 -11.25Q138.44 -10.86 137.98 -10.36Z"/></svg>''';

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    _svg,
    height: height,
    semanticsLabel: "SinaMN75",
    colorFilter: ColorFilter.mode(color ?? Theme.of(context).colorScheme.onSurfaceVariant, BlendMode.srcIn),
  );
}

/// The smile-like line under the app's name, the same in every app. [progress] draws it from 0 to 1. `const UMakerArc()`
class UMakerArc extends StatelessWidget {
  const UMakerArc({super.key, this.width = 120, this.color, this.progress = 1});

  final double width;

  /// Default: the theme's secondary.
  final Color? color;
  final double progress;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(width, width / 5),
    painter: _UMakerArcPainter(color ?? Theme.of(context).colorScheme.secondary, progress),
  );
}

class _UMakerArcPainter extends CustomPainter {
  const _UMakerArcPainter(this.color, this.progress);

  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    canvas.scale(size.width / 200);
    final ui.PathMetric line =
        (Path()
              ..moveTo(12, 6)
              ..quadraticBezierTo(100, 46, 188, 6))
            .computeMetrics()
            .first;
    canvas.drawPath(
      line.extractPath(0, line.length * progress),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_UMakerArcPainter old) => old.color != color || old.progress != progress;
}

/// The first moment of an app: its logo, name and tagline, the arc that draws itself, and the maker's sign. Stands still with Reduce Motion.
/// `USplash(logo: AppImages.logo, name: U.s.habit, tagline: U.s.littleEveryDay)` and, in the controller, `USplash.open(const OnboardingPage())`
class USplash extends StatefulWidget {
  const USplash({required this.logo, required this.name, required this.tagline, super.key, this.logoSize = 101, this.wideLogoSize = 143});

  /// SVG asset of the logo.
  final String logo;
  final String name;
  final String tagline;
  final double logoSize;

  /// The logo's size on wide screens.
  final double wideLogoSize;

  /// Waits until the splash has been seen, then replaces it with [page].
  static Future<void> open(Widget page) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    final BuildContext? context = navigatorKey.currentContext;
    if (context == null || !context.mounted) return;
    final bool still = ULook.still(context);
    unawaited(UNavigator.offAll(page, duration: still ? Duration.zero : const Duration(milliseconds: 300)));
  }

  @override
  State<USplash> createState() => _USplashState();
}

class _USplashState extends UState<USplash> with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(vsync: this, duration: const Duration(milliseconds: 1050));
  late final Animation<double> _enter = CurvedAnimation(
    parent: _motion,
    curve: const Interval(0, 0.67, curve: Curves.easeOut),
  );
  late final Animation<double> _arc = CurvedAnimation(
    parent: _motion,
    curve: const Interval(0.14, 1, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    _start();
  }

  /// The motion waits for the logo, which takes a moment to arrive on the web.
  Future<void> _start() async {
    final SvgAssetLoader logo = SvgAssetLoader(widget.logo);
    try {
      await svg.cache.putIfAbsent(logo.cacheKey(null), () => logo.loadBytes(null));
    } finally {
      if (mounted) {
        if (ULook.still(context)) {
          _motion.value = 1;
        } else {
          unawaited(_motion.forward());
        }
      }
    }
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double logoSize = UOnboarding.isWide(context) ? widget.wideLogoSize : widget.logoSize;
    return _UStart(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
        child: Column(
          spacing: 18,
          children: <Widget>[
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: AnimatedBuilder(
                    animation: _motion,
                    builder: (BuildContext context, Widget? child) => Opacity(
                      opacity: _enter.value,
                      child: Transform.scale(scale: 0.92 + 0.08 * _enter.value, child: child),
                    ),
                    child: Column(
                      spacing: 18,
                      children: <Widget>[
                        SvgPicture.asset(widget.logo, width: logoSize, height: logoSize, excludeFromSemantics: true),
                        Semantics(header: true, child: UTextDisplayLarge(widget.name, textAlign: TextAlign.center, maxLines: 2)),
                        UTextTitleMedium(widget.tagline, textAlign: TextAlign.center, color: scheme.onSurfaceVariant, maxLines: 3),
                        AnimatedBuilder(
                          animation: _arc,
                          builder: (BuildContext context, Widget? _) => UMakerArc(progress: _arc.value),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48, child: Center(child: UMakerSign())),
          ],
        ),
      ),
    );
  }
}

/// One page of [UOnboarding]. [art] draws the picture for the given width: 330 on phones, 520 on wide screens.
class UOnboardingStep {
  const UOnboardingStep({required this.title, required this.text, required this.art});

  final String title;
  final String text;
  final Widget Function(double width) art;
}

/// The introduction of an app: a few pages with a picture, a title and a line, with dots, skip, next and previous. On phones the pages also
/// follow the finger; wide screens show the picture beside the words. The last page has two ways: [onDone] and [onSignIn].
class UOnboarding extends StatefulWidget {
  const UOnboarding({required this.steps, required this.doneTitle, required this.onDone, required this.onSignIn, super.key, this.onSkip});

  final List<UOnboardingStep> steps;

  /// The words of the last page's main button.
  final String doneTitle;
  final VoidCallback onDone;
  final VoidCallback onSignIn;

  /// Default: goes to the last page.
  final VoidCallback? onSkip;

  /// Whether the picture stands beside the words: on large screens, and in a window that is wider than tall.
  static bool isWide(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return size.width >= 840 || (size.width >= 640 && size.width > size.height);
  }

  @override
  State<UOnboarding> createState() => _UOnboardingState();
}

class _UOnboardingState extends UState<UOnboarding> {
  PageController _pages = PageController();
  int _page = 0;
  bool _isWide = false;

  int get _last => widget.steps.length - 1;

  bool get _still => ULook.still(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool wasWide = _isWide;
    _isWide = UOnboarding.isWide(context);
    // A window made narrow starts the sliding pages at the page that was open.
    if (wasWide && !_isWide) {
      _pages.dispose();
      _pages = PageController(initialPage: _page);
    }
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int page) {
    if (!_pages.hasClients) {
      setState(() => _page = page);
    } else if (_still) {
      _pages.jumpToPage(page);
    } else {
      _pages.animateToPage(page, duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) => _UStart(
    safe: false,
    child: _isWide ? _wide() : _phone(),
  );

  Widget _phone() => SafeArea(
    child: LayoutBuilder(
      builder: (BuildContext context, BoxConstraints box) {
        // The picture keeps the same height on every page, however many buttons the page has. Short screens leave room for the words first.
        final double artHeight = max(140, min(box.maxHeight * 0.51, box.maxHeight - 370));
        final double artWidth = box.maxWidth >= 600 ? 520 : 330;
        return Column(
          children: <Widget>[
            _top().pLTRB(20, 6, 20, 0),
            Expanded(
              child: PageView.builder(
                controller: _pages,
                itemCount: widget.steps.length,
                onPageChanged: (int page) => setState(() => _page = page),
                itemBuilder: (BuildContext context, int i) => SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      SizedBox(height: artHeight, width: double.infinity, child: _art(i, artWidth)),
                      _limited(_words(i).pLTRB(20, 12, 20, 8)),
                    ],
                  ),
                ),
              ),
            ),
            _limited(_buttons().pLTRB(20, 8, 20, 26)),
          ],
        );
      },
    ),
  );

  Widget _wide() {
    final Duration duration = _still ? Duration.zero : const Duration(milliseconds: 250);
    final double side = (width * 0.05).clamp(20, 90);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: ColoredBox(
            color: scheme.surfaceContainerHighest,
            child: AnimatedSwitcher(
              duration: duration,
              child: SizedBox.expand(key: ValueKey<int>(_page), child: _art(_page, 520).pAll(24)),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: side, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 18,
                children: <Widget>[
                  _top(),
                  _limited(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 18,
                      children: <Widget>[_words(_page), _buttons()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _limited(Widget child) => ConstrainedBox(constraints: const BoxConstraints(maxWidth: 460), child: child);

  /// The picture says nothing the words do not, so a screen reader passes over it.
  Widget _art(int i, double width) => ExcludeSemantics(
    child: Center(child: widget.steps[i].art(width).fit()),
  );

  Widget _top() => SizedBox(
    height: 48,
    child: Row(
      spacing: 6,
      children: <Widget>[
        for (int i = 0; i <= _last; i++)
          AnimatedContainer(
            duration: _still ? Duration.zero : const Duration(milliseconds: 200),
            width: i == _page ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(color: i == _page ? scheme.secondary : scheme.surfaceDim, borderRadius: BorderRadius.circular(4)),
          ),
        const Spacer(),
        if (_page < _last) _link(U.s.skip, widget.onSkip ?? () => _go(_last)),
      ],
    ),
  );

  Widget _words(int i) => SizedBox(
    width: double.infinity,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Semantics(header: true, child: UTextHeadlineMedium(widget.steps[i].title, maxLines: 4)),
        UTextBodyLarge(widget.steps[i].text, color: scheme.onSurfaceVariant, maxLines: 12),
      ],
    ),
  );

  Widget _buttons() {
    String title = U.s.continueText;
    VoidCallback onTap = () => _go(_page + 1);
    if (_page == _last) {
      title = widget.doneTitle;
      onTap = widget.onDone;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: <Widget>[
        FilledButton(
          onPressed: onTap,
          child: UTextLabelLarge(title, color: scheme.onPrimary, textAlign: TextAlign.center, maxLines: 2),
        ),
        if (_page == _last) _link(U.s.iHaveAnAccount, widget.onSignIn) else if (_page > 0) _link(U.s.previous, () => _go(_page - 1), color: scheme.onSurfaceVariant),
      ],
    );
  }

  Widget _link(String title, VoidCallback onTap, {Color? color}) => TextButton(
    onPressed: onTap,
    child: UTextLabelMedium(title, color: color ?? scheme.secondary, maxLines: 2),
  );
}

/// The page under [USplash] and [UOnboarding]: the app's background, with the system bars' icons readable on it.
class _UStart extends StatelessWidget {
  const _UStart({required this.child, this.safe = true});

  final Widget child;
  final bool safe;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
    child: UScaffold(body: safe ? SafeArea(child: child) : child),
  );
}
