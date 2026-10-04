import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_icon_button.dart';

/// Canonical top AppBar for VTS screens.
///
/// Features:
/// - Exactly 56dp height ([kToolbarHeight])
/// - Standard 1px bottom border ([AppColors.border])
/// - Standard [AppTextStyles.headlineLarge] title hierarchy
/// - Standard 48dp leading and trailing action slots
/// - Fully generic action slot without product-layer dependencies
///
/// Usage:
/// ```dart
/// Scaffold(
///   appBar: VtsAppBar(
///     title: 'Dashboard',
///     actions: [
///       // e.g. NotificationBellButton, filter button, etc.
///     ],
///   ),
///   body: ...,
/// )
/// ```
class VtsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? subtitle;
  final Widget? titleWidget;
  final Widget? brandLeading;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Widget? bottom;
  final double bottomHeight;

  const VtsAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.titleWidget,
    this.brandLeading,
    this.leading,
    this.actions,
    this.showBackButton = true,
    this.onBackPressed,
    this.bottom,
    this.bottomHeight = 0.0,
  });

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + bottomHeight);

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop ?? false;

    Widget? leadingWidget = leading;
    if (leadingWidget == null && showBackButton && canPop) {
      leadingWidget = VtsIconButton(
        icon: Icons.arrow_back_rounded,
        tooltip: 'Back',
        onPressed: onBackPressed ?? () => Navigator.of(context).maybePop(),
      );
    }

    final resolvedActions = <Widget>[];
    if (actions != null) {
      resolvedActions.addAll(actions!);
      resolvedActions.add(const SizedBox(width: AppSpacing.xs));
    }

    Widget resolvedTitle;
    if (titleWidget != null) {
      resolvedTitle = titleWidget!;
    } else {
      final hasSubtitle = subtitle != null && subtitle!.isNotEmpty;
      final titleText = Text(
        title ?? '',
        style: hasSubtitle
            ? AppTextStyles.headlineMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              )
            : AppTextStyles.headlineLarge,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      );

      resolvedTitle = hasSubtitle
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleText,
                const SizedBox(height: 1),
                Text(
                  subtitle!,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            )
          : titleText;
    }

    if (brandLeading != null) {
      resolvedTitle = Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          brandLeading!,
          const SizedBox(width: AppSpacing.sm),
          Flexible(child: resolvedTitle),
        ],
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1.0),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: kToolbarHeight - 1.0,
              child: NavigationToolbar(
                leading: leadingWidget != null
                    ? SizedBox(
                        width: AppSpacing.buttonHeight,
                        height: AppSpacing.buttonHeight,
                        child: Center(child: leadingWidget),
                      )
                    : null,
                middle: resolvedTitle,
                trailing: resolvedActions.isNotEmpty
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: resolvedActions,
                      )
                    : null,
                centerMiddle: false,
                middleSpacing: AppSpacing.md,
              ),
            ),
            if (bottom != null) ...[
              bottom!,
            ],
          ],
        ),
      ),
    );
  }
}
