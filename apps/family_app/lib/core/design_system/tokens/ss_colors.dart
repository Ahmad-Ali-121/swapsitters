import 'package:material_ui/material_ui.dart';

/// Every colour in the app, by name. Screens never write a hex code:
/// they ask for `context.colors.coral`.
///
/// It is a ThemeExtension, so the values change by themselves between the
/// light and the dark theme.
@immutable
class SsColors extends ThemeExtension<SsColors> {
  const SsColors({
    required this.ink,
    required this.primary,
    required this.coral,
    required this.sage,
    required this.sun,
    required this.berry,
    required this.canvas,
    required this.surface,
    required this.surfaceAlt,
    required this.line,
    required this.muted,
  });

  /// Main text.
  final Color ink;

  /// Links, selected states, focus rings.
  final Color primary;

  /// Brand accent and the main button.
  final Color coral;

  /// Success, confirmed, available.
  final Color sage;

  /// Warnings, holds, pending.
  final Color sun;

  /// Errors, disputes, cancellations.
  final Color berry;

  /// App background.
  final Color canvas;

  /// Cards and sheets.
  final Color surface;

  /// Inputs, chips, secondary cards.
  final Color surfaceAlt;

  /// Borders and dividers.
  final Color line;

  /// Secondary text.
  final Color muted;

  static const light = SsColors(
    ink: Color(0xFF1F2A44),
    primary: Color(0xFF2F4BCB),
    coral: Color(0xFFFF7A59),
    sage: Color(0xFF5FA08C),
    sun: Color(0xFFF2B731),
    berry: Color(0xFFD2416E),
    canvas: Color(0xFFFAF7F2),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFF2EEE7),
    line: Color(0xFFE5DFD5),
    muted: Color(0xFF6B7280),
  );

  static const dark = SsColors(
    ink: Color(0xFFE9EDF5),
    primary: Color(0xFF8EA2FF),
    coral: Color(0xFFFF9478),
    sage: Color(0xFF7CC2AC),
    sun: Color(0xFFF6CA5E),
    berry: Color(0xFFF07397),
    canvas: Color(0xFF111522),
    surface: Color(0xFF1A2033),
    surfaceAlt: Color(0xFF232A40),
    line: Color(0xFF2E3650),
    muted: Color(0xFF9AA3B8),
  );

  @override
  SsColors copyWith({
    Color? ink,
    Color? primary,
    Color? coral,
    Color? sage,
    Color? sun,
    Color? berry,
    Color? canvas,
    Color? surface,
    Color? surfaceAlt,
    Color? line,
    Color? muted,
  }) {
    return SsColors(
      ink: ink ?? this.ink,
      primary: primary ?? this.primary,
      coral: coral ?? this.coral,
      sage: sage ?? this.sage,
      sun: sun ?? this.sun,
      berry: berry ?? this.berry,
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      line: line ?? this.line,
      muted: muted ?? this.muted,
    );
  }

  /// Flutter calls this while it animates from one theme to the other.
  @override
  SsColors lerp(SsColors? other, double t) {
    if (other == null) return this;
    return SsColors(
      ink: Color.lerp(ink, other.ink, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      coral: Color.lerp(coral, other.coral, t)!,
      sage: Color.lerp(sage, other.sage, t)!,
      sun: Color.lerp(sun, other.sun, t)!,
      berry: Color.lerp(berry, other.berry, t)!,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      line: Color.lerp(line, other.line, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
    );
  }
}

/// Lets any widget write `context.colors.coral`.
extension SsColorsContext on BuildContext {
  SsColors get colors {
    final theme = Theme.of(this);
    // A screen shown without our theme (some tests do this) still works.
    return theme.extension<SsColors>() ??
        (theme.brightness == Brightness.dark ? SsColors.dark : SsColors.light);
  }
}
