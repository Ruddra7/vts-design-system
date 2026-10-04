import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Supported badge shapes for [StatusBadge].
enum StatusBadgeShape {
  rectangular,
  pill,
}

/// Generic semantic status variants for VTS applications.
enum VtsStatusVariant {
  neutral,
  info,
  success,
  warning,
  danger,
}

/// Semantic status display for VTS applications.
///
/// Designed to be product-agnostic and decoupled from domain statuses.
/// Receives semantic presentation information ([label], [variant]) rather
/// than business entity statuses.
///
/// Features:
/// - Semantic status tokens from [AppColors]
/// - Does not rely on color alone (supports leading icons and explicit accessibility semantics)
/// - Flexible geometric shapes ([StatusBadgeShape.rectangular] and [StatusBadgeShape.pill])
class StatusBadge extends StatelessWidget {
  final String label;
  final VtsStatusVariant variant;
  final IconData? icon;
  final StatusBadgeShape shape;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;

  /// Standard constructor accepting a visible label and semantic variant.
  const StatusBadge({
    super.key,
    required this.label,
    this.variant = VtsStatusVariant.neutral,
    this.icon,
    this.shape = StatusBadgeShape.rectangular,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });

  /// Custom constructor allowing direct override of styling tokens.
  const StatusBadge.custom({
    super.key,
    required this.label,
    required Color this.backgroundColor,
    required Color this.textColor,
    this.borderColor,
    this.icon,
    this.shape = StatusBadgeShape.rectangular,
  }) : variant = VtsStatusVariant.neutral;

  @override
  Widget build(BuildContext context) {
    final colors = _resolveColors();
    final borderRadius = shape == StatusBadgeShape.pill
        ? BorderRadius.circular(AppRadius.full)
        : BorderRadius.circular(AppRadius.xs);

    return Semantics(
      label: 'Status: $label',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: colors.backgroundColor,
          borderRadius: borderRadius,
          border: Border.all(color: colors.borderColor, width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 12,
                color: colors.textColor,
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: colors.textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _BadgeColors _resolveColors() {
    if (backgroundColor != null && textColor != null) {
      return _BadgeColors(
        backgroundColor: backgroundColor!,
        textColor: textColor!,
        borderColor: borderColor ?? backgroundColor!,
      );
    }

    return switch (variant) {
      VtsStatusVariant.neutral => const _BadgeColors(
          backgroundColor: AppColors.neutralSurface,
          textColor: AppColors.neutral,
          borderColor: AppColors.neutralBorder,
        ),
      VtsStatusVariant.info => const _BadgeColors(
          backgroundColor: AppColors.infoSurface,
          textColor: AppColors.infoText,
          borderColor: AppColors.infoBorder,
        ),
      VtsStatusVariant.success => const _BadgeColors(
          backgroundColor: AppColors.successSurface,
          textColor: AppColors.success,
          borderColor: AppColors.successBorder,
        ),
      VtsStatusVariant.warning => const _BadgeColors(
          backgroundColor: AppColors.warningSurface,
          textColor: AppColors.warning,
          borderColor: AppColors.warningBorder,
        ),
      VtsStatusVariant.danger => const _BadgeColors(
          backgroundColor: AppColors.dangerSurface,
          textColor: AppColors.danger,
          borderColor: AppColors.dangerBorder,
        ),
    };
  }
}

/// Canonical alias for [StatusBadge].
@Deprecated('Use StatusBadge instead.')
typedef VtsStatusBadge = StatusBadge;

/// Canonical badge alias for [StatusBadge].
@Deprecated('Use StatusBadge instead.')
typedef VtsBadge = StatusBadge;

/// Canonical chip alias for [StatusBadge].
@Deprecated('Use StatusBadge instead.')
typedef VtsStatusChip = StatusBadge;


class _BadgeColors {
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;

  const _BadgeColors({
    required this.backgroundColor,
    required this.textColor,
    required this.borderColor,
  });
}
