import "dart:ui" as ui;

import "package:u/utilities.dart";

/// The mark of the maker, the seven stars of the Big Dipper, and the name Sevenlit, the same in every app. `const UMakerSign()`
class UMakerSign extends StatelessWidget {
  const UMakerSign({super.key, this.height = 23, this.color});

  final double height;

  /// Default: the theme's onSurfaceVariant.
  final Color? color;

  /// The name is drawn as a shape, so it looks the same whatever the app's font is.
  static const String _svg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 131 32"><circle cx="2.6" cy="9.8" r="2.1"/><circle cx="8.6" cy="7.8" r="2.1"/><circle cx="13.9" cy="10.9" r="2.1"/><circle cx="19.1" cy="13.3" r="2.1"/><circle cx="20.3" cy="19.7" r="2.1"/><circle cx="28.6" cy="21" r="2.1"/><circle cx="30.6" cy="13.6" r="2.9"/>
<path transform="translate(41 24.4)" d="M10.25 -4.50Q10.25 -5.07 10.01 -5.50Q9.76 -5.93 9.08 -6.31Q8.40 -6.69 7.07 -7.12Q5.54 -7.63 4.22 -8.31Q2.91 -8.99 2.10 -10.01Q1.30 -11.03 1.30 -12.53Q1.30 -13.97 2.13 -15.04Q2.96 -16.11 4.42 -16.71Q5.88 -17.30 7.75 -17.30Q9.62 -17.30 11.04 -16.63Q12.47 -15.97 13.27 -14.78Q14.06 -13.59 14.06 -12.02L10.27 -12.02Q10.27 -12.71 9.98 -13.25Q9.69 -13.78 9.11 -14.09Q8.53 -14.39 7.66 -14.39Q6.82 -14.39 6.25 -14.14Q5.68 -13.89 5.40 -13.45Q5.11 -13.02 5.11 -12.50Q5.11 -11.96 5.49 -11.54Q5.87 -11.12 6.60 -10.78Q7.34 -10.43 8.38 -10.10Q10.21 -9.53 11.47 -8.77Q12.74 -8.02 13.40 -6.98Q14.06 -5.94 14.06 -4.52Q14.06 -3.01 13.29 -1.95Q12.52 -0.88 11.12 -0.32Q9.71 0.23 7.82 0.23Q6.53 0.23 5.27 -0.10Q4.02 -0.43 3.01 -1.12Q1.99 -1.82 1.39 -2.89Q0.79 -3.96 0.79 -5.44L4.61 -5.44Q4.61 -4.66 4.83 -4.13Q5.05 -3.60 5.47 -3.27Q5.88 -2.94 6.48 -2.80Q7.08 -2.66 7.82 -2.66Q8.67 -2.66 9.21 -2.90Q9.74 -3.14 10 -3.56Q10.25 -3.98 10.25 -4.50ZM22.29 0.23Q20.27 0.23 18.84 -0.60Q17.40 -1.43 16.64 -2.83Q15.87 -4.23 15.87 -5.92L15.87 -6.36Q15.87 -8.25 16.57 -9.73Q17.26 -11.21 18.62 -12.06Q19.97 -12.91 21.89 -12.91Q23.70 -12.91 24.96 -12.15Q26.23 -11.38 26.90 -9.98Q27.56 -8.59 27.56 -6.70L27.56 -5.20L17.34 -5.20L17.34 -7.56L23.98 -7.56L23.98 -7.84Q23.98 -8.51 23.74 -9.01Q23.50 -9.52 23.03 -9.79Q22.57 -10.07 21.87 -10.07Q20.99 -10.07 20.48 -9.57Q19.97 -9.08 19.76 -8.24Q19.55 -7.41 19.55 -6.36L19.55 -5.92Q19.55 -4.93 19.91 -4.19Q20.26 -3.45 20.93 -3.02Q21.60 -2.60 22.52 -2.60Q23.39 -2.60 24.18 -2.94Q24.96 -3.27 25.54 -3.98L27.25 -2.03Q26.66 -1.18 25.40 -0.47Q24.13 0.23 22.29 0.23ZM33.97 -2.59L36.62 -12.68L40.47 -12.68L36.26 -0L33.95 -0ZM32.26 -12.68L34.90 -2.58L34.92 -0L32.61 -0L28.41 -12.68ZM47.98 0.23Q45.96 0.23 44.53 -0.60Q43.09 -1.43 42.32 -2.83Q41.56 -4.23 41.56 -5.92L41.56 -6.36Q41.56 -8.25 42.25 -9.73Q42.95 -11.21 44.31 -12.06Q45.66 -12.91 47.58 -12.91Q49.39 -12.91 50.65 -12.15Q51.92 -11.38 52.58 -9.98Q53.25 -8.59 53.25 -6.70L53.25 -5.20L43.03 -5.20L43.03 -7.56L49.67 -7.56L49.67 -7.84Q49.67 -8.51 49.43 -9.01Q49.19 -9.52 48.72 -9.79Q48.26 -10.07 47.56 -10.07Q46.68 -10.07 46.17 -9.57Q45.66 -9.08 45.45 -8.24Q45.24 -7.41 45.24 -6.36L45.24 -5.92Q45.24 -4.93 45.59 -4.19Q45.95 -3.45 46.62 -3.02Q47.29 -2.60 48.21 -2.60Q49.08 -2.60 49.87 -2.94Q50.65 -3.27 51.22 -3.98L52.94 -2.03Q52.35 -1.18 51.08 -0.47Q49.82 0.23 47.98 0.23ZM58.81 -9.97L58.81 -0L55.14 -0L55.14 -12.68L58.59 -12.68ZM58.33 -6.79L57.41 -6.76Q57.41 -8.68 58.03 -10.05Q58.64 -11.43 59.75 -12.17Q60.86 -12.91 62.34 -12.91Q63.53 -12.91 64.43 -12.45Q65.34 -11.98 65.83 -10.91Q66.33 -9.84 66.33 -8.04L66.33 -0L62.65 -0L62.65 -8.05Q62.65 -8.85 62.43 -9.28Q62.21 -9.71 61.78 -9.89Q61.35 -10.07 60.74 -10.07Q60.10 -10.07 59.64 -9.81Q59.18 -9.56 58.89 -9.12Q58.60 -8.67 58.46 -8.07Q58.33 -7.48 58.33 -6.79ZM72.78 -18L72.78 -0L69.11 -0L69.11 -18ZM79.46 -12.68L79.46 -0L75.79 -0L75.79 -12.68ZM75.57 -15.96Q75.57 -16.76 76.13 -17.27Q76.69 -17.78 77.61 -17.78Q78.52 -17.78 79.09 -17.27Q79.66 -16.76 79.66 -15.96Q79.66 -15.18 79.09 -14.67Q78.52 -14.16 77.61 -14.16Q76.69 -14.16 76.13 -14.67Q75.57 -15.18 75.57 -15.96ZM88.73 -12.68L88.73 -10.11L81.20 -10.11L81.20 -12.68ZM82.93 -15.82L86.60 -15.82L86.60 -3.97Q86.60 -3.45 86.72 -3.16Q86.85 -2.88 87.15 -2.77Q87.44 -2.66 87.90 -2.66Q88.22 -2.66 88.46 -2.68Q88.69 -2.71 88.89 -2.74L88.89 -0.09Q88.42 0.06 87.90 0.15Q87.37 0.23 86.75 0.23Q85.56 0.23 84.70 -0.15Q83.84 -0.54 83.38 -1.38Q82.93 -2.21 82.93 -3.56Z"/></svg>''';

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    _svg,
    height: height,
    semanticsLabel: "Sevenlit",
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
