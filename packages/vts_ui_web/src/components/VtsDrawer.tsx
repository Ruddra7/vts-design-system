import React, { useEffect, useId } from 'react';
import { X } from 'lucide-react';

export interface VtsDrawerProps {
  isOpen: boolean;
  onClose: () => void;

  title?: React.ReactNode;
  eyebrow?: React.ReactNode;
  subtitle?: React.ReactNode;

  size?: 'sm' | 'md' | 'lg';

  footer?: React.ReactNode;

  children: React.ReactNode;

  'aria-label'?: string;

  className?: string;
  bodyClassName?: string;
  footerClassName?: string;
}

export function VtsDrawer({
  isOpen,
  onClose,
  title,
  eyebrow,
  subtitle,
  size = 'md',
  footer,
  children,
  'aria-label': ariaLabelProp,
  className = '',
  bodyClassName = '',
  footerClassName = '',
}: VtsDrawerProps) {
  const generatedTitleId = useId();
  const titleId = title ? generatedTitleId : undefined;

  // Escape key handler and body scroll locking
  useEffect(() => {
    if (!isOpen) return;

    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') {
        e.stopPropagation();
        onClose();
      }
    };

    document.addEventListener('keydown', handleKeyDown);
    const prevOverflow = document.body.style.overflow;
    document.body.style.overflow = 'hidden';

    return () => {
      document.removeEventListener('keydown', handleKeyDown);
      document.body.style.overflow = prevOverflow || '';
    };
  }, [isOpen, onClose]);

  if (!isOpen) return null;

  const handleBackdropClick = (e: React.MouseEvent<HTMLDivElement>) => {
    if (e.target === e.currentTarget) {
      onClose();
    }
  };

  const resolvedAriaLabel = ariaLabelProp;
  const resolvedAriaLabelledBy = !ariaLabelProp && title ? titleId : undefined;

  return (
    <div
      className="vts-drawer-overlay"
      role="presentation"
      onClick={handleBackdropClick}
    >
      <div
        role="dialog"
        aria-modal="true"
        aria-label={resolvedAriaLabel}
        aria-labelledby={resolvedAriaLabelledBy}
        className={`drawer-panel vts-drawer-panel vts-drawer-panel-${size} ${className}`.trim()}
        onClick={(e) => e.stopPropagation()}
      >
        {/* Drawer Header (Pinned) */}
        <div className="drawer-header vts-drawer-header">
          <div className="vts-drawer-header-content">
            {eyebrow && <div className="vts-drawer-eyebrow">{eyebrow}</div>}
            {title && (
              typeof title === 'string' ? (
                <h2 id={titleId} className="vts-drawer-title">{title}</h2>
              ) : (
                <div id={titleId} className="vts-drawer-title">{title}</div>
              )
            )}
            {subtitle && <div className="vts-drawer-subtitle">{subtitle}</div>}
          </div>
          <button
            type="button"
            className="btn-icon btn-icon-ghost btn-icon-sm vts-drawer-close-btn"
            onClick={onClose}
            aria-label="Close drawer"
          >
            <X size={18} />
          </button>
        </div>

        {/* Drawer Body (Scrollable) */}
        <div className={`drawer-body-scroll vts-drawer-body ${bodyClassName}`.trim()}>
          {children}
        </div>

        {/* Drawer Footer (Pinned) */}
        {footer && (
          <div className={`drawer-footer-pinned vts-drawer-footer ${footerClassName}`.trim()}>
            {footer}
          </div>
        )}
      </div>
    </div>
  );
}
