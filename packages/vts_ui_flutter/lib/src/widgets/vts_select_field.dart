import 'package:flutter/material.dart';
import '../theme/index.dart';

/// Sentinel marker used to distinguish a user choosing to clear a nullable value
/// from dismissing the bottom sheet without a selection.
final class _ClearSelectionToken {
  const _ClearSelectionToken();
}

const _kClearToken = _ClearSelectionToken();

/// Reusable VTS specialized select field.
///
/// Follows the canonical VTS field design system:
/// - Label placed above the field with optional helper or inline error text
/// - Standard 56dp height closed field container with clean border and focus states
/// - Opens a custom modal bottom-sheet selector with live search filtering,
///   checkmark indicators, clear selection support, and subtle primary highlights.
class VtsSelectField<T> extends StatefulWidget {
  final String label;
  final String? helperText;
  final T? value;
  final String? placeholder;
  final List<T> items;
  final String Function(T item) itemLabel;
  final String? Function(T item)? itemSubtitle;
  final Widget Function(T item)? leadingIcon;
  final Widget? fieldLeadingIcon;
  final bool searchable;
  final String? searchHint;
  final bool enabled;
  final String? errorText;
  final ValueChanged<T?>? onChanged;
  final bool clearable;
  final String? clearLabel;
  final bool isLoading;
  final String? emptyMessage;
  final String? sheetTitle;
  final String? sheetSubtitle;
  final bool labelAbove;

  const VtsSelectField({
    super.key,
    required this.label,
    this.helperText,
    required this.value,
    this.placeholder,
    required this.items,
    required this.itemLabel,
    this.itemSubtitle,
    this.leadingIcon,
    this.fieldLeadingIcon,
    this.searchable = false,
    this.searchHint,
    this.enabled = true,
    this.errorText,
    this.onChanged,
    this.clearable = false,
    this.clearLabel,
    this.isLoading = false,
    this.emptyMessage,
    this.sheetTitle,
    this.sheetSubtitle,
    this.labelAbove = true,
  });

  @override
  State<VtsSelectField<T>> createState() => _VtsSelectFieldState<T>();
}

class _VtsSelectFieldState<T> extends State<VtsSelectField<T>> {
  bool _isOpen = false;

  Future<void> _openSelector() async {
    if (!widget.enabled || widget.isLoading) return;

    setState(() => _isOpen = true);

    try {
      final selected = await showModalBottomSheet<dynamic>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
        ),
        builder: (ctx) => _VtsSelectSheet<T>(
          label: widget.label,
          sheetTitle: widget.sheetTitle ?? 'Select ${widget.label}',
          sheetSubtitle: widget.sheetSubtitle,
          value: widget.value,
          items: widget.items,
          itemLabel: widget.itemLabel,
          itemSubtitle: widget.itemSubtitle,
          leadingIcon: widget.leadingIcon,
          searchable: widget.searchable,
          searchHint: widget.searchHint,
          clearable: widget.clearable,
          clearLabel: widget.clearLabel ?? 'None',
          isLoading: widget.isLoading,
          emptyMessage: widget.emptyMessage,
        ),
      );

      if (!mounted) return;

