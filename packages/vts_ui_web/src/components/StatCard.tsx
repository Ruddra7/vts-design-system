import React from 'react';

export type SemanticCardVariant =
  | 'blue'
  | 'green'
  | 'amber'
  | 'red'
  | 'rose'
  | 'purple'
  | 'cyan'
  | 'teal'
  | 'neutral'
  | 'default';

export interface StatCardProps {
  title: string;
  value: React.ReactNode;
  subtitle?: React.ReactNode;
  subValue?: React.ReactNode;
  status?: string;
  semanticVariant?: SemanticCardVariant;
  icon?: React.ReactNode;
  valueColor?: string;
  titleColor?: string;
  className?: string;
}

export function StatCard({
  title,
  value,
  subtitle,
  subValue,
  status,
  semanticVariant,
  icon,
  valueColor,
  titleColor = 'var(--text-muted)',
  className = '',
}: StatCardProps) {
  const actualSubtitle = subtitle || subValue;

  // Resolve semantic variant from status if not explicitly given
  const resolvedVariant: SemanticCardVariant | undefined =
    semanticVariant ||
    (status === 'warning'
      ? 'amber'
      : status === 'danger'
      ? 'red'
      : status === 'success'
      ? 'green'
      : undefined);

  // Determine card variant class
  const variantClass = resolvedVariant && resolvedVariant !== 'default'
    ? `stat-card-${resolvedVariant}`
    : '';

  // Default value color based on semantic variant
  const getDefaultValueColor = () => {
    switch (resolvedVariant) {
      case 'blue':
        return 'var(--accent-blue, #1E40AF)';
      case 'green':
        return 'var(--accent-green, #15803D)';
      case 'amber':
        return 'var(--accent-amber, #B45309)';
      case 'red':
      case 'rose':
        return 'var(--accent-rose, #B91C1C)';
      case 'purple':
        return 'var(--accent-purple, #6D28D9)';
      case 'cyan':
      case 'teal':
        return 'var(--accent-cyan, #0E7490)';
      default:
        return 'var(--text-primary)';
    }
  };

  const resolvedValueColor = valueColor || getDefaultValueColor();

  return (
    <div className={`stat-card ${variantClass} ${className}`.trim()}>
      <div>
        <div
          className="stat-title"
          style={{
            color: titleColor,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            gap: '0.5rem',
          }}
        >
          <span>{title}</span>
          {icon && (
            <span
              style={{
                display: 'inline-flex',
                alignItems: 'center',
                justifyContent: 'center',
                width: '26px',
                height: '26px',
                borderRadius: 'var(--radius-sm)',
                background: 'rgba(255, 255, 255, 0.75)',
                border: '1px solid rgba(15, 23, 42, 0.06)',
                boxShadow: '0 1px 2px rgba(15, 23, 42, 0.04)',
                opacity: 0.9,
              }}
            >
              {icon}
            </span>
          )}
        </div>
        <div className="stat-value stat-card-value font-tabular financial-number financial-number-lg" style={{ color: resolvedValueColor }}>
          {value}
        </div>
      </div>
      {actualSubtitle && (
        <div className="stat-card-subtitle helper-text" style={{ fontSize: '0.775rem', color: 'var(--text-secondary)', marginTop: '0.4rem' }}>
          {actualSubtitle}
        </div>
      )}
    </div>
  );
}
