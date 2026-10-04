import 'package:flutter/material.dart';
import '../theme/index.dart';

const double _kNavBarHeight = 76.0;
const double _kNavIconSize = 22.0;
const double _kActiveIndicatorHeight = 3.0;
const Duration _kNavAnimationDuration = Duration(milliseconds: 180);

/// Destination item descriptor for [VtsBottomNavBar].
class VtsBottomNavDestination {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final int? badgeCount;
  final String? tooltip;
  final Key? key;

  const VtsBottomNavDestination({
    required this.label,
    required this.icon,
    required this.activeIcon,
    this.badgeCount,
    this.tooltip,
    this.key,
  });
}

/// Canonical bottom navigation bar for VTS application shells.
///
/// Implements DESIGN_BIBLE.md §19:
/// - 76dp height content area + [SafeArea] bottom inset
/// - Solid [VtsProductTheme.primary] fill with top shadow
/// - 3dp active white indicator bar at top of active tab
/// - 22dp animated icons with 180ms smooth transition
/// - Accessible semantics and guaranteed 48dp interactive hit targets
/// - Decoupled from persona-specific routing logic
///
/// Usage:
/// ```dart
/// VtsBottomNavBar(
///   currentIndex: _tabIndex,
///   onDestinationSelected: (i) => setState(() => _tabIndex = i),
///   destinations: const [
///     VtsBottomNavDestination(
///       label: 'Home',
///       icon: Icons.home_outlined,
///       activeIcon: Icons.home_rounded,
///     ),
///     VtsBottomNavDestination(
///       label: 'Orders',
///       icon: Icons.receipt_long_outlined,
///       activeIcon: Icons.receipt_long_rounded,
///     ),
///   ],
/// )
/// ```
class VtsBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<VtsBottomNavDestination> destinations;

  const VtsBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.destinations,
  });

  @override
  Widget build(BuildContext context) {
    final productTheme = context.vtsProductTheme;
    final activeColor = productTheme.onPrimary;
    final inactiveColor = productTheme.onPrimary.withValues(alpha: 0.55);
    final splashColor = productTheme.onPrimary.withValues(alpha: 0.10);

    return Container(
      decoration: BoxDecoration(
        color: productTheme.primary,
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.14),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: _kNavBarHeight,
          child: Row(
            children: List.generate(destinations.length, (index) {
              final destination = destinations[index];
              final isSelected = currentIndex == index;

              return Expanded(
                child: Semantics(
                  selected: isSelected,
                  label: destination.label,
                  button: true,
                  child: Tooltip(
                    message: destination.tooltip ?? destination.label,
                    child: InkWell(
                      key: destination.key ??
                          ValueKey('nav_tab_${destination.label.toLowerCase()}'),
                      onTap: () => onDestinationSelected(index),
                      splashColor: splashColor,
                      highlightColor: Colors.transparent,
                      child: Stack(
                        children: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: AppSpacing.xs),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Builder(
                                    builder: (context) {
                                      final iconWidget = AnimatedSwitcher(
                                        duration: _kNavAnimationDuration,
                                        child: Icon(
                                          isSelected
                                              ? destination.activeIcon
                                              : destination.icon,
                                          key: ValueKey('icon_${index}_$isSelected'),
                                          color: isSelected
                                              ? activeColor
                                              : inactiveColor,
                                          size: _kNavIconSize,
                                        ),
                                      );

                                      if (destination.badgeCount != null && destination.badgeCount! > 0) {
                                        return Badge(
                                          backgroundColor: AppColors.danger,
                                          label: Text(
                                            destination.badgeCount! > 99 ? '99+' : '${destination.badgeCount}',
                                            style: AppTextStyles.labelSmall.copyWith(
                                              color: AppColors.textOnPrimary,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          child: iconWidget,
                                        );
                                      }
                                      return iconWidget;
                                    },
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  AnimatedDefaultTextStyle(
                                    duration: _kNavAnimationDuration,
                                    style: AppTextStyles.labelSmall.copyWith(
                                      color: isSelected
                                          ? activeColor
                                          : inactiveColor,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      height: 1.1,
                                    ),
                                    child: Text(destination.label),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (isSelected)
                            Positioned(
                              top: 0,
                              left: 10,
                              right: 10,
                              child: Container(
                                height: _kActiveIndicatorHeight,
                                decoration: BoxDecoration(
                                  color: AppColors.textOnPrimary,
                                  borderRadius: const BorderRadius.only(
                                    bottomLeft: Radius.circular(_kActiveIndicatorHeight),
                                    bottomRight: Radius.circular(_kActiveIndicatorHeight),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
