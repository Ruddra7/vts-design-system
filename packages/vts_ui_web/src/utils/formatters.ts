export interface FormatCurrencyOptions {
  negativeStyle?: 'minus' | 'parentheses';
  hideZeroDecimals?: boolean;
  locale?: string;
  precision?: number;
  symbol?: string;
}

export function resolveCurrencySymbol(currency: string): string {
  switch (currency.toUpperCase()) {
    case 'INR':
      return '₹';
    case 'USD':
      return '$';
    case 'EUR':
      return '€';
    case 'GBP':
      return '£';
    case 'JPY':
      return '¥';
    default:
      return `${currency} `;
  }
}

/**
 * Domain-neutral currency formatter.
 * Requires explicit currency and locale, with no silent Indian/Finance defaults.
 */
export function formatCurrencyExplicit(
  amount: number | null | undefined,
  currency: string,
  locale: string,
  options?: FormatCurrencyOptions
): string {
  const val = Number(amount || 0);
  const isNegative = val < 0;
  const precision = options?.precision ?? 2;
  const hasDecimals = Math.abs(val % 1) > 0.0001;
  const minDigits = options?.hideZeroDecimals ? (hasDecimals ? precision : 0) : precision;
  const symbol = options?.symbol ?? resolveCurrencySymbol(currency);

  const absFormatted = Math.abs(val).toLocaleString(locale, {
    minimumFractionDigits: minDigits,
    maximumFractionDigits: precision,
  });

  if (isNegative) {
    if (options?.negativeStyle === 'parentheses') {
      return `(${symbol}${absFormatted})`;
    }
    return `-${symbol}${absFormatted}`;
  }

  return `${symbol}${absFormatted}`;
}
