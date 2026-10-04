import React from 'react';
import { Loader2 } from 'lucide-react';

export type ButtonVariant =
  | 'primary'
  | 'secondary'
  | 'tertiary'
  | 'ghost'
  | 'success'
  | 'danger'
  | 'destructive'
  | 'danger-outline'
  | 'destructive-outline';

export type ButtonSize = 'sm' | 'md' | 'lg';

export interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: ButtonVariant;
  size?: ButtonSize;
  loading?: boolean;
  isLoading?: boolean;
  loadingText?: string;
  icon?: React.ReactNode;
  iconPosition?: 'left' | 'right';
  fullWidth?: boolean;
  children?: React.ReactNode;
}

export function Button({
  variant = 'primary',
  size = 'md',
  loading = false,
  isLoading = false,
  loadingText,
  icon,
  iconPosition = 'left',
  fullWidth = false,
  children,
  className = '',
  disabled,
  ...props
}: ButtonProps) {
  const isCurrentlyLoading = loading || isLoading;

  // Generate class list preserving both semantic and shorthand variants
  const getVariantClasses = () => {
    switch (variant) {
      case 'destructive':
        return 'btn-destructive btn-danger';
      case 'destructive-outline':
        return 'btn-destructive-outline btn-danger-outline';
      case 'ghost':
        return 'btn-ghost btn-tertiary';
      case 'tertiary':
        return 'btn-tertiary';
      case 'secondary':
        return 'btn-secondary';
      case 'success':
        return 'btn-success';
      case 'danger-outline':
        return 'btn-danger-outline';
      case 'danger':
        return 'btn-danger';
      default:
        return 'btn-primary';
    }
  };

  const variantClass = getVariantClasses();
  const sizeClass = `btn-${size}`;
  const widthClass = fullWidth ? 'btn-full-width' : '';
  const loadingClass = isCurrentlyLoading ? 'is-loading' : '';

  const spinnerSize = size === 'sm' ? 13 : size === 'lg' ? 18 : 15;

  return (
    <button
      className={`btn ${variantClass} ${sizeClass} ${widthClass} ${loadingClass} ${className}`.trim()}
      disabled={disabled || isCurrentlyLoading}
      aria-busy={isCurrentlyLoading ? 'true' : undefined}
      aria-disabled={disabled || isCurrentlyLoading ? 'true' : undefined}
      {...props}
    >
      {isCurrentlyLoading ? (
        <>
          <Loader2 size={spinnerSize} className="animate-spin btn-spinner" aria-hidden="true" />
          <span>{loadingText || children}</span>
        </>
      ) : (
        <>
          {icon && iconPosition === 'left' && <span className="btn-icon-left">{icon}</span>}
          {children && <span>{children}</span>}
          {icon && iconPosition === 'right' && <span className="btn-icon-right">{icon}</span>}
        </>
      )}
    </button>
  );
}