      if (identical(selected, _kClearToken)) {
        widget.onChanged?.call(null);
      } else if (selected != null && selected is T) {
        widget.onChanged?.call(selected);
      }
    } finally {
      if (mounted) {
        setState(() => _isOpen = false);
      }
    }
  }

  Widget? _resolveFieldLeading() {
    if (widget.fieldLeadingIcon != null) {
      return widget.fieldLeadingIcon;
    }
    if (widget.value != null && widget.leadingIcon != null) {
      return widget.leadingIcon!(widget.value as T);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final productTheme = context.vtsProductTheme;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final leading = _resolveFieldLeading();

    final content = InkWell(
      onTap: widget.enabled ? _openSelector : null,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 12),
        decoration: BoxDecoration(
          color: !widget.enabled
              ? AppColors.surfaceElevated
              : (_isOpen ? productTheme.primary.withValues(alpha: 0.03) : AppColors.surface),
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: hasError
                ? AppColors.danger
                : (_isOpen ? productTheme.primary : AppColors.border),
            width: hasError ? 1.5 : (_isOpen ? 2.0 : 1.2),
          ),
          boxShadow: _isOpen
              ? [
                  BoxShadow(
                    color: productTheme.primary.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            if (leading != null) ...[
              leading,
              const SizedBox(width: AppSpacing.md),
            ],
            Expanded(
              child: widget.value != null
                  ? Text(
                      widget.itemLabel(widget.value as T),
                      style: AppTextStyles.inputText.copyWith(
                        color: widget.enabled ? AppColors.textPrimary : AppColors.textDisabled,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    )
                  : Text(
                      widget.placeholder ?? 'Select ${widget.label}',
                      style: AppTextStyles.inputHint.copyWith(
                        color: AppColors.textDisabled,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
            const SizedBox(width: AppSpacing.sm),
            AnimatedRotation(
              turns: _isOpen ? 0.25 : 0.0,
              duration: const Duration(milliseconds: 180),
              child: Icon(
                Icons.chevron_right_rounded,
                color: _isOpen
                    ? productTheme.primary
                    : (widget.enabled ? AppColors.textSecondary : AppColors.textDisabled),
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );

    if (widget.labelAbove) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.label,
            style: AppTextStyles.inputLabel.copyWith(
              color: hasError
                  ? AppColors.danger
                  : (_isOpen ? productTheme.primary : AppColors.textPrimary),
              fontWeight: FontWeight.w600,
            ),
          ),
          if (widget.helperText != null && !hasError) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              widget.helperText!,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          content,
          if (hasError) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.error_outline_rounded, size: 14, color: AppColors.danger),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    widget.errorText!,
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

    return content;
  }
}

class _VtsSelectSheet<T> extends StatefulWidget {
  final String label;
  final String sheetTitle;
  final String? sheetSubtitle;
  final T? value;
  final List<T> items;
  final String Function(T item) itemLabel;
  final String? Function(T item)? itemSubtitle;
  final Widget Function(T item)? leadingIcon;
  final bool searchable;
  final String? searchHint;
  final bool clearable;
  final String clearLabel;
  final bool isLoading;
  final String? emptyMessage;

  const _VtsSelectSheet({
    required this.label,
    required this.sheetTitle,
    this.sheetSubtitle,
    required this.value,
    required this.items,
    required this.itemLabel,
    this.itemSubtitle,
    this.leadingIcon,
    required this.searchable,
    this.searchHint,
    required this.clearable,
    required this.clearLabel,
    required this.isLoading,
    this.emptyMessage,
  });

  @override
  State<_VtsSelectSheet<T>> createState() => _VtsSelectSheetState<T>();
}

class _VtsSelectSheetState<T> extends State<_VtsSelectSheet<T>> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<T> get _filteredItems {
    if (_query.isEmpty) return widget.items;

    return widget.items.where((item) {
      final title = widget.itemLabel(item).toLowerCase();
      final subtitle = widget.itemSubtitle?.call(item)?.toLowerCase() ?? '';
      return title.contains(_query) || subtitle.contains(_query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredItems;
    final showClearRow = widget.clearable &&
        (_query.isEmpty || widget.clearLabel.toLowerCase().contains(_query));

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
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

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.sheetTitle,
                        style: AppTextStyles.headlineLarge.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (widget.sheetSubtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          widget.sheetSubtitle!,
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 22, color: AppColors.textSecondary),
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: 'Close',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Search Field
          if (widget.searchable) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: TextField(
                controller: _searchController,
                style: AppTextStyles.inputText.copyWith(fontSize: 14),
                decoration: InputDecoration(
                  hintText: widget.searchHint ?? 'Search ${widget.label.toLowerCase()}...',
                  hintStyle: AppTextStyles.inputHint.copyWith(fontSize: 14),
                  prefixIcon: const Icon(Icons.search_rounded, size: 20, color: AppColors.textSecondary),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, size: 18, color: AppColors.textSecondary),
                          onPressed: _searchController.clear,
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.surfaceElevated,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: BorderSide(color: context.vtsProductTheme.primary, width: 1.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],

          const Divider(height: 1, color: AppColors.border),

          // Options List
          Flexible(
            child: widget.isLoading
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: CircularProgressIndicator(color: context.vtsProductTheme.primary),
                    ),
                  )
                : ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.55,
                    ),
                    child: ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 8),
                      children: [
                        // Clearable Option (e.g. "None / General Overhead")
                        if (showClearRow)
                          _buildOptionTile(
                            context: context,
                            title: widget.clearLabel,
                            subtitle: null,
                            leading: const Icon(Icons.do_not_disturb_on_outlined, size: 20, color: AppColors.textSecondary),
                            isSelected: widget.value == null,
                            onTap: () => Navigator.of(context).pop(_kClearToken),
                          ),

                        // Filtered Items
                        ...filtered.map((item) {
                          final isSelected = widget.value != null && widget.value == item;
                          return _buildOptionTile(
                            context: context,
                            title: widget.itemLabel(item),
                            subtitle: widget.itemSubtitle?.call(item),
                            leading: widget.leadingIcon?.call(item),
                            isSelected: isSelected,
                            onTap: () => Navigator.of(context).pop(item),
                          );
                        }),

                        // Empty Search State
                        if (!showClearRow && filtered.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 36, horizontal: AppSpacing.lg),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.search_off_rounded, size: 36, color: AppColors.textDisabled),
                                const SizedBox(height: 8),
                                Text(
                                  widget.emptyMessage ?? 'No options found',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required BuildContext context,
    required String title,
    required String? subtitle,
    required Widget? leading,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: isSelected ? context.vtsProductTheme.primary.withValues(alpha: 0.06) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: ListTile(
          dense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 2),
          leading: leading,
          title: Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? context.vtsProductTheme.primary : AppColors.textPrimary,
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                )
              : null,
          trailing: isSelected
              ? Icon(Icons.check_rounded, color: context.vtsProductTheme.primary, size: 20)
              : null,
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),
      ),
    );
  }
}
