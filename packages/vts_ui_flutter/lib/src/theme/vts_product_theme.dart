import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Exception thrown in development/testing when a product theme configuration
/// violates the VTS Design System contrast and accessibility contract.
class VtsThemeConfigurationException implements Exception {
  final String message;
  const VtsThemeConfigurationException(this.message);

  @override
  String toString() => 'VtsThemeConfigurationException: $message';
}

/// Canonical VTS Product Theme token contract implemented as a [ThemeExtension].
///
/// Encapsulates the 6 canonical product brand interaction tokens defined in
/// Phase 5 of the VTS Design System:
/// - [primary]: Dominant call-to-action and brand interaction color.
/// - [primaryHover]: Hover state for pointer devices (default: 8% darkened).
/// - [primaryActive]: Pressed/active state (default: 16% darkened).
/// - [primarySoft]: Tinted surface for selected states (default: 10% opacity on canvas).
/// - [onPrimary]: Accessible text/icon color on [primary] (≥ 4.5:1 WCAG AA).
/// - [onPrimarySoft]: Guaranteed accessible text/icon color on [primarySoft] (≥ 4.5:1 WCAG AA).
@immutable
class VtsProductTheme extends ThemeExtension<VtsProductTheme> {
  final Color primary;
  final Color primaryHover;
  final Color primaryActive;
  final Color primarySoft;
  final Color onPrimary;
  final Color onPrimarySoft;

  const VtsProductTheme({
    required this.primary,
    required this.primaryHover,
    required this.primaryActive,
    required this.primarySoft,
    required this.onPrimary,
    required this.onPrimarySoft,
  });

  /// Canonical Neutral System Fallback when no product theme is registered at root.
  static const VtsProductTheme neutralFallback = VtsProductTheme(
    primary: Color(0xFF0F172A),
    primaryHover: Color(0xFF1E293B),
    primaryActive: Color(0xFF334155),
    primarySoft: Color(0xFFF1F5F9),
    onPrimary: Color(0xFFFFFFFF),
    onPrimarySoft: Color(0xFF0F172A),
  );

  /// Factory enforcing contrast validation and deterministic derivation.
  factory VtsProductTheme.create({
    required Color primary,
    required Color onPrimary,
    Color? primaryHover,
    Color? primaryActive,
    Color? primarySoft,
    Color? onPrimarySoft,
  }) {
    // 1. Derive defaults where optional values are omitted
    final hover = primaryHover ?? _darken(primary, 0.08);
    final active = primaryActive ?? _darken(primary, 0.16);
    final soft = primarySoft ?? _deriveSoft(primary);

    // 2. Resolve onPrimarySoft with strict 4.5:1 rule
    final resolvedOnSoft = onPrimarySoft ??
        (calculateContrastRatio(primary, soft) >= 4.5
            ? primary
            : const Color(0xFF0F172A));

    // 3. Accessibility assertions in debug/test environments
    final onPrimaryContrast = calculateContrastRatio(onPrimary, primary);
    final onSoftContrast = calculateContrastRatio(resolvedOnSoft, soft);
    final primaryCanvasContrast =
        calculateContrastRatio(primary, const Color(0xFFFFFFFF));

    // Development/test explicit validation check
    if (kDebugMode) {
      if (onPrimaryContrast < 4.5) {
        throw VtsThemeConfigurationException(
          'onPrimary fails WCAG 2.1 AA 4.5:1 contrast requirement (${onPrimaryContrast.toStringAsFixed(2)}:1)',
        );
      }
      if (onSoftContrast < 4.5) {
        throw VtsThemeConfigurationException(
          'onPrimarySoft fails WCAG 2.1 AA 4.5:1 contrast requirement (${onSoftContrast.toStringAsFixed(2)}:1)',
        );
      }
    }

    assert(
      onPrimaryContrast >= 4.5,
      'VTS Product Theme: onPrimary ($onPrimary) fails 4.5:1 contrast against primary ($primary). '
      'Actual ratio: ${onPrimaryContrast.toStringAsFixed(2)}:1',
    );
    assert(
      onSoftContrast >= 4.5,
      'VTS Product Theme: onPrimarySoft ($resolvedOnSoft) fails 4.5:1 contrast against primarySoft ($soft). '
      'Actual ratio: ${onSoftContrast.toStringAsFixed(2)}:1',
    );
    assert(
      primaryCanvasContrast >= 3.0,
      'VTS Product Theme: primary ($primary) fails 3:1 graphical contrast against white canvas. '
      'Actual ratio: ${primaryCanvasContrast.toStringAsFixed(2)}:1',
    );

    // 4. Production fallback guardrail for content contrast
    Color finalOnPrimary = onPrimary;
    if (onPrimaryContrast < 4.5) {
      final whiteRatio = calculateContrastRatio(const Color(0xFFFFFFFF), primary);
      final darkRatio = calculateContrastRatio(const Color(0xFF0F172A), primary);
      finalOnPrimary =
          whiteRatio >= darkRatio ? const Color(0xFFFFFFFF) : const Color(0xFF0F172A);
    }

    Color finalOnSoft = resolvedOnSoft;
    if (onSoftContrast < 4.5) {
      finalOnSoft = const Color(0xFF0F172A);
    }

    return VtsProductTheme(
      primary: primary,
      primaryHover: hover,
      primaryActive: active,
      primarySoft: soft,
      onPrimary: finalOnPrimary,
      onPrimarySoft: finalOnSoft,
    );
  }

