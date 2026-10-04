import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Multiline text area for VTS forms.
///
/// Shares the canonical visual language of [AppTextField] while providing
/// predictable multiline behavior, character limits, and focus styling.
///
/// Usage:
/// ```dart
/// VtsTextArea(
///   label: 'Justification / Reason',
///   hint: 'Explain why the bill is missing...',
///   controller: _reasonController,
///   minLines: 3,
///   maxLines: 5,
/// )
/// ```
class VtsTextArea extends StatelessWidget {
  final String label;
  final String? hint;
  final String? helperText;
  final TextEditingController? controller;
  final int minLines;
  final int maxLines;
  final int? maxLength;
  final bool enabled;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final String? Function(String?)? validator;
  final bool labelAbove;

  const VtsTextArea({
    super.key,
    required this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.minLines = 3,
    this.maxLines = 5,
    this.maxLength,
    this.enabled = true,
    this.focusNode,
    this.onChanged,
    this.validator,
    this.labelAbove = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveMinLines = minLines > maxLines ? maxLines : minLines;
    final field = TextFormField(
      controller: controller,
      focusNode: focusNode,
      minLines: effectiveMinLines,
      maxLines: maxLines,
      maxLength: maxLength,
      enabled: enabled,
      onChanged: onChanged,
      validator: validator,
      keyboardType: TextInputType.multiline,
      style: AppTextStyles.inputText.copyWith(
        color: enabled ? AppColors.textPrimary : AppColors.textDisabled,
      ),
      decoration: InputDecoration(
        hintText: hint,
        helperText: labelAbove ? null : helperText,
        errorText: errorText,
        alignLabelWithHint: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
      ),
    );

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
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          field,
        ],
      );
    }

    return field;
  }
}
