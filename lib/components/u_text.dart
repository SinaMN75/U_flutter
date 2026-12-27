import "package:u/utilities.dart";

/// Shared base for every `UText*` variant. Holds all customizable styling
/// (everything except `fontSize`, which is fixed by the theme text style each
/// variant resolves via [_baseStyle]) and centralizes the Text/SelectableText
/// build logic so the behavior stays identical across all variants.
abstract class _UText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final String? fontFamily;
  final double? letterSpacing;
  final double? wordSpacing;
  final double? height;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;
  final TextBaseline? textBaseline;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;
  final StrutStyle? strutStyle;
  final TextScaler? textScaler;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final String? semanticsLabel;
  final List<Shadow>? shadows;
  final List<FontFeature>? fontFeatures;
  final List<FontVariation>? fontVariations;
  final Paint? foreground;
  final Paint? background;
  final Color? selectionColor;
  final TextDirection? textDirection;
  final TextLeadingDistribution? leadingDistribution;
  final bool selectable;
  final GestureTapCallback? onTap;
  final VoidCallback? onPress;
  final GestureLongPressCallback? onLongPress;
  final GestureTapCallback? onDoubleTap;
  final bool splash;
  final Color? splashColor;
  final Color? highlightColor;
  final Color? hoverColor;
  final double? pressedScale;
  final MouseCursor? cursor;
  final ValueChanged<bool>? onHover;
  final EdgeInsetsGeometry? margin;
  final double? opacity;
  final String? tooltip;
  final String? heroTag;
  final bool visible;
  final BoxFit? fit;
  final AlignmentGeometry fitAlignment;
  final double? scale;
  final double? rotate;
  final Offset? translate;
  final bool center;
  final bool safeArea;
  final int? expanded;
  final int? flexible;
  final bool positioned;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;
  final double? positionedWidth;
  final double? positionedHeight;

  const _UText(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.fontFamily,
    this.letterSpacing,
    this.wordSpacing,
    this.height,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.textBaseline,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.softWrap,
    this.strutStyle,
    this.textScaler,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.semanticsLabel,
    this.shadows,
    this.fontFeatures,
    this.fontVariations,
    this.foreground,
    this.background,
    this.selectionColor,
    this.textDirection,
    this.leadingDistribution,
    this.selectable = false,
    this.onTap,
    this.onPress,
    this.onLongPress,
    this.onDoubleTap,
    this.splash = false,
    this.splashColor,
    this.highlightColor,
    this.hoverColor,
    this.pressedScale,
    this.cursor,
    this.onHover,
    this.margin,
    this.opacity,
    this.tooltip,
    this.heroTag,
    this.visible = true,
    this.fit,
    this.fitAlignment = Alignment.center,
    this.scale,
    this.rotate,
    this.translate,
    this.center = false,
    this.safeArea = false,
    this.expanded,
    this.flexible,
    this.positioned = false,
    this.left,
    this.top,
    this.right,
    this.bottom,
    this.positionedWidth,
    this.positionedHeight,
  });

  /// The theme text style (and therefore the fixed font size) for this variant.
  TextStyle _baseStyle(BuildContext context);

  Widget _wrap(Widget child) => uWrap(
    child,
    onTap: onTap,
    onPress: onPress,
    onLongPress: onLongPress,
    onDoubleTap: onDoubleTap,
    splash: splash,
    splashColor: splashColor,
    highlightColor: highlightColor,
    hoverColor: hoverColor,
    pressedScale: pressedScale,
    cursor: cursor,
    onHover: onHover,
    margin: margin,
    opacity: opacity,
    tooltip: tooltip,
    heroTag: heroTag,
    visible: visible,
    fit: fit,
    fitAlignment: fitAlignment,
    scale: scale,
    rotate: rotate,
    translate: translate,
    center: center,
    safeArea: safeArea,
    expanded: expanded,
    flexible: flexible,
    positioned: positioned,
    left: left,
    top: top,
    right: right,
    bottom: bottom,
    positionedWidth: positionedWidth,
    positionedHeight: positionedHeight,
  );

  @override
  Widget build(BuildContext context) {
    // Merge the caller's overrides onto the variant's theme style once.
    final TextStyle style = _baseStyle(context).copyWith(
      color: color,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      wordSpacing: wordSpacing,
      height: height,
      decoration: decoration,
      decorationColor: decorationColor,
      decorationStyle: decorationStyle,
      decorationThickness: decorationThickness,
      textBaseline: textBaseline,
      shadows: shadows,
      fontFeatures: fontFeatures,
      fontVariations: fontVariations,
      foreground: foreground,
      background: background,
      leadingDistribution: leadingDistribution ?? TextLeadingDistribution.proportional,
    );

    if (selectable) {
      return _wrap(
        SelectableText(
          text,
          textAlign: textAlign,
          minLines: maxLines == null ? null : 1, // without it a short text takes the height of all its lines
          maxLines: maxLines,
          textDirection: textDirection,
          strutStyle: strutStyle,
          textScaler: textScaler,
          textWidthBasis: textWidthBasis ?? TextWidthBasis.parent,
          textHeightBehavior: textHeightBehavior,
          semanticsLabel: semanticsLabel,
          // Respect the caller's overflow instead of forcing ellipsis.
          style: style.copyWith(overflow: overflow ?? TextOverflow.ellipsis),
        ),
      );
    }

    return _wrap(
      Text(
        text,
        textAlign: textAlign,
        overflow: overflow ?? TextOverflow.ellipsis,
        maxLines: maxLines,
        softWrap: softWrap,
        semanticsLabel: semanticsLabel,
        textDirection: textDirection,
        strutStyle: strutStyle,
        textScaler: textScaler,
        textWidthBasis: textWidthBasis ?? TextWidthBasis.parent,
        textHeightBehavior: textHeightBehavior,
        selectionColor: selectionColor,
        style: style,
      ),
    );
  }
}

