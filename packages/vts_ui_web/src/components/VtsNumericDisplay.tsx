import React from 'react';
import { formatCurrencyExplicit } from '../utils/formatters';

export type VtsNumericDisplayVariant = 'default' | 'positive' | 'negative' | 'muted';

export interface VtsNumericDisplayProps {
  amount?: number | string | null;
  /** Explicit currency code (e.g. 'USD', 'EUR', 'GBP', 'INR', 'JPY') */
  currency: string;
  /** Explicit locale code (e.g. 'en-US', 'de-DE', 'en-GB', 'en-IN') */
  locale: string;
  precision?: number;
  hideZeroDecimals?: boolean;
  negativeStyle?: 'minus' | 'parentheses';
  variant?: VtsNumericDisplayVariant;
  size?: 'sm' | 'md' | 'lg' | 'xl';
  weight?: 400 | 500 | 600 | 700;
  align?: 'left' | 'right' | 'center';
  className?: string;
  style?: React.CSSProperties;
}

/**
 * Domain-neutral canonical numeric and monetary presentation primitive for VTS applications.
 *
 * Designed to be reused across all VTS products (Finance, GG, Operations, ViprasPlus).
 *
 * Requires explicit [currency] and [locale] configuration and contains NO
 * Finance-specific concepts, NO hardcoded 'INR', NO hardcoded 'en-IN', and NO hardcoded '₹'.
 */
export function VtsNumericDisplay({
  amount,
  currency,
  locale,
  precision = 2,
  variant = 'default',
  negativeStyle = 'minus',
  hideZeroDecimals = false,
  align = 'right',
  size = 'md',
  weight = 500,
  className = '',
  style = {},
}: VtsNumericDisplayProps) {
  let numericValue: number | null = null;
  let isInvalid = false;

  if (amount === null || amount === undefined || amount === '') {
    numericValue = null;
  } else if (typeof amount === 'number') {
    if (isNaN(amount)) {
      isInvalid = true;
    } else {
      numericValue = amount;
    }
  } else if (typeof amount === 'string') {
    const trimmed = amount.trim();
    if (trimmed === '') {
      numericValue = null;
    } else {
      const parsed = Number(trimmed);
      if (isNaN(parsed)) {
        isInvalid = true;
      } else {
        numericValue = parsed;
      }
    }
  }

  // Semantic color mapping
  let color = 'var(--text-primary)';
  if (variant === 'positive') {
    color = 'var(--accent-green, #15803D)';
  } else if (variant === 'negative') {
    color = 'var(--accent-rose, #B91C1C)';
  } else if (variant === 'muted') {
    color = 'var(--text-muted)';
  }

  const fontSizeMap = {
    sm: '0.8125rem',
    md: '0.875rem',
    lg: '1.125rem',
    xl: '1.5rem',
  };

  // If input is null, empty string, or invalid numeric string, render placeholder without outputting NaN
  if (numericValue === null || isInvalid) {
    return (
      <span
        className={`font-tabular financial-number ${className}`.trim()}
        style={{
          display: 'inline-block',
          textAlign: align,
          color: 'var(--text-muted)',
          fontSize: fontSizeMap[size],
          fontWeight: weight,
          letterSpacing: '-0.01em',
          ...style,
        }}
      >
        —
      </span>
    );
  }

  const formatted = formatCurrencyExplicit(numericValue, currency, locale, {
    negativeStyle,
    hideZeroDecimals,
    precision,
  });

  return (
    <span
      className={`font-tabular financial-number ${variant !== 'default' ? `financial-number-${variant}` : ''} ${className}`.trim()}
      style={{
        display: 'inline-block',
        textAlign: align,
        color,
        fontSize: fontSizeMap[size],
        fontWeight: weight,
        letterSpacing: '-0.01em',
        ...style,
      }}
    >
      {formatted}
    </span>
  );
}
