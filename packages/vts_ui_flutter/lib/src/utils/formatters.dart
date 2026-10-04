import 'package:intl/intl.dart';

/// Formatting utilities for financial currency, numbers, and dates.
abstract final class Formatters {
  static final DateFormat _displayDateFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _displayDateTimeFormat = DateFormat(
    'dd MMM yyyy, hh:mm a',
  );

  /// Resolves standard currency symbol if not explicitly provided.
  static String resolveCurrencySymbol(String currency) {
    return switch (currency.toUpperCase().trim()) {
      'INR' => '₹',
      'USD' => r'$',
      'EUR' => '€',
      'GBP' => '£',
      'JPY' => '¥',
      _ => currency,
    };
  }

  /// Generic domain-neutral currency formatter.
  ///
  /// Requires explicit [currency] and [locale] configuration.
  static String formatCurrencyExplicit(
    num amount, {
    required String currency,
    required String locale,
    int decimalDigits = 2,
    String? symbol,
  }) {
    final sym = symbol ?? resolveCurrencySymbol(currency);
    return NumberFormat.currency(
      locale: locale,
      symbol: sym,
      decimalDigits: decimalDigits,
    ).format(amount);
  }

  /// Formats amount in currency format without decimals.
  ///
  /// Requires explicit [currency] and [locale].
  static String formatCurrencyCompact(
    num amount, {
    required String currency,
    required String locale,
    String? symbol,
  }) {
    final sym = symbol ?? resolveCurrencySymbol(currency);
    return NumberFormat.currency(
      locale: locale,
      symbol: sym,
      decimalDigits: 0,
    ).format(amount);
  }

  static final RegExp _tzOffsetRegex = RegExp(
    r'(?:Z|[+-]\d{2}(?::?\d{2})?)$',
    caseSensitive: false,
  );
  static final RegExp _dateOnlyRegex = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  /// Parses standard ISO date string or DateTime into readable format (e.g. 17 Sep 2026).
  static String formatDate(DateTime date) {
    return _displayDateFormat.format(date.toLocal());
  }

  /// Formats standard ISO date string or DateTime with time (e.g. 17 Sep 2026, 12:30 PM).
  static String formatDateTime(DateTime dateTime) {
    return _displayDateTimeFormat.format(dateTime.toLocal());
  }

  /// Parses an ISO 8601 date string from the backend into a formatted display string.
  /// Returns an empty string if parsing fails, never throws.
  static String formatDateFromString(String? isoString) {
    if (isoString == null || isoString.isEmpty) return '';
    final dt = tryParseBackendDateTime(isoString);
    if (dt == null) return '';
    return _displayDateFormat.format(dt.toLocal());
  }

  /// Parses a backend ISO-8601 timestamp string or DateTime into an authoritative [DateTime] instant.
  ///
  /// - Explicit UTC (`Z`): parsed as UTC instant.
  /// - Explicit offset (`+05:30`, `-05:00`): parsed as UTC instant.
  /// - Legacy timezone-less string (`2026-09-24T11:41:04`): treated as UTC per VTS contract.
  /// - Date-only string (`2026-09-24`): parsed without timezone conversion.
  ///
  /// Returns [fallback] (or [DateTime.now()] if null) when value cannot be parsed. Never throws.
  static DateTime parseBackendDateTime(dynamic value, {DateTime? fallback}) {
    return tryParseBackendDateTime(value) ?? fallback ?? DateTime.now();
  }

  /// Safely attempts to parse a backend ISO-8601 timestamp into a [DateTime] instant.
  /// Returns null if the value is null, empty, or unparseable. Never throws.
  static DateTime? tryParseBackendDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is! String) return null;

    final str = value.trim();
    if (str.isEmpty) return null;

    try {
      if (_dateOnlyRegex.hasMatch(str)) {
        return DateTime.parse(str);
      }
      if (_tzOffsetRegex.hasMatch(str)) {
        return DateTime.parse(str);
      }
      // VTS Contract: Stored backend timestamps without timezone suffix are UTC instants
      return DateTime.parse('${str}Z');
    } catch (_) {
      return null;
    }
  }

  /// Safely parses a [dynamic] JSON value (num, int, double, or numeric String)
  /// from the backend into a [double] for display.
  ///
  /// Returns 0.0 for null or unparseable values. Never throws.
  /// The backend remains the source of truth — this is display-only.
  static double parseAmount(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  static final DateFormat _dayMonthFormat = DateFormat('d MMM');

  /// Formats a [DateTime] into a human-friendly relative string in local time.
  ///
  /// - < 1 minute: "Just now"
  /// - < 60 minutes: "12m ago"
  /// - < 24 hours on same day: "2h ago"
  /// - Calendar yesterday: "Yesterday"
  /// - Current year: "15 Sep"
  /// - Other years: "15 Sep 2025"
  static String formatRelativeTime(DateTime dateTime, {DateTime? now}) {
    final current = (now ?? DateTime.now()).toLocal();
    final target = dateTime.toLocal();
    final difference = current.difference(target);

    if (difference.isNegative || difference.inSeconds < 60) {
      return 'Just now';
    }
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    }
    if (difference.inHours < 24 && current.day == target.day) {
      return '${difference.inHours}h ago';
    }

    final yesterday = DateTime(current.year, current.month, current.day - 1);
    if (target.year == yesterday.year &&
        target.month == yesterday.month &&
        target.day == yesterday.day) {
      return 'Yesterday';
    }

    if (target.year == current.year) {
      return _dayMonthFormat.format(target);
    }
    return _displayDateFormat.format(target);
  }
}
