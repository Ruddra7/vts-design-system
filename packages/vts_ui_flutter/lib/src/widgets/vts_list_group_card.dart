import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Group card for uniform data lists and rows.
///
/// Implements DESIGN_BIBLE.md §9.2:
/// - 12dp outer border radius with [ClipRRect] protection for row ink ripples
/// - 16dp inset dividers ([AppSpacing.lg]) between rows
/// - Optional section header
/// - Zero outer content padding allowing list rows to bleed to card edges
///
/// Usage:
/// ```dart
/// VtsListGroupCard(
///   headerTitle: 'ITEMS',
///   children: [
///     ListTile(...),
///     ListTile(...),
///   ],
/// )
/// ```
class VtsListGroupCard extends StatelessWidget {
  final String? headerTitle;
  final Widget? headerTrailing;
  final List<Widget> children;

  const VtsListGroupCard({
    super.key,
    this.headerTitle,
    this.headerTrailing,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border, width: 1.0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Material(
          color: Colors.transparent,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (headerTitle != null)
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
                  children: [
                    Text(
                      headerTitle!,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: context.vtsProductTheme.primary,
                      ),
                    ),
                    if (headerTrailing != null) ...[
                      headerTrailing!,
                    ],
                  ],
                ),
              ),
            ...List.generate(children.length, (index) {
              final isLast = index == children.length - 1;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  children[index],
                  if (!isLast)
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.border,
                      indent: AppSpacing.lg,
                      endIndent: AppSpacing.lg,
                    ),
                ],
              );
            }),
          ],
        ),
      ),
      ),
    );
  }
}