  /// Retrieves the active [VtsProductTheme] from the nearest [Theme] ancestor,
  /// falling back to [neutralFallback] if unconfigured.
  static VtsProductTheme of(BuildContext context) {
    return Theme.of(context).extension<VtsProductTheme>() ?? neutralFallback;
  }

  @override
  VtsProductTheme copyWith({
    Color? primary,
    Color? primaryHover,
    Color? primaryActive,
    Color? primarySoft,
    Color? onPrimary,
    Color? onPrimarySoft,
  }) {
    return VtsProductTheme(
      primary: primary ?? this.primary,
      primaryHover: primaryHover ?? this.primaryHover,
      primaryActive: primaryActive ?? this.primaryActive,
      primarySoft: primarySoft ?? this.primarySoft,
      onPrimary: onPrimary ?? this.onPrimary,
      onPrimarySoft: onPrimarySoft ?? this.onPrimarySoft,
    );
  }

  @override
  VtsProductTheme lerp(ThemeExtension<VtsProductTheme>? other, double t) {
    if (other is! VtsProductTheme) return this;
    return VtsProductTheme(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t) ?? primaryHover,
      primaryActive: Color.lerp(primaryActive, other.primaryActive, t) ?? primaryActive,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t) ?? primarySoft,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      onPrimarySoft: Color.lerp(onPrimarySoft, other.onPrimarySoft, t) ?? onPrimarySoft,
    );
  }

  // ── Color Mathematics & Contrast Validation Helpers ───────────────────────

  static Color _darken(Color c, double factor) {
    assert(factor >= 0.0 && factor <= 1.0);
    final f = 1.0 - factor;
    final a = (c.a * 255.0).round().clamp(0, 255);
    final r = (c.r * 255.0 * f).round().clamp(0, 255);
    final g = (c.g * 255.0 * f).round().clamp(0, 255);
    final b = (c.b * 255.0 * f).round().clamp(0, 255);
    return Color.fromARGB(a, r, g, b);
  }

  static Color _deriveSoft(Color primary) {
    // 10% opacity over #FFFFFF canvas
    final pr = (primary.r * 255.0).round();
    final pg = (primary.g * 255.0).round();
    final pb = (primary.b * 255.0).round();
    final r = (pr * 0.10 + 255 * 0.90).round().clamp(0, 255);
    final g = (pg * 0.10 + 255 * 0.90).round().clamp(0, 255);
    final b = (pb * 0.10 + 255 * 0.90).round().clamp(0, 255);
    return Color.fromARGB(255, r, g, b);
  }

  /// Calculates the WCAG 2.1 relative luminance of a color.
  static double calculateRelativeLuminance(Color color) {
    double transform(double channelVal) {
      return channelVal <= 0.03928 ? channelVal / 12.92 : math.pow((channelVal + 0.055) / 1.055, 2.4).toDouble();
    }

    final r = transform(color.r);
    final g = transform(color.g);
    final b = transform(color.b);
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  }

  /// Calculates the WCAG 2.1 contrast ratio between two colors (ranging from 1.0 to 21.0).
  static double calculateContrastRatio(Color foreground, Color background) {
    final l1 = calculateRelativeLuminance(foreground);
    final l2 = calculateRelativeLuminance(background);
    final lighter = math.max(l1, l2);
    final darker = math.min(l1, l2);
    return (lighter + 0.05) / (darker + 0.05);
  }
}

/// Semantic action tokens bridge layer.
///
/// Generic VTS components consume action tokens rather than raw product brand tokens.
@immutable
class VtsActionColors {
  final Color primary;
  final Color primaryHover;
  final Color primaryActive;
  final Color primarySoft;
  final Color onPrimary;
  final Color onPrimarySoft;

  const VtsActionColors({
    required this.primary,
    required this.primaryHover,
    required this.primaryActive,
    required this.primarySoft,
    required this.onPrimary,
    required this.onPrimarySoft,
  });

  factory VtsActionColors.fromTheme(VtsProductTheme theme) {
    return VtsActionColors(
      primary: theme.primary,
      primaryHover: theme.primaryHover,
      primaryActive: theme.primaryActive,
      primarySoft: theme.primarySoft,
      onPrimary: theme.onPrimary,
      onPrimarySoft: theme.onPrimarySoft,
    );
  }

  static VtsActionColors of(BuildContext context) {
    return VtsActionColors.fromTheme(VtsProductTheme.of(context));
  }
}

/// BuildContext convenience extensions for theme access.
extension VtsProductThemeContext on BuildContext {
  VtsProductTheme get vtsProductTheme => VtsProductTheme.of(this);
  VtsActionColors get vtsActionColors => VtsActionColors.of(this);
}
