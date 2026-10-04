import React, { useEffect, useId } from 'react';
import { X } from 'lucide-react';
import { IconButton } from './IconButton';

export interface ModalProps {
  isOpen?: boolean;
  onClose: () => void;
  title: string;
  subtitle?: string;
  children: React.ReactNode;
  footer?: React.ReactNode;
  maxWidth?: string;
  size?: 'sm' | 'md' | 'lg' | 'xl';
  className?: string;
}

const sizeWidths: Record<string, string> = {
  sm: '440px',
  md: '580px',
  lg: '760px',
  xl: '960px',
};

export function ModalBody({
  children,
  className = '',
  style,
}: {
  children: React.ReactNode;
  className?: string;
  style?: React.CSSProperties;
}) {
  return (
    <div className={`modal-body-scroll ${className}`.trim()} style={style}>
      {children}
    </div>
  );
}

export function ModalFooter({
  children,
  className = '',
  style,
}: {
  children: React.ReactNode;
  className?: string;
  style?: React.CSSProperties;
}) {
  return (
    <div className={`modal-footer-pinned ${className}`.trim()} style={style}>
      {children}
    </div>
  );
}

export function Modal({
  isOpen = true,
  onClose,
  title,
  subtitle,
  children,
  footer,
  maxWidth,
  size = 'md',
  className = '',
}: ModalProps) {
  const titleId = useId();
  const resolvedMaxWidth = maxWidth || (size ? sizeWidths[size] : '580px');

  useEffect(() => {
    function handleKeyDown(e: KeyboardEvent) {
      if (e.key === 'Escape') onClose();
    }
    if (isOpen) {
      document.addEventListener('keydown', handleKeyDown);
      document.body.style.overflow = 'hidden';
    }
    return () => {
      document.removeEventListener('keydown', handleKeyDown);
      document.body.style.overflow = '';
    };
  }, [isOpen, onClose]);

  if (!isOpen) return null;

  return (
    <div
      className="modal-overlay"
      role="presentation"
      onClick={(e) => {
        if (e.target === e.currentTarget) onClose();
      }}
    >
      <div
        className={`modal-content modal-${size} ${className}`.trim()}
        style={{ maxWidth: resolvedMaxWidth }}
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
      >
        <div className="modal-header">
          <div>
            <h3
              id={titleId}
              style={{ fontSize: '1.15rem', fontWeight: 700, margin: 0, color: 'var(--text-primary)' }}
            >
              {title}
            </h3>
            {subtitle && (
              <p
                style={{
                  fontSize: '0.8rem',
                  color: 'var(--text-muted)',
                  marginTop: '0.25rem',
                  marginBottom: 0,
                  lineHeight: 1.4,
                }}
              >
                {subtitle}
              </p>
            )}
          </div>
          <IconButton
            icon={<X size={18} />}
            aria-label="Close modal"
            onClick={onClose}
            variant="ghost"
            size="sm"
          />
        </div>

        <div className="modal-body-container">
          {children}
        </div>

        {footer && (
          <div className="modal-footer-pinned">
            {footer}
          </div>
        )}
      </div>
    </div>
  );
}
