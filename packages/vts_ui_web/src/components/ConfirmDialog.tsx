import React, { useState } from 'react';
import { AlertTriangle, AlertCircle } from 'lucide-react';
import { Modal, ModalBody, ModalFooter } from './Modal';
import { Button } from './Button';

export interface ConfirmDialogProps {
  isOpen: boolean;
  onClose: () => void;
  onConfirm: () => void | Promise<void>;
  title: string;
  description?: React.ReactNode;
  confirmLabel?: string;
  cancelLabel?: string;
  variant?: 'danger' | 'warning' | 'primary';
  isLoading?: boolean;
  icon?: React.ReactNode;
  children?: React.ReactNode;
  confirmButtonId?: string;
}

export function ConfirmDialog({
  isOpen,
  onClose,
  onConfirm,
  title,
  description,
  confirmLabel = 'Confirm',
  cancelLabel = 'Cancel',
  variant = 'primary',
  isLoading = false,
  icon,
  children,
  confirmButtonId,
}: ConfirmDialogProps) {
  const [internalLoading, setInternalLoading] = useState(false);

  const busy = isLoading || internalLoading;

  const handleConfirm = async () => {
    if (busy) return;
    try {
      const res = onConfirm();
      if (res && typeof (res as Promise<void>).then === 'function') {
        setInternalLoading(true);
        await res;
      }
    } finally {
      setInternalLoading(false);
    }
  };

  const renderIcon = () => {
    if (icon) return icon;
    if (variant === 'danger') {
      return (
        <div
          style={{
            width: 36,
            height: 36,
            borderRadius: '50%',
            background: 'var(--accent-rose-light)',
            color: 'var(--accent-rose)',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            flexShrink: 0,
          }}
        >
          <AlertTriangle size={18} />
        </div>
      );
    }
    if (variant === 'warning') {
      return (
        <div
          style={{
            width: 36,
            height: 36,
            borderRadius: '50%',
            background: 'var(--accent-amber-light)',
            color: 'var(--accent-amber)',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            flexShrink: 0,
          }}
        >
          <AlertCircle size={18} />
        </div>
      );
    }
    return null;
  };

  const getConfirmButtonVariant = () => {
    if (variant === 'danger') return 'danger';
    return 'primary';
  };

  const defaultIcon = renderIcon();

  return (
    <Modal
      isOpen={isOpen}
      onClose={busy ? () => {} : onClose}
      title={title}
      size="sm"
    >
      <ModalBody>
        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.85rem' }}>
          {(defaultIcon || description) && (
            <div style={{ display: 'flex', alignItems: 'flex-start', gap: '0.75rem' }}>
              {defaultIcon}
              {description && (
                <div
                  style={{
                    fontSize: '0.875rem',
                    color: 'var(--text-secondary)',
                    lineHeight: 1.5,
                    flex: 1,
                  }}
                >
                  {description}
                </div>
              )}
            </div>
          )}

          {children}
        </div>
      </ModalBody>

      <ModalFooter>
        <div style={{ display: 'flex', justifyContent: 'flex-end', gap: '0.75rem', width: '100%' }}>
          <Button
            type="button"
            variant="secondary"
            onClick={onClose}
            disabled={busy}
          >
            {cancelLabel}
          </Button>
          <Button
            type="button"
            id={confirmButtonId}
            variant={getConfirmButtonVariant()}
            onClick={handleConfirm}
            loading={busy}
            disabled={busy}
            style={
              variant === 'warning'
                ? { background: 'var(--accent-amber)', borderColor: 'var(--accent-amber)', color: '#FFFFFF' }
                : undefined
            }
          >
            {confirmLabel}
          </Button>
        </div>
      </ModalFooter>
    </Modal>
  );
}
