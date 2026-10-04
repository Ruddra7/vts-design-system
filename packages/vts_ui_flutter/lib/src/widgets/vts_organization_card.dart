import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'app_surface.dart';
import 'loading_state.dart';
import 'status_badge.dart';
import 'vts_icon_box.dart';

/// Canonical organization profile card for VTS applications.
///
/// Encapsulates legal identity, currency, tax/registration metadata,
/// loading state, and error/retry states across VTS application screens.
class VtsOrganizationCard extends StatelessWidget {
  final String? name;
  final String? code;
  final String? baseCurrency;
  final String? status;
  final String? taxId;
  final String? taxIdLabel;
  final String? secondaryId;
  final String? secondaryIdLabel;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final VoidCallback? onTap;

  const VtsOrganizationCard({
    super.key,
    this.name,
    this.code,
    this.baseCurrency,
    this.status,
    this.taxId,
    this.taxIdLabel,
    this.secondaryId,
    this.secondaryIdLabel,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const AppSurface(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: LoadingState(message: 'Loading organization...'),
      );
    }

    if (errorMessage != null) {
      return AppSurface(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            const Icon(Icons.business_outlined, color: AppColors.neutral, size: 28),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                'Organization details unavailable',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
              ),
            ),
            if (onRetry != null)
              IconButton(
                icon: Icon(Icons.refresh_rounded, color: context.vtsProductTheme.primary),
                onPressed: onRetry,
                tooltip: 'Retry',
              ),
          ],
        ),
      );
    }

    if (name == null || name!.isEmpty) {
      return const SizedBox.shrink();
    }

    final hasTaxInfo = (taxId != null && taxId!.trim().isNotEmpty) ||
        (secondaryId != null && secondaryId!.trim().isNotEmpty);

    return AppSurface(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VtsIconBox(
                  icon: Icons.business_rounded,
                  size: 40,
                  iconSize: 22,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name!,
                        style: AppTextStyles.labelLarge.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Code: ${code ?? "—"} · Base: ${baseCurrency ?? "—"}',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                if (status != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  StatusBadge(
                    label: status!,
                    variant: status!.toUpperCase() == 'ACTIVE'
                        ? VtsStatusVariant.success
                        : VtsStatusVariant.neutral,
                  ),
                ],
              ],
            ),
            if (hasTaxInfo) ...[
              const SizedBox(height: AppSpacing.md),
              const Divider(height: 1, color: AppColors.border),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  if (taxId != null && taxId!.trim().isNotEmpty)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            taxIdLabel ?? 'Tax ID',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.textDisabled,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            taxId!,
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'JetBrainsMono',
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (secondaryId != null && secondaryId!.trim().isNotEmpty)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            secondaryIdLabel ?? 'Secondary ID',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.textDisabled,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            secondaryId!,
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'JetBrainsMono',
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
