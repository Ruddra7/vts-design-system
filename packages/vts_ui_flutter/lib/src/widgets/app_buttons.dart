import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Button style variants supported by the canonical [VtsButton].
enum VtsButtonVariant {
  primary,
  secondary,
  destructive,
  compact,
}

/// Compact button visual variants supported by [VtsCompactButton].
enum VtsCompactButtonVariant {
  primary,
  secondary,
  destructive,
}

/// Primary action button — blue fill, white text.
///
/// Use for the main CTA on any screen (Sign In, Submit, Confirm).
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double? width;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: label,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: width ?? AppSpacing.minTouchTarget,
          minHeight: AppSpacing.buttonHeight,
        ),
        child: SizedBox(
          width: width ?? double.infinity,
          height: AppSpacing.buttonHeight,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              textStyle: AppTextStyles.button,
            ),
            child: isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.textOnPrimary),
                    ),
                  )
                : icon != null
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, size: 18),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              label,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
          ),
        ),
      ),
    );
  }
}

/// Secondary (outlined) button — blue border, blue text.
///
/// Use for secondary actions alongside a [PrimaryButton].
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double? width;

  const SecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: label,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: width ?? AppSpacing.minTouchTarget,
          minHeight: AppSpacing.buttonHeight,
        ),
        child: SizedBox(
          width: width ?? double.infinity,
          height: AppSpacing.buttonHeight,
          child: OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              textStyle: AppTextStyles.button,
            ),
            child: isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(context.vtsProductTheme.primary),
                    ),
                  )
                : icon != null
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, size: 18),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              label,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
          ),
        ),
      ),
    );
  }
}

/// Destructive (danger) button — red fill, white text.
///
/// Use for irreversible actions: delete, reject, cancel.
class DestructiveButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double? width;

  const DestructiveButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: label,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: width ?? AppSpacing.minTouchTarget,
          minHeight: AppSpacing.buttonHeight,
        ),
        child: SizedBox(
          width: width ?? double.infinity,
          height: AppSpacing.buttonHeight,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
              disabledBackgroundColor: AppColors.dangerBorder,
              foregroundColor: AppColors.textOnPrimary,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              textStyle: AppTextStyles.button,
            ),
            child: isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.textOnPrimary),
                    ),
                  )
                : icon != null
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, size: 18),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              label,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
          ),
        ),
      ),
    );
  }
}

/// Compact button for dense UI — visual height 36dp with guaranteed 48dp hit area.
///
/// Uses [AppTextStyles.buttonCompact] (13/600) and adheres to canonical button tokens.
class VtsCompactButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double? width;
  final VtsCompactButtonVariant variant;

  const VtsCompactButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.variant = VtsCompactButtonVariant.primary,
  });

  const VtsCompactButton.secondary({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : variant = VtsCompactButtonVariant.secondary;

  const VtsCompactButton.destructive({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : variant = VtsCompactButtonVariant.destructive;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    final productTheme = context.vtsProductTheme;
    final childWidget = isLoading
        ? SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              valueColor: AlwaysStoppedAnimation<Color>(
                variant == VtsCompactButtonVariant.secondary
                    ? productTheme.primary
                    : AppColors.textOnPrimary,
              ),
            ),
          )
        : icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 16),
                  const SizedBox(width: AppSpacing.xs),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              )
            : Text(
                label,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              );

    Widget button;
    switch (variant) {
      case VtsCompactButtonVariant.primary:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(width ?? 0, 36),
            tapTargetSize: MaterialTapTargetSize.padded,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            textStyle: AppTextStyles.buttonCompact,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
          ),
          child: childWidget,
        );
        break;
      case VtsCompactButtonVariant.secondary:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(width ?? 0, 36),
            tapTargetSize: MaterialTapTargetSize.padded,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            textStyle: AppTextStyles.buttonCompact,
            side: BorderSide(color: productTheme.primary),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
          ),
          child: childWidget,
        );
        break;
      case VtsCompactButtonVariant.destructive:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(width ?? 0, 36),
            tapTargetSize: MaterialTapTargetSize.padded,
            backgroundColor: AppColors.danger,
            disabledBackgroundColor: AppColors.dangerBorder,
            foregroundColor: AppColors.textOnPrimary,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            textStyle: AppTextStyles.buttonCompact,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
          ),
          child: childWidget,
        );
        break;
    }

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: label,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: width ?? AppSpacing.minTouchTarget,
          minHeight: AppSpacing.minTouchTarget,
        ),
        child: Center(
          child: SizedBox(
            height: 36,
            width: width,
            child: button,
          ),
        ),
      ),
    );
  }
}

/// Unified canonical button primitive for VTS applications.
///
/// Provides a single polymorphic entrypoint to primary, secondary,
/// destructive, and compact buttons with zero design-token drift.
class VtsButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final VtsButtonVariant variant;
  final bool isLoading;
  final IconData? icon;
  final double? width;

  const VtsButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = VtsButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.width,
  });

  const VtsButton.primary({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : variant = VtsButtonVariant.primary;

  const VtsButton.secondary({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : variant = VtsButtonVariant.secondary;

  const VtsButton.destructive({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : variant = VtsButtonVariant.destructive;

  const VtsButton.compact({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
  }) : variant = VtsButtonVariant.compact;

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case VtsButtonVariant.primary:
        return PrimaryButton(
          label: label,
          onPressed: onPressed,
          isLoading: isLoading,
          icon: icon,
          width: width,
        );
      case VtsButtonVariant.secondary:
        return SecondaryButton(
          label: label,
          onPressed: onPressed,
          isLoading: isLoading,
          icon: icon,
          width: width,
        );
      case VtsButtonVariant.destructive:
        return DestructiveButton(
          label: label,
          onPressed: onPressed,
          isLoading: isLoading,
          icon: icon,
          width: width,
        );
      case VtsButtonVariant.compact:
        return VtsCompactButton(
          label: label,
          onPressed: onPressed,
          isLoading: isLoading,
          icon: icon,
          width: width,
        );
    }
  }
}

/// Canonical lightweight text button for inline card actions and text CTAs.
///
/// Ensures minimum touch target (48x48) while maintaining a tight, compact
/// visual representation that prevents infinite width constraints inside Rows.
class VtsTextButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? color;
  final bool isLoading;
  final EdgeInsetsGeometry? padding;
  final double fontSize;
  final FontWeight fontWeight;

  const VtsTextButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.color,
    this.isLoading = false,
    this.padding,
    this.fontSize = 12.0,
    this.fontWeight = FontWeight.w600,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? context.vtsProductTheme.primary;
    final isEnabled = onPressed != null && !isLoading;

    final childWidget = isLoading
        ? SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              valueColor: AlwaysStoppedAnimation<Color>(effectiveColor),
            ),
          )
        : icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: fontSize + 2, color: effectiveColor),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: fontWeight,
                      color: effectiveColor,
                    ),
                  ),
                ],
              )
            : Text(
                label,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                  color: effectiveColor,
                ),
              );

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppSpacing.minTouchTarget,
          minHeight: AppSpacing.minTouchTarget,
        ),
        child: TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: effectiveColor,
            padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.padded,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
          ),
          child: childWidget,
        ),
      ),
    );
  }
}

/// Canonical button aliases kept for backward compatibility.
@Deprecated('Use PrimaryButton or VtsButton instead.')
typedef VtsPrimaryButton = PrimaryButton;

@Deprecated('Use SecondaryButton or VtsButton instead.')
typedef VtsSecondaryButton = SecondaryButton;

@Deprecated('Use DestructiveButton or VtsButton instead.')
typedef VtsDangerButton = DestructiveButton;
