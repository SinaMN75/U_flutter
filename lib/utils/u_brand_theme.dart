import "package:u/utilities.dart";

/// Builds the whole theme of an app from its few colors, corners and fonts, for apps that share one layout but not one look.
/// `const UBrandTheme(brightness: Brightness.light, background: AppColors.background, …).data`
class UBrandTheme {
  const UBrandTheme({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.surfaceHigh,
    required this.line,
    required this.ink,
    required this.muted,
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.error,
    required this.errorTint,
    required this.font,
    this.displayFont,
    this.fallbackFonts = const <String>[],
    this.displayScale = 1,
    this.titleWeight = FontWeight.w700,
    this.radius = 12,
    this.buttonRadius = 12,
  });

  final Brightness brightness;
  final Color background;

  /// Cards.
  final Color surface;

  /// Soft buttons and the picture side of wide pages.
  final Color surfaceHigh;
  final Color line;
  final Color ink;
  final Color muted;

  /// Main buttons.
  final Color primary;
  final Color onPrimary;

  /// Links and marks on the background.
  final Color accent;
  final Color error;
  final Color errorTint;
  final String font;

  /// The font of titles. Default: [font].
  final String? displayFont;

  /// Fonts for the letters [font] and [displayFont] lack.
  final List<String> fallbackFonts;

  /// Makes titles larger, for display fonts that look small.
  final double displayScale;
  final FontWeight titleWeight;
  final double radius;
  final double buttonRadius;

  ThemeData get data {
    final ColorScheme scheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      secondary: accent,
      onSecondary: background,
      error: error,
      onError: background,
      errorContainer: errorTint,
      onErrorContainer: error,
      surface: background,
      onSurface: ink,
      onSurfaceVariant: muted,
      outline: line,
      outlineVariant: line,
      surfaceContainerLow: surface,
      surfaceContainer: surface,
      surfaceContainerHigh: surfaceHigh,
      surfaceContainerHighest: surfaceHigh,
      surfaceDim: brightness == Brightness.dark ? surfaceHigh : line,
      inverseSurface: ink,
      onInverseSurface: background,
    );
    TextStyle style(double size, FontWeight weight, double height) => TextStyle(
      fontFamily: font,
      fontFamilyFallback: fallbackFonts,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: 0,
      color: ink,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    TextStyle title(double size, double height) => style((size * displayScale).roundToDouble(), titleWeight, height).copyWith(
      fontFamily: displayFont ?? font,
      fontFamilyFallback: <String>[if (displayFont != null) font, ...fallbackFonts],
    );
    OutlineInputBorder field(Color color, [double width = 1]) => OutlineInputBorder(borderRadius: BorderRadius.circular(buttonRadius), borderSide: BorderSide(color: color, width: width));
    final OutlinedBorder buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(buttonRadius));
    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      visualDensity: VisualDensity.standard,
      fontFamily: font,
      fontFamilyFallback: fallbackFonts,
      dividerTheme: DividerThemeData(color: line, space: 0, thickness: 1),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius + 4)),
      ),
      textTheme: TextTheme(
        displayLarge: title(40, 1.4),
        displayMedium: title(34, 1.4),
        displaySmall: title(29, 1.5),
        headlineLarge: title(29, 1.5),
        headlineMedium: title(26, 1.6),
        headlineSmall: title(22, 1.6),
        titleLarge: title(19, 1.6),
        titleMedium: style(17, FontWeight.w500, 1.6),
        titleSmall: style(15, FontWeight.w600, 1.6),
        bodyLarge: style(16, FontWeight.w400, 1.95),
        bodyMedium: style(15, FontWeight.w400, 1.95),
        bodySmall: style(14, FontWeight.w400, 1.7),
        labelLarge: style(17, FontWeight.w700, 1.4),
        labelMedium: style(15, FontWeight.w600, 1.4),
        labelSmall: style(13, FontWeight.w600, 1.4),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        constraints: const BoxConstraints(minHeight: 54),
        border: field(line),
        enabledBorder: field(line),
        disabledBorder: field(line),
        focusedBorder: field(accent, 2),
        errorBorder: field(error, 2),
        focusedErrorBorder: field(error, 2),
        labelStyle: style(15, FontWeight.w500, 1.6).copyWith(color: muted),
        errorStyle: style(13, FontWeight.w500, 1.6).copyWith(color: error),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 56),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
          shape: buttonShape,
          textStyle: style(17, FontWeight.w700, 1.4),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          minimumSize: const Size(48, 44),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          shape: buttonShape,
          textStyle: style(15, FontWeight.w600, 1.4),
        ),
      ),
    );
  }
}
