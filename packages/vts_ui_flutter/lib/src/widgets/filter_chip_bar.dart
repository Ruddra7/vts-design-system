import 'package:flutter/material.dart';
import 'vts_tab_bar.dart';

/// Legacy adapter for [FilterChipBar] that delegates to the canonical [VtsTabBar].
///
/// New screens should use [VtsTabBar] directly.
@Deprecated('FilterChipBar is scheduled for removal in Phase 8. Use VtsTabBar directly instead.')
class FilterChipBar extends StatelessWidget {

  /// Ordered list of tab labels.
  final List<String> labels;

  /// Index of the currently selected chip.
  final int selectedIndex;

  /// Called with the tapped chip index when the user selects a different tab.
  final ValueChanged<int> onSelected;

  /// Optional count badge shown next to each label.
  final List<int>? counts;

  const FilterChipBar({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.counts,
  });

  @override
  Widget build(BuildContext context) {
    return VtsTabBar.labels(
      labels: labels,
      selectedIndex: selectedIndex,
      onTabSelected: onSelected,
      counts: counts,
      padding: EdgeInsets.zero,
      isScrollable: labels.length > 4,
    );
  }
}
