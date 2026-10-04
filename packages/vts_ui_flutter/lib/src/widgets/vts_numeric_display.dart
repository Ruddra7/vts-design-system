import 'package:flutter/material.dart';
import '../theme/index.dart';
import '../utils/formatters.dart';

/// Numeric and monetary display sizes.
enum VtsNumericSize { hero, large, medium, small }

/// Domain-neutral canonical numeric and monetary presentation primitive for VTS applications.
///
/// Designed to be reused across all VTS products (Finance, GG, Operations, ViprasPlus).
///
/// Requires explicit [currency] and [locale] configuration and contains NO
/// Finance-specific concepts, NO hardcoded 'INR', NO hardcoded 'en_IN', and NO hardcoded '₹'.
class VtsNumericDisplay extends StatelessWidget {
  /// The amount to display. Accepts [num], [int], [double], or a numeric [String].
  final dynamic amount;

  /// Currency code (e.g. 'USD', 'EUR', 'GBP', 'INR', 'JPY').
  final String currency;

  /// Locale identifier (e.g. 'en_US', 'de_DE', 'en_GB', 'en_IN').
  final String locale;

  /// Explicit decimal digits. If null, standard 2 decimals (or 0 if compact) are used.
  final int? precision;

  /// Explicit currency symbol override (e.g. '$', '€', '£', '₹', '¥').
  final String? symbol;

  /// Display size variant.
  final VtsNumericSize size;

  /// Optional text color override.
  final Color? color;

  /// Whether to prefix positive amounts with '+'.
  final bool showSign;

  /// Whether to format compactly without decimal places.
  final bool compact;

  const VtsNumericDisplay({
    super.key,
    required this.amount,
    required this.currency,
    required this.locale,
    this.precision,
    this.symbol,
    this.size = VtsNumericSize.medium,
    this.color,
    this.showSign = false,
    this.compact = false,
  });

  static double _parseAmount(dynamic raw) {
    if (raw == null) return 0.0;
    if (raw is num) return raw.toDouble();
    if (raw is String) {
      var s = raw.trim();
      if (s.isEmpty) return 0.0;
      final isNeg = s.startsWith('-') || s.startsWith('−') || s.startsWith('(');
      // Remove any leading/trailing characters that are not digits, dot, or comma
      s = s.replaceAll(RegExp(r'[^0-9.,]'), '');
      if (s.contains(',') && !s.contains('.')) {
        s = s.replaceAll(',', '.');
      } else if (s.contains(',') && s.contains('.')) {
        s = s.replaceAll(',', '');
      }
      final parsed = double.tryParse(s) ?? 0.0;
      return isNeg ? -parsed.abs() : parsed;
    }
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final value = _parseAmount(amount);
    final isNegative = value < 0;

    final resolvedSymbol = symbol ?? Formatters.resolveCurrencySymbol(currency);
    final decimals = precision ?? (compact ? 0 : 2);

    final formatted = compact
        ? Formatters.formatCurrencyCompact(
            value.abs(),
            currency: currency,
            locale: locale,
            symbol: resolvedSymbol,
          )
        : Formatters.formatCurrencyExplicit(
            value.abs(),
            currency: currency,
            locale: locale,
            decimalDigits: decimals,
            symbol: resolvedSymbol,
          );

    final displayText = (isNegative || (showSign && value > 0))
        ? '${isNegative ? '−' : '+'}$formatted'
        : formatted;

    final effectiveColor = color ??
        (isNegative ? AppColors.danger : AppColors.textPrimary);

    final style = _styleForSize(size).copyWith(
      color: effectiveColor,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Semantics(
      label: 'Amount: $displayText',
      child: Text(
        displayText,
        style: style,
        maxLines: 1,
        softWrap: false,
      ),
    );
  }

  TextStyle _styleForSize(VtsNumericSize s) {
    return switch (s) {
      VtsNumericSize.hero => AppTextStyles.moneyHero,
      VtsNumericSize.large => AppTextStyles.moneyLarge,
      VtsNumericSize.medium => AppTextStyles.moneyMedium,
      VtsNumericSize.small => AppTextStyles.moneySmall,
    };
  }
}
