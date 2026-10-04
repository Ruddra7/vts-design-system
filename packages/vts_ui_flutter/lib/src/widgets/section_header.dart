import 'package:flutter/material.dart';
import '../theme/index.dart';

/// A visual section divider with a title label.
///
/// Used to group related content within scrollable screens.
class SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          const EdgeInsets.only(
            left: AppSpacing.pagePaddingH,
            right: AppSpacing.pagePaddingH,
            top: AppSpacing.xl,
            bottom: AppSpacing.sm,
          ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              title.toUpperCase(),
              style: AppTextStyles.labelSmall.copyWith(
                letterSpacing: 0.8,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Canonical alias for [SectionHeader].
@Deprecated('Use SectionHeader instead.')
typedef VtsSectionHeader = SectionHeader;
