import React from 'react';

export type VtsStatusVariant = 'neutral' | 'info' | 'success' | 'warning' | 'danger';

export type BadgeVariant = VtsStatusVariant | string;

export interface BadgeProps {
  variant?: BadgeVariant | string;
  children: React.ReactNode;
  className?: string;
  style?: React.CSSProperties;
}

export function Badge({ variant = 'neutral', children, className = '', style }: BadgeProps) {
  const normalizedVariant = variant.toLowerCase().replace(/_/g, '-');
  const variantClass = `badge-${normalizedVariant}`;

  return (
    <span className={`badge ${variantClass} ${className}`.trim()} style={style}>
      {children}
    </span>
  );
}

/** @deprecated Use Badge instead. Kept for backward compatibility. */
export const VtsBadge = Badge;

/** @deprecated Use Badge instead. Kept for backward compatibility. */
export const VtsStatusBadge = Badge;

/** @deprecated Use Badge instead. Kept for backward compatibility. */
export const VtsStatusChip = Badge;
