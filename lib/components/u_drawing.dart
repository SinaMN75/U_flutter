import "package:u/utilities.dart";

/// A word on a [UDrawing], placed with the drawing's own numbers: [y] is the baseline, and [x] the left edge, the middle or the right edge by [align].
class UDrawingLabel {
  const UDrawingLabel(this.text, this.x, this.y, this.size, {this.weight = FontWeight.w500, this.color, this.align = TextAlign.center, this.maxWidth, this.fontFamily});

  final String text;
  final num x;
  final num y;
  final double size;
  final FontWeight weight;
  final Color? color;
  final TextAlign align;

  /// A longer word is written smaller, because some languages need more room than others.
  final double? maxWidth;
  final String? fontFamily;
}

/// An SVG picture with words drawn over it, so the words follow the app's language and font. [size] is the picture's viewBox.
/// `UDrawing(AppImages.chart, size: const Size(300, 200), width: 260, labels: <UDrawingLabel>[UDrawingLabel(U.s.today, 40, 190, 14)])`
class UDrawing extends StatelessWidget {
  const UDrawing(this.asset, {required this.size, required this.width, super.key, this.labels = const <UDrawingLabel>[]});

  final String asset;
  final Size size;
  final double width;
  final List<UDrawingLabel> labels;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: width * size.height / size.width,
    child: CustomPaint(
      foregroundPainter: _UDrawingLabels(labels, width / size.width, DefaultTextStyle.of(context).style, Directionality.of(context)),
      child: SvgPicture.asset(asset, fit: BoxFit.fill, excludeFromSemantics: true),
    ),
  );
}

class _UDrawingLabels extends CustomPainter {
  const _UDrawingLabels(this.labels, this.scale, this.style, this.direction);

  final List<UDrawingLabel> labels;
  final double scale;
  final TextStyle style;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(scale);
    for (final UDrawingLabel label in labels) {
      TextPainter painter = _lay(label, label.size);
      final double? maxWidth = label.maxWidth;
      if (maxWidth != null && painter.width > maxWidth) {
        final double smaller = label.size * maxWidth / painter.width;
        painter.dispose();
        painter = _lay(label, smaller);
      }
      double left = label.x.toDouble();
      if (label.align == TextAlign.center) left = label.x - painter.width / 2;
      if (label.align == TextAlign.right) left = label.x - painter.width;
      painter
        ..paint(canvas, Offset(left, label.y - painter.computeDistanceToActualBaseline(TextBaseline.alphabetic)))
        ..dispose();
    }
  }

  TextPainter _lay(UDrawingLabel label, double size) => TextPainter(
    text: TextSpan(
      text: label.text,
      style: style.copyWith(fontSize: size, fontWeight: label.weight, color: label.color, fontFamily: label.fontFamily, height: 1),
    ),
    textDirection: direction,
  )..layout();

  @override
  bool shouldRepaint(_UDrawingLabels old) => old.labels != labels || old.scale != scale || old.style != style || old.direction != direction;
}

/// A word that belongs to a drawing: its [size] is part of the picture, so it does not grow with the phone's text size.
/// `UDrawingText(U.s.today, size: 17, weight: FontWeight.w700)`
class UDrawingText extends StatelessWidget {
  const UDrawingText(this.text, {required this.size, super.key, this.weight = FontWeight.w400, this.color, this.height = 1.7, this.align, this.fontFamily});

  final String text;
  final double size;
  final FontWeight weight;
  final Color? color;
  final double height;
  final TextAlign? align;
  final String? fontFamily;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: align,
    textScaler: TextScaler.noScaling,
    style: TextStyle(fontSize: size, fontWeight: weight, color: color, height: height, fontFamily: fontFamily, leadingDistribution: TextLeadingDistribution.even),
  );
}
