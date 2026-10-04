import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_icon_box.dart';

/// Canonical VTS Module & Menu Tile.
///
/// Implements the standard VTS navigational and operational module tile pattern:
/// `[VtsIconBox]  Title / Subtitle  > [Trailing/Chevron]`
///
/// Designed to be hosted within [VtsListGroupCard], [ListView], or modal sheets.
class VtsModuleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showChevron;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final double iconBoxSize;
  final double iconSize;

  const VtsModuleTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.showChevron = true,
    this.iconColor,
    this.iconBackgroundColor,
    this.iconBoxSize = 40.0,
    this.iconSize = 24.0,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              VtsIconBox(
                icon: icon,
                size: iconBoxSize,
                iconSize: iconSize,
                color: iconColor ?? context.vtsProductTheme.primary,
                backgroundColor: iconBackgroundColor,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.labelLarge.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpacing.sm),
                trailing!,
              ] else if (showChevron) ...[
                const SizedBox(width: AppSpacing.xs),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textDisabled,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
