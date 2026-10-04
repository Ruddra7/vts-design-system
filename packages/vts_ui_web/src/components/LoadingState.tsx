import React from 'react';
import { Loader2 } from 'lucide-react';

export interface LoadingStateProps {
  message?: string;
  size?: 'sm' | 'md' | 'lg';
  variant?: 'inline' | 'card' | 'page';
  className?: string;
  style?: React.CSSProperties;
}

export function LoadingState({
  message = 'Loading...',
  size = 'md',
  variant = 'card',
  className = '',
  style,
}: LoadingStateProps) {
  const iconSize = size === 'sm' ? 18 : size === 'lg' ? 32 : 24;
  const fontSize = size === 'sm' ? '0.8rem' : size === 'lg' ? '1rem' : '0.875rem';

  const defaultPadding =
    variant === 'inline'
      ? '1rem 0.5rem'
      : variant === 'page'
      ? '6rem 1.5rem'
      : '3rem 1.5rem';

  const defaultGap = variant === 'inline' ? '0.5rem' : '0.75rem';

  return (
    <div
      className={`vts-loading-state ${className}`.trim()}
      role="status"
      aria-live="polite"
      style={{
        padding: defaultPadding,
        textAlign: 'center',
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        justifyContent: 'center',
        gap: defaultGap,
        color: 'var(--text-muted)',
        ...style,
      }}
    >
      <Loader2
        size={iconSize}
        className="animate-spin vts-spinner"
        color="var(--primary-ui)"
        aria-hidden="true"
      />
      {message && (
        <div style={{ fontSize, fontWeight: 500 }}>
          {message}
        </div>
      )}
    </div>
  );
}
