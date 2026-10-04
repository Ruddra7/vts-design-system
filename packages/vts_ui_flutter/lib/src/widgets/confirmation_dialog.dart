import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Reusable confirmation and informational dialog for VTS applications.
///
/// Supports both two-action confirmations ([ConfirmationDialog.confirm])
/// and single-action notices ([ConfirmationDialog.info]) to eliminate
/// fragmented dialog implementations.
///
/// Usage:
/// ```dart
/// // Confirmation
/// final confirmed = await ConfirmationDialog.confirm(
///   context: context,
///   title: 'Delete Item',
///   message: 'This record will be permanently deleted.',
///   confirmLabel: 'Delete',
///   isDestructive: true,
/// );
///
/// // Informational
/// await ConfirmationDialog.info(
///   context: context,
///   title: 'Notice',
///   message: 'Action completed successfully.',
/// );
/// ```
class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final String? cancelLabel;
  final bool isDestructive;
  final bool isInformational;
  final IconData? icon;
  final Color? iconColor;

  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmLabel = 'Confirm',
    this.cancelLabel = 'Cancel',
    this.isDestructive = false,
    this.isInformational = false,
    this.icon,
    this.iconColor,
  });

  /// Displays a two-action confirmation dialog.
  /// Returns `true` if confirmed, `false` if cancelled or dismissed.
  static Future<bool> confirm({
    required BuildContext context,
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool isDestructive = false,
    bool barrierDismissible = true,
    IconData? icon,
    Color? iconColor,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => ConfirmationDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        isDestructive: isDestructive,
        icon: icon,
        iconColor: iconColor,
      ),
    );
    return result ?? false;
  }

  /// Displays a single-action informational notice dialog.
  static Future<void> info({
    required BuildContext context,
    required String title,
    required String message,
    String buttonLabel = 'OK',
    bool barrierDismissible = true,
    IconData? icon,
    Color? iconColor,
  }) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => ConfirmationDialog(
        title: title,
        message: message,
        confirmLabel: buttonLabel,
        cancelLabel: null,
        isInformational: true,
        icon: icon,
        iconColor: iconColor,
      ),
    );
  }

  /// Backwards-compatible alias for [confirm].
  static Future<bool> show({
    required BuildContext context,
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool isDestructive = false,
    bool barrierDismissible = true,
    IconData? icon,
    Color? iconColor,
  }) {
    return confirm(
      context: context,
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      isDestructive: isDestructive,
      barrierDismissible: barrierDismissible,
      icon: icon,
      iconColor: iconColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      title: icon == null
          ? Text(
              title,
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: iconColor ??
                      (isDestructive
                          ? AppColors.danger
                          : context.vtsProductTheme.primary),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
      content: Text(
        message,
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      actions: [
        if (!isInformational && cancelLabel != null)
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: TextButton.styleFrom(
              minimumSize: const Size(64, AppSpacing.minTouchTarget),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            ),
            child: Text(
              cancelLabel!,
              style: AppTextStyles.buttonSmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(
            minimumSize: const Size(64, AppSpacing.minTouchTarget),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          ),
          child: Text(
            confirmLabel,
            style: AppTextStyles.buttonSmall.copyWith(
              color: isDestructive ? AppColors.danger : context.vtsProductTheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
