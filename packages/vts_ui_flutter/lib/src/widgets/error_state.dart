import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Consistent error state widget for displaying user-safe, actionable error feedback.
/// Never exposes raw technical error strings.
///
/// ```dart
/// ErrorState(title: 'Error', message: 'Something went wrong', onRetry: _fetchData)
/// ErrorState.fromMessage('Something went wrong.', onRetry: _reload)
/// ```
class ErrorState extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? retryLabel;
  final VoidCallback? onRetry;

  const ErrorState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.error_outline_rounded,
    this.retryLabel,
    this.onRetry,
  });

  /// Build an [ErrorState] from a plain message string.
  factory ErrorState.fromMessage(
    String message, {
    VoidCallback? onRetry,
    String title = 'Something went wrong',
  }) {
    return ErrorState(
      title: title,
      message: message,
      onRetry: onRetry,
      retryLabel: onRetry != null ? 'Retry' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: '$title: $message',
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl2,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: AppColors.dangerSurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 28, color: AppColors.danger),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                title,
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: AppSpacing.xl),
                SizedBox(
                  width: 160,
                  height: AppSpacing.buttonHeight,
                  child: OutlinedButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: Text(retryLabel ?? 'Retry'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, AppSpacing.buttonHeight),
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      side: BorderSide(color: context.vtsProductTheme.primary),
                      textStyle: AppTextStyles.buttonCompact,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
