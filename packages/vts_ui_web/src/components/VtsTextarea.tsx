import React, { forwardRef, useId } from 'react';

export interface VtsTextareaProps extends React.TextareaHTMLAttributes<HTMLTextAreaElement> {
  label?: string;
  error?: string;
  hint?: string;
  labelRight?: React.ReactNode;
  containerClassName?: string;
  containerStyle?: React.CSSProperties;
}

export const VtsTextarea = forwardRef<HTMLTextAreaElement, VtsTextareaProps>(function VtsTextarea(
  {
    label,
    error,
    hint,
    labelRight,
    id,
    className = '',
    containerClassName = '',
    containerStyle,
    required,
    disabled,
    readOnly,
    rows = 3,
    ...props
  },
  ref
) {
  const generatedId = useId();
  const textareaId = id || generatedId;

  const hasError = Boolean(error);
  const hasHint = Boolean(hint && !hasError);

  const errorId = `${textareaId}-error`;
  const hintId = `${textareaId}-hint`;

  const ariaDescribedBy = hasError ? errorId : hasHint ? hintId : undefined;

  return (
    <div className={`form-group ${containerClassName}`.trim()} style={containerStyle}>
      {(label || labelRight) && (
        <div className="form-label">
          {label && (
            <label htmlFor={textareaId}>
              {label}
              {required && <> <span className="form-label-required">*</span></>}
            </label>
          )}
          {labelRight && <div>{labelRight}</div>}
        </div>
      )}

      <textarea
        ref={ref}
        id={textareaId}
        rows={rows}
        required={required}
        disabled={disabled}
        readOnly={readOnly}
        aria-invalid={hasError ? 'true' : undefined}
        aria-describedby={ariaDescribedBy}
        className={`input-field ${hasError ? 'input-error' : ''} ${className}`.trim()}
        {...props}
      />

      {hasHint && (
        <span id={hintId} className="form-hint">
          {hint}
        </span>
      )}
      {hasError && (
        <span id={errorId} className="form-error" role="alert">
          {error}
        </span>
      )}
    </div>
  );
});
