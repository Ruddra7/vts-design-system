import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_tab_bar.dart';

/// Canonical VTS Primary / Tier-1 Navigation Tab Bar.
///
/// Features an elevated segmented container design with rounded corners and
/// a solid active tab fill. This creates an immediate, unmistakable visual hierarchy
/// over secondary filter pill controls ([VtsTabBar]).
class VtsPrimaryTabBar extends StatelessWidget {
  /// List of tab items to render.
  final List<VtsTabItem> tabs;

  /// Index of the currently active tab.
  final int selectedIndex;

  /// Callback invoked when a tab is selected.
  final ValueChanged<int> onTabSelected;

  /// Whether tabs scroll horizontally or distribute equally across the screen.
  final bool isScrollable;

  /// Outer padding surrounding the elevated tab container.
  final EdgeInsetsGeometry padding;

  const VtsPrimaryTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
    bool? isScrollable,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.xs,
    ),
  }) : isScrollable = isScrollable ?? (tabs.length > 3);

  /// Factory constructor for simple string labels with optional icons.
  factory VtsPrimaryTabBar.labels({
    Key? key,
    required List<String> labels,
    required int selectedIndex,
    required ValueChanged<int> onTabSelected,
    List<IconData?>? icons,
    List<int>? counts,
    bool? isScrollable,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.xs,
    ),
  }) {
    return VtsPrimaryTabBar(
      key: key,
      tabs: List.generate(labels.length, (i) {
        return VtsTabItem(
          label: labels[i],
          icon: icons != null && i < icons.length ? icons[i] : null,
          count: counts != null && i < counts.length ? counts[i] : null,
        );
      }),
      selectedIndex: selectedIndex,
      onTabSelected: onTabSelected,
      isScrollable: isScrollable,
      padding: padding,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) return const SizedBox.shrink();

    // Distinct elevated navigation card container
    final container = Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border, width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4.0),
      child: isScrollable ? _buildScrollableRow(context) : _buildEqualWidthRow(context),
    );

    if (padding == EdgeInsets.zero) {
      return container;
    }

    return Padding(
      padding: padding,
      child: container,
    );
  }

  Widget _buildEqualWidthRow(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < tabs.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: _buildTabButton(context, tabs[i], i, isFlexible: true),
          ),
        ],
      ],
    );
  }

  Widget _buildScrollableRow(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < tabs.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.xs),
            _buildTabButton(context, tabs[i], i, isFlexible: false),
          ],
        ],
      ),
    );
  }

  Widget _buildTabButton(
    BuildContext context,
    VtsTabItem tab,
    int index, {
    required bool isFlexible,
  }) {
    final isSelected = selectedIndex == index;
    final count = tab.count ?? 0;

    final productTheme = context.vtsProductTheme;
    return Semantics(
      button: true,
      selected: isSelected,
      label: tab.semanticsLabel ?? tab.label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTabSelected(index),
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AnimatedContainer(
            duration: AppDuration.fast,
            curve: Curves.easeInOut,
            constraints: const BoxConstraints(minHeight: 40.0),
            padding: EdgeInsets.symmetric(
              horizontal: isFlexible ? AppSpacing.xs : AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: isSelected ? productTheme.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: productTheme.primary.withValues(alpha: 0.28),
                        blurRadius: 4,
                        offset: const Offset(0, 1.5),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: isFlexible ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (tab.icon != null) ...[
                  Icon(
                    tab.icon,
                    size: 16,
                    color: isSelected ? productTheme.onPrimary : AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Text(
                  tab.label,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: isSelected ? productTheme.onPrimary : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
                if (count > 0) ...[
                  const SizedBox(width: AppSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? productTheme.onPrimary.withValues(alpha: 0.22)
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$count',
                      style: AppTextStyles.caption.copyWith(
                        color: isSelected ? productTheme.onPrimary : AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
