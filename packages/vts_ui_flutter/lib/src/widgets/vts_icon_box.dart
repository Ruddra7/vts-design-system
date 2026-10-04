import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Canonical tinted icon box primitive for VTS applications.
///
/// Replaces repeated local `Container(decoration: BoxDecoration(...), child: Icon(...))`
/// instances across Finance, Admin, and Work User screens with a consistent
/// design-token-backed presentation.
class VtsIconBox extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final Color? borderColor;
  final double size;
  final double iconSize;
  final BorderRadiusGeometry borderRadius;

  const VtsIconBox({
    super.key,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.borderColor,
    this.size = 40.0,
    this.iconSize = 20.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(AppRadius.md)),
  });

  /// Compact icon box for dense list items (32x32dp, 16dp icon).
  const VtsIconBox.sm({
    super.key,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.borderColor,
  })  : size = 32.0,
        iconSize = 16.0,
        borderRadius = const BorderRadius.all(Radius.circular(AppRadius.sm));

  /// Prominent icon box for hero banners and headers (48x48dp, 24dp icon).
  const VtsIconBox.lg({
    super.key,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.borderColor,
  })  : size = 48.0,
        iconSize = 24.0,
        borderRadius = const BorderRadius.all(Radius.circular(AppRadius.md));

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? context.vtsProductTheme.primary;
    final effectiveBg = backgroundColor ?? effectiveColor.withValues(alpha: 0.10);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: borderRadius,
        border: borderColor != null ? Border.all(color: borderColor!, width: 1.0) : null,
      ),
      child: Center(
        child: Icon(
          icon,
          size: iconSize,
          color: effectiveColor,
        ),
      ),
    );
  }
}
