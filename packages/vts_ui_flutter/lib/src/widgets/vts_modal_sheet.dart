import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_icon_button.dart';

/// Canonical bottom modal sheet container for VTS screens.
///
/// Implements DESIGN_BIBLE.md §21:
/// - 16dp top radius ([AppRadius.lg])
/// - 38×4dp drag handle in [AppColors.borderStrong]
/// - Standard [AppTextStyles.headlineLarge] title and optional subtitle
/// - Close button with guaranteed 48dp interactive hit target
/// - Keyboard avoidance and [SafeArea] integration
/// - Max height bounded to 88% of screen height
///
/// Usage:
/// ```dart
/// await VtsModalSheet.show<void>(
///   context: context,
///   title: 'Filter Options',
///   child: MyFilterContent(),
/// );
/// ```
class VtsModalSheet extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? footer;
  final bool isScrollable;
  final Widget? headerLeading;
  final VoidCallback? onClose;
  final bool showCloseButton;
  final bool showDragHandle;
  final EdgeInsetsGeometry? contentPadding;

  const VtsModalSheet({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
    this.footer,
    this.isScrollable = true,
    this.headerLeading,
    this.onClose,
    this.showCloseButton = true,
    this.showDragHandle = true,
    this.contentPadding,
  });

  /// Displays the modal sheet using Flutter's [showModalBottomSheet].
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? subtitle,
    required Widget child,
    Widget? footer,
    bool isScrollable = true,
    Widget? headerLeading,
    bool isDismissible = true,
    bool enableDrag = true,
    VoidCallback? onClose,
    bool showCloseButton = true,
    bool showDragHandle = true,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: Colors.transparent,
      builder: (ctx) => VtsModalSheet(
        title: title,
        subtitle: subtitle,
        footer: footer,
        isScrollable: isScrollable,
        headerLeading: headerLeading,
        onClose: onClose ?? () => Navigator.of(ctx).pop(),
        showCloseButton: showCloseButton,
        showDragHandle: showDragHandle,
        contentPadding: contentPadding,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Material(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showDragHandle) ...[
                  const SizedBox(height: 10),
                  Center(
                    child: Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.borderStrong,
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ] else
                  const SizedBox(height: AppSpacing.md),
                // Header title row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (headerLeading != null) ...[
                        headerLeading!,
                        const SizedBox(width: AppSpacing.sm),
                      ],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTextStyles.headlineLarge.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (subtitle != null && subtitle!.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                subtitle!,
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (showCloseButton)
                        VtsIconButton(
                          icon: Icons.close_rounded,
                          iconSize: 22,
                          tooltip: 'Close',
                          onPressed: onClose ?? () => Navigator.of(context).maybePop(),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const Divider(height: 1, thickness: 1, color: AppColors.border),
                Flexible(
                  child: isScrollable
                      ? SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: contentPadding ??
                              const EdgeInsets.fromLTRB(
                                AppSpacing.lg,
                                AppSpacing.md,
                                AppSpacing.lg,
                                AppSpacing.xl,
                              ),
                          child: child,
                        )
                      : Padding(
                          padding: contentPadding ??
                              const EdgeInsets.fromLTRB(
                                AppSpacing.lg,
                                AppSpacing.md,
                                AppSpacing.lg,
                                AppSpacing.xl,
                              ),
                          child: child,
                        ),
                ),
                ?footer,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
