import 'package:flutter/material.dart';
import '../theme/index.dart';
import 'vts_icon_button.dart';

/// Canonical search bar widget for VTS list screens.
///
/// Features:
/// - Exactly 48dp container height
/// - Elevated surface background with 12dp radius and 1dp border
/// - 20dp leading search icon
/// - Clear button with guaranteed 48dp interactive hit target
/// - Accessible semantics and smooth interaction feedback
///
/// Usage:
/// ```dart
/// VtsSearchBar(
///   controller: _searchController,
///   hintText: 'Search records, documents, or items...',
///   onChanged: (q) => _filterItems(q),
/// )
/// ```
class VtsSearchBar extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final String hintText;
  final bool autoFocus;

  const VtsSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.hintText = 'Search...',
    this.autoFocus = false,
  });

  @override
  State<VtsSearchBar> createState() => _VtsSearchBarState();
}

class _VtsSearchBarState extends State<VtsSearchBar> {
  late final TextEditingController _controller;
  bool _isInternalController = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = TextEditingController();
      _isInternalController = true;
    }
    _controller.addListener(_handleTextChange);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChange);
    if (_isInternalController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _handleTextChange() {
    if (mounted) setState(() {});
  }

  void _handleClear() {
    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    final hasText = _controller.text.isNotEmpty;

    return Semantics(
      textField: true,
      label: widget.hintText,
      child: Container(
        height: AppSpacing.buttonHeight,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border, width: 1.0),
        ),
        child: Row(
          children: [
            const SizedBox(width: AppSpacing.md),
            const Icon(
              Icons.search_rounded,
              size: 20,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: TextField(
                controller: _controller,
                autofocus: widget.autoFocus,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textDisabled,
                  ),
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (hasText)
              VtsIconButton(
                icon: Icons.clear_rounded,
                iconSize: 18,
                color: AppColors.textSecondary,
                tooltip: 'Clear search',
                onPressed: _handleClear,
              )
            else
              const SizedBox(width: AppSpacing.sm),
          ],
        ),
      ),
    );
  }
}
