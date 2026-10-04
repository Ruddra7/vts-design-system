import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'app_surface.dart';
import 'vts_tag.dart';

/// Canonical user profile card used at the top of More/Account screens.
///
/// Standardizes avatar presentation, typography, workspace badge,
/// and role pills across Finance, Admin, and Work User workspaces.
class VtsUserProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final String? workspaceLabel;
  final List<String> roles;
  final double avatarRadius;
  final VoidCallback? onTap;
  final Widget? trailing;

  const VtsUserProfileCard({
    super.key,
    required this.name,
    required this.email,
    this.workspaceLabel,
    this.roles = const [],
    this.avatarRadius = 26.0,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'U';

    final productTheme = context.vtsProductTheme;
    return AppSurface(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // User Avatar Initial Circle
            CircleAvatar(
              radius: avatarRadius,
              backgroundColor: productTheme.primarySoft,
              child: Text(
                initial,
                style: AppTextStyles.headlineSmall.copyWith(
                  color: productTheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),

            // Identity & Role details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name.isNotEmpty ? name : 'User',
                    style: AppTextStyles.labelLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email.isNotEmpty ? email : '—',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (workspaceLabel != null || roles.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: 4,
                      children: [
                        if (workspaceLabel != null && workspaceLabel!.isNotEmpty)
                          VtsTag.info(label: workspaceLabel!),
                        for (final role in roles)
                          VtsTag.neutral(label: role),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.xs),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
