import 'package:flutter/material.dart';
import '../theme/index.dart';
import '../utils/formatters.dart';

/// Themed date picker input field for VTS forms.
///
/// Features:
/// - Exactly 48dp interactive container height
/// - Calendar prefix icon (20dp, [AppColors.textSecondary])
/// - Standard [showDatePicker] dialog with canonical theme
/// - Authoritative date formatting via [Formatters.formatDate]
/// - Accessible semantics and clear disabled/error states
///
/// Usage:
/// ```dart
/// VtsDateField(
///   label: 'Effective Date',
///   selectedDate: _effectiveDate,
///   onDateSelected: (date) => setState(() => _effectiveDate = date),
/// )
/// ```
class VtsDateField extends StatelessWidget {
  final String label;
  final String? helperText;
  final String? errorText;
  final DateTime? selectedDate;
  final ValueChanged<DateTime>? onDateSelected;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool enabled;
  final bool labelAbove;
  final String placeholder;

  const VtsDateField({
    super.key,
    required this.label,
    this.helperText,
    this.errorText,
    this.selectedDate,
    this.onDateSelected,
    this.firstDate,
    this.lastDate,
    this.enabled = true,
    this.labelAbove = true,
    this.placeholder = 'Select date',
  });

  Future<void> _pickDate(BuildContext context) async {
    if (!enabled) return;

    final initial = selectedDate ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate ?? DateTime(2020),
      lastDate: lastDate ?? DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: context.vtsProductTheme.primary,
              onPrimary: context.vtsProductTheme.onPrimary,
              surface: AppColors.surface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && onDateSelected != null) {
      onDateSelected!(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
    final formattedDate = selectedDate != null
        ? Formatters.formatDate(selectedDate!)
        : null;

    final content = InkWell(
      onTap: enabled ? () => _pickDate(context) : null,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.buttonHeight),
        child: Container(
          height: AppSpacing.buttonHeight,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          decoration: BoxDecoration(
            color: enabled ? AppColors.surface : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: hasError
                  ? AppColors.danger
                  : AppColors.border,
              width: hasError ? 1.5 : 1.0,
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 20,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  formattedDate ?? placeholder,
                  style: AppTextStyles.inputText.copyWith(
                    color: formattedDate != null
                        ? (enabled ? AppColors.textPrimary : AppColors.textDisabled)
                        : AppColors.textDisabled,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final semanticText = formattedDate ?? placeholder;
    final fieldWidget = Semantics(
      button: true,
      enabled: enabled,
      label: '$label: $semanticText',
      child: content,
    );

    if (labelAbove) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.inputLabel.copyWith(
              color: hasError
                  ? AppColors.danger
                  : (enabled ? AppColors.textPrimary : AppColors.textDisabled),
              fontWeight: FontWeight.w600,
            ),
          ),
          if (helperText != null && !hasError) ...[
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
          fieldWidget,
          if (hasError) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 14,
                  color: AppColors.danger,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    errorText!,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      );
    }

    return fieldWidget;
  }
}
