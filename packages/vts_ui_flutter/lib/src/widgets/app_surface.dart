import 'package:flutter/material.dart';
import '../theme/index.dart';

/// A styled card surface consistent with the VTS design system.
///
/// Wraps content in a white card with canonical border and border-radius.
/// Use for all card-style content blocks — record rows, list items, card details, etc.
class AppSurface extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Border? border;

  const AppSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.margin,
    this.onTap,
    this.borderRadius,
    this.backgroundColor,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(AppRadius.md);
    final effectiveBg = backgroundColor ?? AppColors.surface;
    final effectiveBorder = border ?? Border.all(color: AppColors.border);

    Widget content = Container(
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: radius,
        border: effectiveBorder,
      ),
      child: padding != null ? Padding(padding: padding!, child: child) : child,
    );

    if (onTap != null) {
      content = InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: content,
      );
    }

    return margin != null
        ? Padding(padding: margin!, child: content)
        : content;
  }
}
