import 'package:flutter/material.dart';

/// Canonical VTS Core design-token colour palette (Product-Independent).
///
/// Contains universal neutrals, canvas/surfaces, borders, typography, overlays,
/// and immutable semantic status palettes (Success, Warning, Danger, Info).
///
/// NOTE: Product branding tokens (primary, hover, active, soft) are provided
/// via [VtsProductTheme] and registered at the application root.
abstract final class AppColors {
  // ── Canvas / Surfaces ──────────────────────────────────────────────────
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFFF1F5F9);

  // ── Borders ────────────────────────────────────────────────────────────
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderStrong = Color(0xFFCBD5E1);

  // ── Typography ─────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF94A3B8);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ── Semantic — Success (Completed / Confirmed) ─────────────────────────
  static const Color success = Color(0xFF16A34A);
  static const Color successSurface = Color(0xFFF0FDF4);
  static const Color successBorder = Color(0xFFBBF7D0);

  // ── Semantic — Warning (In Progress / Pending) ─────────────────────────
  static const Color warning = Color(0xFFD97706);
  static const Color warningSurface = Color(0xFFFFFBEB);
  static const Color warningBorder = Color(0xFFFDE68A);

  // ── Semantic — Danger (Critical / Failed / Alert) ───────────────────────
  static const Color danger = Color(0xFFDC2626);
  static const Color dangerSurface = Color(0xFFFEF2F2);
  static const Color dangerBorder = Color(0xFFFECACA);


  // ── Semantic — Info (Canonical VTS Core Info Palette) ──────────────────
  static const Color info = Color(0xFF0284C7);
  static const Color infoText = Color(0xFF0369A1);
  static const Color infoSurface = Color(0xFFF0F9FF);
  static const Color infoBorder = Color(0xFFBAE6FD);

  // ── Neutral ────────────────────────────────────────────────────────────
  static const Color neutral = Color(0xFF64748B);
  static const Color neutralSurface = Color(0xFFF1F5F9);
  static const Color neutralBorder = Color(0xFFE2E8F0);

  // ── Overlays ───────────────────────────────────────────────────────────
  static const Color scrim = Color(0x80000000);
  static const Color shimmer = Color(0xFFE2E8F0);
  static const Color shimmerHighlight = Color(0xFFF8FAFC);
}