/// Theme-styled text with inline spans and widgets, such as links inside a sentence.
class UTextRich extends StatelessWidget {
  const UTextRich(this.span, {super.key, this.style, this.textAlign});

  final InlineSpan span;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => Text.rich(
    span,
    style: style ?? Theme.of(context).textTheme.bodyMedium,
    textAlign: textAlign,
  );
}

/// Text in the theme's displayLarge style with color/weight/lines options. `UTextDisplayLarge("Welcome")`
class UTextDisplayLarge extends _UText {
  const UTextDisplayLarge(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.displayLarge!;
}

/// Text in displayMedium style. `UTextDisplayMedium("1,250")`
class UTextDisplayMedium extends _UText {
  const UTextDisplayMedium(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.displayMedium!;
}

/// Text in displaySmall style.
class UTextDisplaySmall extends _UText {
  const UTextDisplaySmall(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.displaySmall!;
}

/// Text in headlineLarge style.
class UTextHeadlineLarge extends _UText {
  const UTextHeadlineLarge(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.headlineLarge!;
}

/// Text in headlineMedium style.
class UTextHeadlineMedium extends _UText {
  const UTextHeadlineMedium(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.headlineMedium!;
}

/// Text in headlineSmall style.
class UTextHeadlineSmall extends _UText {
  const UTextHeadlineSmall(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.headlineSmall!;
}

/// Text in titleLarge style (page/card titles). `UTextTitleLarge("Orders")`
class UTextTitleLarge extends _UText {
  const UTextTitleLarge(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.titleLarge!;
}

/// Text in titleMedium style.
class UTextTitleMedium extends _UText {
  const UTextTitleMedium(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.titleMedium!;
}

/// Text in titleSmall style.
class UTextTitleSmall extends _UText {
  const UTextTitleSmall(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.titleSmall!;
}

/// Text in bodyLarge style.
class UTextBodyLarge extends _UText {
  const UTextBodyLarge(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.bodyLarge!;
}

/// Text in bodyMedium style (normal text). `UTextBodyMedium(description, maxLines: 2)`
class UTextBodyMedium extends _UText {
  const UTextBodyMedium(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.bodyMedium!;
}

/// Text in bodySmall style (secondary text).
class UTextBodySmall extends _UText {
  const UTextBodySmall(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.bodySmall!;
}

/// Text in labelLarge style (buttons).
class UTextLabelLarge extends _UText {
  const UTextLabelLarge(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.labelLarge!;
}

/// Text in labelMedium style.
class UTextLabelMedium extends _UText {
  const UTextLabelMedium(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.labelMedium!;
}

/// Text in labelSmall style (captions).
class UTextLabelSmall extends _UText {
  const UTextLabelSmall(
    super.text, {
    super.key,
    super.color,
    super.fontWeight,
    super.fontStyle,
    super.fontFamily,
    super.letterSpacing,
    super.wordSpacing,
    super.height,
    super.decoration,
    super.decorationColor,
    super.decorationStyle,
    super.decorationThickness,
    super.textBaseline,
    super.textAlign,
    super.overflow,
    super.maxLines,
    super.softWrap,
    super.strutStyle,
    super.textScaler,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.semanticsLabel,
    super.shadows,
    super.fontFeatures,
    super.fontVariations,
    super.foreground,
    super.background,
    super.selectionColor,
    super.textDirection,
    super.leadingDistribution,
    super.onTap,
    super.onPress,
    super.onLongPress,
    super.onDoubleTap,
    super.splash = false,
    super.splashColor,
    super.highlightColor,
    super.hoverColor,
    super.pressedScale,
    super.cursor,
    super.onHover,
    super.margin,
    super.opacity,
    super.tooltip,
    super.heroTag,
    super.visible = true,
    super.fit,
    super.fitAlignment = Alignment.center,
    super.scale,
    super.rotate,
    super.translate,
    super.center = false,
    super.safeArea = false,
    super.expanded,
    super.flexible,
    super.positioned = false,
    super.left,
    super.top,
    super.right,
    super.bottom,
    super.positionedWidth,
    super.positionedHeight,
    super.selectable = false,
  });

  @override
  TextStyle _baseStyle(BuildContext context) => Theme.of(context).textTheme.labelSmall!;
}

/// Counts from 0 up to [value] when shown (dashboards, balances). `UAnimatedCounter(value: 1250, builder: (c, v) => Text(v.toInt().separate3By3()))`
class UAnimatedCounter extends StatelessWidget {
  const UAnimatedCounter({
    required this.value,
    required this.builder,
    super.key,
    this.duration = const Duration(milliseconds: 1500),
  });

  /// Current value.
  final double value;

  /// Builds the text for the current animated number.
  final Widget Function(BuildContext context, double value) builder;

  /// How long it lasts.
  final Duration duration;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween<double>(begin: 0, end: value),
    duration: duration,
    curve: Curves.easeOutCubic,
    builder: (BuildContext context, double v, Widget? child) => builder(context, v),
  );
}
