import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_numeric_display.dart';

/// Semantic color variants for [VtsStatCard].
enum VtsStatVariant {
  primary,
  success,
  warning,
  danger,
  neutral,
}

/// Compact stat card for dashboard metrics and summary readouts.
class VtsStatCard extends StatelessWidget {
  final String label;
  final num? amount;
  final String? currency;
  final String? locale;
  final String? value;
  final Widget? valueWidget;
  final String? subtitle;
  final IconData? icon;
  final VtsStatVariant variant;
  final Widget? trailing;
  final VoidCallback? onTap;
  final int maxLines;

  const VtsStatCard({
    super.key,
    required this.label,
    this.amount,
    this.currency,
    this.locale,
    this.value,
    this.valueWidget,
    this.subtitle,
    this.icon,
    this.variant = VtsStatVariant.primary,
    this.trailing,
    this.onTap,
    this.maxLines = 2,
  });

  Color _resolvePrimaryColor(BuildContext context) {
    switch (variant) {
      case VtsStatVariant.primary:
        return context.vtsProductTheme.primary;
      case VtsStatVariant.success:
        return AppColors.success;
      case VtsStatVariant.warning:
        return AppColors.warning;
      case VtsStatVariant.danger:
        return AppColors.danger;
      case VtsStatVariant.neutral:
        return AppColors.neutral;
    }
  }

  Color _resolveSurfaceColor(BuildContext context) {
    switch (variant) {
      case VtsStatVariant.primary:
        return context.vtsProductTheme.primarySoft;
      case VtsStatVariant.success:
        return AppColors.successSurface;
      case VtsStatVariant.warning:
        return AppColors.warningSurface;
      case VtsStatVariant.danger:
        return AppColors.dangerSurface;
      case VtsStatVariant.neutral:
        return AppColors.surfaceElevated;
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = _resolvePrimaryColor(context);
    final surfaceColor = _resolveSurfaceColor(context);

    Widget valueContent;
    if (valueWidget != null) {
      valueContent = valueWidget!;
    } else if (amount != null && currency != null && locale != null) {
      valueContent = VtsNumericDisplay(
        amount: amount!,
        currency: currency!,
        locale: locale!,
        size: VtsNumericSize.large,
        color: AppColors.textPrimary,
      );
    } else {
      valueContent = Text(
        value ?? (amount != null ? amount.toString() : '—'),
        style: AppTextStyles.headlineLarge.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      );
    }

    Widget content = Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.border, width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    if (icon != null) ...[
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(AppRadius.xs),
                        ),
                        child: Icon(icon, size: 18, color: primaryColor),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    Expanded(
                      child: SizedBox(
                        height: 36,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            label,
                            maxLines: maxLines,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelLarge.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpacing.xs),
                trailing!,
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          valueContent,
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textDisabled,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: content,
      );
    }

    return content;
  }
}
