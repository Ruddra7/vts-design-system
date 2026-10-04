import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_icon_button.dart';

/// Semantic variants for [VtsAlertBanner].
enum VtsAlertVariant {
  info,
  success,
  warning,
  danger,
}

/// Themed banner for warnings, error banners, and success feedback.
///
/// Implements canonical banner styling across VTS forms:
/// - Semantic surface, border, and text tokens
/// - Leading semantic icon (state does not rely on color alone)
/// - Optional action widget or dismiss button
/// - Accessible live-region semantics
///
/// Usage:
/// ```dart
/// VtsAlertBanner.danger(
///   message: 'Operation cannot be completed.',
/// )
/// ```
class VtsAlertBanner extends StatelessWidget {
  final String message;
  final String? title;
  final VtsAlertVariant variant;
  final IconData? icon;
  final Widget? action;
  final VoidCallback? onDismiss;

  const VtsAlertBanner({
    super.key,
    required this.message,
    this.title,
    this.variant = VtsAlertVariant.info,
    this.icon,
    this.action,
    this.onDismiss,
  });

  const VtsAlertBanner.info({
    super.key,
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.onDismiss,
  }) : variant = VtsAlertVariant.info;

  const VtsAlertBanner.success({
    super.key,
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.onDismiss,
  }) : variant = VtsAlertVariant.success;

  const VtsAlertBanner.warning({
    super.key,
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.onDismiss,
  }) : variant = VtsAlertVariant.warning;

  const VtsAlertBanner.danger({
    super.key,
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.onDismiss,
  }) : variant = VtsAlertVariant.danger;

  Color _backgroundColor() {
    switch (variant) {
      case VtsAlertVariant.info:
        return AppColors.infoSurface;
      case VtsAlertVariant.success:
        return AppColors.successSurface;
      case VtsAlertVariant.warning:
        return AppColors.warningSurface;
      case VtsAlertVariant.danger:
        return AppColors.dangerSurface;
    }
  }

  Color _borderColor() {
    switch (variant) {
      case VtsAlertVariant.info:
        return AppColors.infoBorder;
      case VtsAlertVariant.success:
        return AppColors.successBorder;
      case VtsAlertVariant.warning:
        return AppColors.warningBorder;
      case VtsAlertVariant.danger:
        return AppColors.dangerBorder;
    }
  }

  Color _contentColor() {
    switch (variant) {
      case VtsAlertVariant.info:
        return AppColors.info;
      case VtsAlertVariant.success:
        return AppColors.success;
      case VtsAlertVariant.warning:
        return AppColors.warning;
      case VtsAlertVariant.danger:
        return AppColors.danger;
    }
  }

  IconData _defaultIcon() {
    switch (variant) {
      case VtsAlertVariant.info:
        return Icons.info_outline_rounded;
      case VtsAlertVariant.success:
        return Icons.check_circle_outline_rounded;
      case VtsAlertVariant.warning:
        return Icons.warning_amber_rounded;
      case VtsAlertVariant.danger:
        return Icons.error_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _backgroundColor();
    final borderColor = _borderColor();
    final textColor = _contentColor();
    final iconData = icon ?? _defaultIcon();

    final semanticText = title != null ? '$title: $message' : message;

    return Semantics(
      liveRegion: true,
      label: semanticText,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: borderColor, width: 1.0),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(iconData, color: textColor, size: 20),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title != null && title!.isNotEmpty) ...[
                    Text(
                      title!,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                  Text(
                    message,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: AppSpacing.sm),
              action!,
            ],
            if (onDismiss != null) ...[
              const SizedBox(width: AppSpacing.xs),
              VtsIconButton(
                icon: Icons.close_rounded,
                iconSize: 16,
                color: textColor,
                onPressed: onDismiss,
                tooltip: 'Dismiss',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
