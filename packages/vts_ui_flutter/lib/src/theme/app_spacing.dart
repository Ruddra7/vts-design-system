/// Spacing scale, border radius, elevation levels and animation durations
/// for the VTS mobile design system.
abstract final class AppSpacing {
  // ── Spacing scale (dp) ────────────────────────────────────────────────
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xl2 = 24.0;
  static const double xl3 = 32.0;
  static const double xl4 = 48.0;

  // ── Page padding ──────────────────────────────────────────────────────
  static const double pagePaddingH = 16.0;
  static const double pagePaddingV = 16.0;

  // ── Touch targets ─────────────────────────────────────────────────────
  /// Minimum tap target height. WCAG / Material recommendation ≥ 48 dp.
  static const double minTouchTarget = 48.0;
  static const double buttonHeight = 48.0;
}

/// Border-radius tokens.
abstract final class AppRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double full = 999.0;
}

/// Elevation levels (shadow dp).
abstract final class AppElevation {
  static const double none = 0.0;
  static const double low = 1.0;
  static const double medium = 4.0;
  static const double high = 8.0;
}

/// Animation duration constants.
abstract final class AppDuration {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration standard = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
}
