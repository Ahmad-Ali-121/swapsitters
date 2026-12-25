import 'package:family_app/core/design_system/tokens/ss_colors.dart';
import 'package:family_app/core/design_system/tokens/ss_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Builds the app's ThemeData from the tokens. One recipe, two colour sets.
abstract final class SsTheme {
  static ThemeData light() => _build(SsColors.light, Brightness.light);
  static ThemeData dark() => _build(SsColors.dark, Brightness.dark);

  static ThemeData _build(SsColors c, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: c.primary,
      brightness: brightness,
    ).copyWith(
      primary: c.primary,
      secondary: c.coral,
      error: c.berry,
      surface: c.surface,
      onSurface: c.ink,
      outline: c.line,
    );

    final textTheme = _textTheme(c);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(SsRadius.input),
      borderSide: BorderSide(color: c.line),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: bodyFont,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.canvas,
      textTheme: textTheme,
      extensions: [c],
      appBarTheme: AppBarThemeData(
        backgroundColor: c.canvas,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: c.surfaceAlt,
        hintStyle: textTheme.bodyLarge?.copyWith(color: c.muted),
        errorStyle: textTheme.bodySmall?.copyWith(color: c.berry),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: SsSpacing.s16,
          vertical: SsSpacing.s16,
        ),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: c.primary, width: 2),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: c.berry),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: c.berry, width: 2),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.line, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: c.coral),
    );
  }

  /// Font for headings. The files are in assets/fonts, listed in pubspec.yaml.
  static const headingFont = 'PlusJakartaSans';

  /// Font for body text, labels and buttons.
  static const bodyFont = 'Inter';

  /// Sizes and weights from the design spec (size / line height).
  static TextTheme _textTheme(SsColors c) {
    TextStyle style(
      double size,
      double lineHeight,
      FontWeight weight, {
      String family = bodyFont,
    }) {
      return TextStyle(
        fontFamily: family,
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        color: c.ink,
      );
    }

    return TextTheme(
      headlineLarge: style(32, 40, FontWeight.w700, family: headingFont), // Display
      headlineMedium: style(24, 32, FontWeight.w700, family: headingFont), // Title L
      titleLarge: style(20, 28, FontWeight.w600, family: headingFont), // Title M
      titleMedium: style(17, 24, FontWeight.w600, family: headingFont), // Title S
      bodyLarge: style(16, 24, FontWeight.w400), // Body L
      bodyMedium: style(14, 20, FontWeight.w400), // Body M
      labelLarge: style(13, 18, FontWeight.w600), // Label
      bodySmall: style(12, 16, FontWeight.w500), // Caption
    );
  }
}
