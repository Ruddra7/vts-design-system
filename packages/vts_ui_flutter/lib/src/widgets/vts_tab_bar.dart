import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Represents a single tab definition for [VtsTabBar].
class VtsTabItem {
  /// User-visible tab title.
  final String label;

  /// Optional leading icon displayed before the label.
  final IconData? icon;

  /// Optional numeric count badge shown alongside the label.
  /// Badges with value <= 0 are not rendered.
  final int? count;

  /// Optional accessibility semantic override.
  final String? semanticsLabel;

  const VtsTabItem({
    required this.label,
    this.icon,
    this.count,
    this.semanticsLabel,
  });
}

/// Canonical VTS mobile segmented tab bar.
///
/// Features:
/// - Rounded corners matching [VtsSearchBar] (`AppRadius.md` / 12dp outer track
///   and `AppRadius.sm` / 8dp inner pill).
/// - Equal-width distribution by default (`isScrollable: false`), spanning the
///   full available width of its container.
/// - Minimum 48dp interactive hit target conforming to WCAG / Material accessibility.
/// - Design token compliance: elevated surface track, crisp active pill elevation,
///   and standard typography (`AppTextStyles.labelMedium`).
/// - Optional count badges and leading icons.
/// - Horizontal scrolling support with generous spacing for overflow tab sets (`isScrollable: true`).
///
/// Usage:
/// ```dart
/// VtsTabBar(
///   selectedIndex: _tabIndex,
///   onTabSelected: (i) => setState(() => _tabIndex = i),
///   tabs: const [
///     VtsTabItem(label: 'Pending', count: 5),
///     VtsTabItem(label: 'History'),
///   ],
/// )
/// ```
/// Or with simple labels:
/// ```dart
/// VtsTabBar.labels(
///   labels: const ['Today', 'This week', 'This month'],
///   selectedIndex: _selectedIndex,
///   onTabSelected: (i) => setState(() => _selectedIndex = i),
/// )
/// ```
class VtsTabBar extends StatelessWidget {
  /// List of tab items to render.
  final List<VtsTabItem> tabs;

  /// Index of the currently active tab.
  final int selectedIndex;

  /// Callback invoked when a tab is selected.
  final ValueChanged<int> onTabSelected;

  /// Whether tabs scroll horizontally instead of distributing equally.
  /// Automatically resolves to `true` when [tabs] length exceeds 4.
  final bool isScrollable;

  /// Outer padding surrounding the tab bar track.
  /// Defaults to `EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH)`.
  final EdgeInsetsGeometry padding;

  const VtsTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    ValueChanged<int>? onTabSelected,
    ValueChanged<int>? onSelected,
    bool? isScrollable,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.pagePaddingH,
    ),
  })  : isScrollable = isScrollable ?? (tabs.length > 4),
        assert(
          onTabSelected != null || onSelected != null,
          'Either onTabSelected or onSelected must be provided',
        ),
        onTabSelected = onTabSelected ?? onSelected ?? _defaultHandler;

  static void _defaultHandler(int _) {}

  /// Factory constructor for simple string labels with optional counts and icons.
  factory VtsTabBar.labels({
    Key? key,
    required List<String> labels,
    required int selectedIndex,
    ValueChanged<int>? onTabSelected,
    ValueChanged<int>? onSelected,
    List<int>? counts,
    List<IconData?>? icons,
    bool? isScrollable,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.pagePaddingH,
    ),
  }) {
    final handler = onTabSelected ?? onSelected ?? _defaultHandler;
    final resolvedScrollable = isScrollable ?? (labels.length > 4);
    return VtsTabBar(
      key: key,
      tabs: List.generate(labels.length, (i) {
        return VtsTabItem(
          label: labels[i],
          count: counts != null && i < counts.length ? counts[i] : null,
          icon: icons != null && i < icons.length ? icons[i] : null,
        );
      }),
      selectedIndex: selectedIndex,
      onTabSelected: handler,
      isScrollable: resolvedScrollable,
      padding: padding,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) return const SizedBox.shrink();

    // 12dp outer radius matching VtsSearchBar
    final track = Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border, width: 1.0),
      ),
      padding: const EdgeInsets.all(3.0),
      child: isScrollable ? _buildScrollableRow(context) : _buildEqualWidthRow(context),
    );

    if (padding == EdgeInsets.zero) {
      return track;
    }

    return Padding(
      padding: padding,
      child: track,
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
            if (i > 0) const SizedBox(width: AppSpacing.sm), // Space between options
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
    final semanticsLabel = tab.semanticsLabel ??
        (count > 0 ? '${tab.label}, $count items' : tab.label);

    final productTheme = context.vtsProductTheme;
    Widget labelWidget = Text(
      tab.label,
      maxLines: 1,
      softWrap: false,
      overflow: isFlexible ? TextOverflow.ellipsis : TextOverflow.visible,
      textAlign: TextAlign.center,
      style: AppTextStyles.labelMedium.copyWith(
        color: isSelected ? productTheme.primary : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
      ),
    );

    if (isFlexible) {
      labelWidget = Flexible(child: labelWidget);
    }

    return Semantics(
      button: true,
      selected: isSelected,
      label: semanticsLabel,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTabSelected(index),
          // Nested 9dp radius concentric with 12dp outer container
          borderRadius: BorderRadius.circular(AppRadius.md - 3.0),
          child: AnimatedContainer(
            duration: AppDuration.fast,
            curve: Curves.easeInOut,
            constraints: const BoxConstraints(
              minHeight: 42.0, // 42 + 6px track padding = 48dp WCAG touch target
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isFlexible ? AppSpacing.xs : AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.surface : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md - 3.0),
              border: isSelected
                  ? Border.all(
                      color: productTheme.primary.withValues(alpha: 0.25),
                      width: 1.0,
                    )
                  : Border.all(color: Colors.transparent, width: 1.0),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: isFlexible ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (tab.icon != null) ...[
                  Icon(
                    tab.icon,
                    size: 16,
                    color: isSelected
                        ? productTheme.primary
                        : AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
                labelWidget,
                if (count > 0) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? productTheme.primary.withValues(alpha: 0.12)
                          : AppColors.border.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$count',
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? productTheme.primary
                            : AppColors.textSecondary,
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
