import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Canonical tag / pill primitive for roles, counts, and metadata badges.
///
/// Replaces repeated hand-rolled `Container(decoration: BoxDecoration(...))`
/// instances used across Finance, Admin, and Work User screens.
class VtsTag extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? textColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool isPill;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsetsGeometry? padding;
  final bool _isPrimaryVariant;

  const VtsTag({
    super.key,
    required this.label,
    this.icon,
    this.textColor,
    this.backgroundColor,
    this.borderColor,
    this.isPill = true,
    this.fontSize = 11.0,
    this.fontWeight = FontWeight.w600,
    this.padding,
  }) : _isPrimaryVariant = false;

  /// Primary branded tag (product action soft accent).
  const VtsTag.primary({
    super.key,
    required this.label,
    this.icon,
    this.isPill = true,
    this.fontSize = 11.0,
    this.fontWeight = FontWeight.w600,
    this.padding,
  })  : textColor = null,
        backgroundColor = null,
        borderColor = null,
        _isPrimaryVariant = true;

  /// Neutral elevated tag (muted gray).
  const VtsTag.neutral({
    super.key,
    required this.label,
    this.icon,
    this.isPill = true,
    this.fontSize = 11.0,
    this.fontWeight = FontWeight.w600,
    this.padding,
  })  : textColor = AppColors.textSecondary,
        backgroundColor = AppColors.surfaceElevated,
        borderColor = AppColors.border,
        _isPrimaryVariant = false;

  /// Info tag (info surface and border).
  const VtsTag.info({
    super.key,
    required this.label,
    this.icon,
    this.isPill = false,
    this.fontSize = 10.5,
    this.fontWeight = FontWeight.w700,
    this.padding,
  })  : textColor = AppColors.infoText,
        backgroundColor = AppColors.infoSurface,
        borderColor = AppColors.infoBorder,
        _isPrimaryVariant = false;

  /// Success tag (green accent).
  const VtsTag.success({
    super.key,
    required this.label,
    this.icon,
    this.isPill = true,
    this.fontSize = 11.0,
    this.fontWeight = FontWeight.w600,
    this.padding,
  })  : textColor = AppColors.success,
        backgroundColor = AppColors.successSurface,
        borderColor = AppColors.successBorder,
        _isPrimaryVariant = false;

  /// Warning tag (amber accent).
  const VtsTag.warning({
    super.key,
    required this.label,
    this.icon,
    this.isPill = true,
    this.fontSize = 11.0,
    this.fontWeight = FontWeight.w600,
    this.padding,
  })  : textColor = AppColors.warning,
        backgroundColor = AppColors.warningSurface,
        borderColor = AppColors.warningBorder,
        _isPrimaryVariant = false;

  /// Danger tag (red accent).
  const VtsTag.danger({
    super.key,
    required this.label,
    this.icon,
    this.isPill = true,
    this.fontSize = 11.0,
    this.fontWeight = FontWeight.w600,
    this.padding,
  })  : textColor = AppColors.danger,
        backgroundColor = AppColors.dangerSurface,
        borderColor = AppColors.dangerBorder,
        _isPrimaryVariant = false;

  @override
  Widget build(BuildContext context) {
    final productTheme = context.vtsProductTheme;
    final effectiveTextColor = textColor ?? (_isPrimaryVariant ? productTheme.onPrimarySoft : AppColors.textPrimary);
    final effectiveBgColor = backgroundColor ?? (_isPrimaryVariant ? productTheme.primarySoft : Colors.transparent);
    final effectiveBorderColor = borderColor ?? (_isPrimaryVariant ? productTheme.primary.withValues(alpha: 0.20) : null);

    final borderRadius = isPill
        ? BorderRadius.circular(AppRadius.full)
        : BorderRadius.circular(AppRadius.xs);

    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: 2,
          ),
      decoration: BoxDecoration(
        color: effectiveBgColor,
        borderRadius: borderRadius,
        border: effectiveBorderColor != null ? Border.all(color: effectiveBorderColor, width: 0.5) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: fontSize + 1, color: effectiveTextColor),
            const SizedBox(width: AppSpacing.xs),
          ],
          Flexible(
            child: Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: effectiveTextColor,
                fontWeight: fontWeight,
                fontSize: fontSize,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
