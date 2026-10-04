import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Canonical icon button primitive for VTS applications.
///
/// Guarantees a minimum 48x48dp interactive hit target, tactile ripple/pressed feedback,
/// accessible semantics, deterministic disabled states, and optional tooltip and badge indicator.
///
/// Reusable across Work, Finance, and Admin personas without product-specific business knowledge.
class VtsIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final String? semanticLabel;
  final double iconSize;
  final Color? color;
  final Color? backgroundColor;
  final Color? borderColor;
  final int? badgeCount;
  final bool hasBadge;
  final Color badgeColor;

  const VtsIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.semanticLabel,
    this.iconSize = 22.0,
    this.color,
    this.backgroundColor,
    this.borderColor,
    this.badgeCount,
    this.hasBadge = false,
    this.badgeColor = AppColors.danger,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;
    final effectiveColor = isEnabled
        ? (color ?? AppColors.textPrimary)
        : AppColors.textDisabled;

    final showBadge = hasBadge || (badgeCount != null && badgeCount! > 0);

    Widget buttonContent = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Icon(
          icon,
          size: iconSize,
          color: effectiveColor,
        ),
        if (showBadge)
          Positioned(
            top: 4,
            right: 4,
            child: IgnorePointer(
              child: Container(
                padding: const EdgeInsets.all(2),
                constraints: const BoxConstraints(
                  minWidth: 16,
                  minHeight: 16,
                ),
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: badgeCount != null && badgeCount! > 0
                      ? Text(
                          badgeCount! > 99 ? '99+' : '${badgeCount!}',
                          style: const TextStyle(
                            color: AppColors.textOnPrimary,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            height: 1.0,
                          ),
                          textAlign: TextAlign.center,
                        )
                      : const SizedBox(width: 4, height: 4),
                ),
              ),
            ),
          ),
      ],
    );

    Widget coreWidget = SizedBox(
      width: AppSpacing.minTouchTarget,
      height: AppSpacing.minTouchTarget,
      child: Material(
        color: backgroundColor ?? Colors.transparent,
        shape: borderColor != null
            ? CircleBorder(side: BorderSide(color: borderColor!, width: 1.0))
            : const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Center(child: buttonContent),
        ),
      ),
    );

    final effectiveLabel = semanticLabel ?? tooltip;
    if (effectiveLabel != null && effectiveLabel.isNotEmpty) {
      coreWidget = Semantics(
        button: true,
        enabled: isEnabled,
        label: effectiveLabel,
        child: coreWidget,
      );
    } else {
      coreWidget = Semantics(
        button: true,
        enabled: isEnabled,
        child: coreWidget,
      );
    }

    if (tooltip != null && tooltip!.isNotEmpty) {
      return Tooltip(
        message: tooltip!,
        child: coreWidget,
      );
    }

    return coreWidget;
  }
}

/// Compatibility alias for [VtsIconButton].
@Deprecated('Use VtsIconButton instead.')
typedef AppIconButton = VtsIconButton;
