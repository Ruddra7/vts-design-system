import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Section card container for grouping logical form and screen sections.
///
/// Implements the canonical Section Card specification from DESIGN_BIBLE.md §9.1:
/// - 12dp corner radius with 1px border and subtle 4% elevation
/// - Light blue header ([AppColors.infoSurface]) with primary 11.5/700 title
/// - White body ([AppColors.surface]) with 16dp internal padding
/// - Reusable content slots with zero business logic
///
/// Usage:
/// ```dart
/// VtsSectionCard(
///   title: 'GENERAL DETAILS',
///   subtitle: 'Enter details for this section',
///   child: Column(...),
/// )
/// ```
class VtsSectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry? contentPadding;

  const VtsSectionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.trailing,
    required this.child,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border, width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: context.vtsProductTheme.primarySoft,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppRadius.md - 1),
                topRight: Radius.circular(AppRadius.md - 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (icon != null)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              icon,
                              size: 16,
                              color: context.vtsProductTheme.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                title,
                                style: AppTextStyles.labelMedium.copyWith(
                                  color: context.vtsProductTheme.primary,
                                ),
                              ),
                            ),
                          ],
                        )
                      else
                        Text(
                          title,
                          style: AppTextStyles.labelMedium.copyWith(
                            color: context.vtsProductTheme.primary,
                          ),
                        ),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          subtitle!,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  trailing!,
                ],
              ],
            ),
          ),
          // Body container
          Padding(
            padding: contentPadding ?? const EdgeInsets.all(AppSpacing.lg),
            child: child,
          ),
        ],
      ),
    );
  }
}
