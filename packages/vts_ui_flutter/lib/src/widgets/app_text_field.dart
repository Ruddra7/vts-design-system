import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Themed text input field for VTS forms.
///
/// Wraps [TextFormField] with the canonical VTS styling so
/// individual screens never need to configure borders, fill, or hint styles.
///
/// Features:
/// - 48dp minimum field height constraint
/// - Standard Plus Jakarta Sans typography
/// - Prefix/suffix icon slots respecting touch targets
/// - Accessible label, hint, and error semantics
///
/// Usage:
/// ```dart
/// AppTextField(
///   label: 'Email Address',
///   controller: _emailController,
///   keyboardType: TextInputType.emailAddress,
///   prefixIcon: Icons.email_outlined,
/// )
/// ```
class AppTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final IconData? prefixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onFieldSubmitted;
  final ValueChanged<String>? onChanged;
  final bool autocorrect;
  final TextCapitalization textCapitalization;
  final int? maxLines;
  final int? minLines;
  final bool enabled;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final bool readOnly;
  final void Function()? onTap;
  final String? prefixText;
  final bool labelAbove;
  final String? helperText;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.helperText,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.validator,
    this.onFieldSubmitted,
    this.onChanged,
    this.autocorrect = true,
    this.textCapitalization = TextCapitalization.none,
    this.maxLines = 1,
    this.minLines,
    this.enabled = true,
    this.focusNode,
    this.textInputAction,
    this.readOnly = false,
    this.onTap,
    this.prefixText,
    this.labelAbove = true,
  });

  @override
  Widget build(BuildContext context) {
    if (labelAbove) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.inputLabel.copyWith(
              color: enabled ? AppColors.textPrimary : AppColors.textDisabled,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (helperText != null && helperText!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              helperText!,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          _buildField(context, inlineLabel: false),
        ],
      );
    }
    return _buildField(context, inlineLabel: true);
  }

  Widget _buildField(BuildContext context, {required bool inlineLabel}) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.buttonHeight),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        autocorrect: autocorrect,
        textCapitalization: textCapitalization,
        maxLines: obscureText ? 1 : maxLines,
        minLines: minLines,
        enabled: enabled,
        focusNode: focusNode,
        textInputAction: textInputAction,
        readOnly: readOnly,
        onTap: onTap,
        onChanged: onChanged,
        style: AppTextStyles.inputText.copyWith(
          color: enabled ? AppColors.textPrimary : AppColors.textDisabled,
        ),
        decoration: InputDecoration(
          labelText: inlineLabel ? label : null,
          hintText: hint,
          prefixText: prefixText,
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, size: 20, color: AppColors.textSecondary)
              : null,
          suffixIcon: suffixIcon,
        ),
        validator: validator,
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }
}
