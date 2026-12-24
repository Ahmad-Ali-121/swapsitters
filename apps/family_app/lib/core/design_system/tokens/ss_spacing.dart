/// The only gaps allowed in the app. A screen writes `SsSpacing.s16`,
/// never a loose number, so every screen has the same rhythm.
abstract final class SsSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double s56 = 56;

  /// Side padding of a phone screen.
  static const double screen = 20;
}

/// Corner roundness.
abstract final class SsRadius {
  /// Inputs, chips, buttons.
  static const double input = 12;

  /// Cards.
  static const double card = 16;

  /// Bottom sheets.
  static const double sheet = 24;
}
