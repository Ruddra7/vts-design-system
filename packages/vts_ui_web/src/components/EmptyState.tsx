import React, { type ReactNode } from 'react';
import { Inbox } from 'lucide-react';

export interface EmptyStateProps {
  title: string;
  description?: ReactNode;
  icon?: ReactNode;
  action?: ReactNode;
  variant?: 'card' | 'table';
  className?: string;
  style?: React.CSSProperties;
}

export function EmptyState({
  title,
  description,
  icon = <Inbox size={36} color="var(--text-muted)" />,
  action,
  variant = 'card',
  className = '',
  style,
}: EmptyStateProps) {
  const isTable = variant === 'table';

  const containerStyles: React.CSSProperties = isTable
    ? {
        padding: '2.5rem 1.5rem',
        textAlign: 'center',
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        justifyContent: 'center',
        gap: '0.65rem',
        background: 'transparent',
        border: 'none',
        borderRadius: 0,
        boxShadow: 'none',
        width: '100%',
        ...style,
      }
    : {
        padding: '3rem 1.5rem',
        textAlign: 'center',
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        justifyContent: 'center',
        gap: '0.75rem',
        background: 'var(--bg-card)',
        borderRadius: 'var(--radius-md)',
        border: '1px solid var(--border)',
        ...style,
      };

  return (
    <div
      className={`empty-state ${isTable ? 'empty-state-table' : 'empty-state-card'} ${className}`.trim()}
      style={containerStyles}
    >
      {icon && <div style={{ opacity: 0.85, marginBottom: '0.15rem' }}>{icon}</div>}
      <h3
        style={{
          margin: 0,
          fontSize: '1.05rem',
          fontWeight: 600,
          color: 'var(--text-primary)',
        }}
      >
        {title}
      </h3>
      {description && (
        <div
          style={{
            margin: 0,
            fontSize: '0.85rem',
            color: 'var(--text-secondary)',
            maxWidth: '380px',
            lineHeight: 1.45,
          }}
        >
          {description}
        </div>
      )}
      {action && <div style={{ marginTop: '0.5rem' }}>{action}</div>}
    </div>
  );
}
