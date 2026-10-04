import React from 'react';
import { Loader2 } from 'lucide-react';

export type IconButtonVariant = 'ghost' | 'outline' | 'primary' | 'secondary' | 'danger' | 'success';
export type IconButtonSize = 'sm' | 'md' | 'lg';

export interface IconButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  icon: React.ReactNode;
  'aria-label': string;
  variant?: IconButtonVariant;
  size?: IconButtonSize;
  loading?: boolean;
  tooltip?: string;
}

export function IconButton({
  icon,
  'aria-label': ariaLabel,
  variant = 'ghost',
  size = 'md',
  loading = false,
  tooltip,
  className = '',
  disabled,
  ...props
}: IconButtonProps) {
  const variantClass = `btn-icon-${variant}`;
  const sizeClass = `btn-icon-${size}`;

  const spinnerSize = size === 'sm' ? 13 : size === 'lg' ? 18 : 15;

  return (
    <button
      type="button"
      className={`btn-icon ${variantClass} ${sizeClass} ${className}`.trim()}
      aria-label={ariaLabel}
      title={tooltip || ariaLabel}
      disabled={disabled || loading}
      aria-busy={loading || undefined}
      aria-disabled={disabled || loading || undefined}
      {...props}
    >
      {loading ? (
        <Loader2 size={spinnerSize} className="animate-spin" aria-hidden="true" />
      ) : (
        icon
      )}
    </button>
  );
}
