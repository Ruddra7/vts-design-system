import React, { useId, useRef, useState } from 'react';
import { Upload, CheckCircle2, AlertCircle, Trash2, RefreshCw, Loader2 } from 'lucide-react';

export type VtsFileUploadStatus = 'idle' | 'uploading' | 'attached' | 'error';

export interface VtsAttachedFile {
  name: string;
  size?: number;
  url?: string;
}

export interface VtsFileUploadProps {
  onFileSelect: (file: File) => void;
  status?: VtsFileUploadStatus;
  attachedFile?: VtsAttachedFile | null;
  error?: React.ReactNode;
  onRemove?: () => void;
  onRetry?: () => void;
  accept?: string;
  maxSizeBytes?: number;
  label?: React.ReactNode;
  hint?: React.ReactNode;
  uploadingText?: React.ReactNode;
  variant?: 'compact' | 'dropzone';
  disabled?: boolean;
  id?: string;
  className?: string;
  style?: React.CSSProperties;
}

export function VtsFileUpload({
  onFileSelect,
  status = 'idle',
  attachedFile,
  error,
  onRemove,
  onRetry,
  accept,
  maxSizeBytes: _maxSizeBytes,
  label = 'Choose File',
  hint,
  uploadingText,
  variant = 'compact',
  disabled = false,
  id,
  className = '',
  style,
}: VtsFileUploadProps) {
  const generatedId = useId();
  const inputRef = useRef<HTMLInputElement | null>(null);
  const [isDragOver, setIsDragOver] = useState(false);
  const dragCounter = useRef(0);

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (file) {
      onFileSelect(file);
    }
    // Reset value so selecting the same file again triggers onChange
    if (inputRef.current) {
      inputRef.current.value = '';
    }
  };

  const handleDragEnter = (e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
    dragCounter.current += 1;
    if (e.dataTransfer.items && e.dataTransfer.items.length > 0) {
      setIsDragOver(true);
    }
  };

  const handleDragLeave = (e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
    dragCounter.current -= 1;
    if (dragCounter.current === 0) {
      setIsDragOver(false);
    }
  };

  const handleDragOver = (e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
  };

  const handleDrop = (e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
    setIsDragOver(false);
    dragCounter.current = 0;

    if (disabled || status === 'uploading') return;

    const file = e.dataTransfer.files?.[0];
    if (file) {
      onFileSelect(file);
    }
  };

  const formatFileSize = (bytes?: number) => {
    if (!bytes || isNaN(bytes)) return '';
    return `${Math.round(bytes / 1024)} KB`;
  };

  const containerClasses = [
    'vts-file-upload',
    `vts-file-upload--${variant}`,
    `vts-file-upload--${status}`,
    isDragOver ? 'vts-file-upload--dragover' : '',
    disabled ? 'vts-file-upload--disabled' : '',
    className,
  ]
    .filter(Boolean)
    .join(' ');

  return (
    <div
      className={containerClasses}
      style={style}
      onDragEnter={variant === 'dropzone' ? handleDragEnter : undefined}
      onDragLeave={variant === 'dropzone' ? handleDragLeave : undefined}
      onDragOver={variant === 'dropzone' ? handleDragOver : undefined}
      onDrop={variant === 'dropzone' ? handleDrop : undefined}
    >
      <input
        ref={inputRef}
        type="file"
        id={id || generatedId}
        accept={accept}
        disabled={disabled || status === 'uploading'}
        onChange={handleInputChange}
        style={{ display: 'none' }}
        aria-label={typeof label === 'string' ? label : 'File upload input'}
      />

      {status === 'idle' && (
        <div className="vts-file-upload-idle">
          <div className="vts-file-upload-trigger-row">
            <button
              type="button"
              disabled={disabled}
              onClick={() => inputRef.current?.click()}
              className="vts-file-upload-trigger-btn"
            >
              <Upload size={14} aria-hidden="true" />
              <span>{label}</span>
            </button>
            {hint && <span className="vts-file-upload-hint">{hint}</span>}
          </div>
        </div>
      )}

      {status === 'uploading' && (
        <div className="vts-file-upload-uploading" role="status" aria-live="polite">
          <Loader2 size={16} className="animate-spin" aria-hidden="true" />
          <span className="vts-file-upload-status-text">
            {uploadingText || `Uploading ${attachedFile?.name ? `"${attachedFile.name}"` : 'file'}...`}
          </span>
        </div>
      )}

      {status === 'attached' && attachedFile && (
        <div className="vts-file-upload-attached" role="status" aria-live="polite">
          <div className="vts-file-upload-file-info">
            <CheckCircle2 size={16} className="vts-file-upload-check-icon" aria-hidden="true" />
            <div className="vts-file-upload-file-details">
              <span className="vts-file-upload-file-name">{attachedFile.name}</span>
              <span className="vts-file-upload-file-meta">
                {attachedFile.size ? `${formatFileSize(attachedFile.size)} · ` : ''}Attached
              </span>
            </div>
          </div>
          {onRemove && (
            <button
              type="button"
              onClick={onRemove}
              disabled={disabled}
              className="vts-file-upload-remove-btn"
              aria-label={`Remove file ${attachedFile.name}`}
            >
              <Trash2 size={14} aria-hidden="true" />
              <span>Remove</span>
            </button>
          )}
        </div>
      )}

      {status === 'error' && (
        <div className="vts-file-upload-error" role="status" aria-live="polite">
          <div className="vts-file-upload-error-header">
            <AlertCircle size={16} className="vts-file-upload-error-icon" aria-hidden="true" />
            <span className="vts-file-upload-error-message">
              {error || 'File upload failed. Please try again.'}
            </span>
          </div>
          <div className="vts-file-upload-error-actions">
            {onRetry && (
              <button
                type="button"
                onClick={onRetry}
                disabled={disabled}
                className="vts-file-upload-retry-btn"
              >
                <RefreshCw size={13} aria-hidden="true" />
                <span>Retry</span>
              </button>
            )}
            {onRemove && (
              <button
                type="button"
                onClick={onRemove}
                disabled={disabled}
                className="vts-file-upload-change-btn"
              >
                Change File
              </button>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
