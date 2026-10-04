import React, { forwardRef, useId } from 'react';

export interface VtsInputProps extends Omit<React.InputHTMLAttributes<HTMLInputElement>, 'prefix'> {
  label?: string;
  error?: string;
  hint?: string;
  prefix?: React.ReactNode;
  suffix?: React.ReactNode;
  labelRight?: React.ReactNode;
  containerClassName?: string;
  containerStyle?: React.CSSProperties;
  isCurrency?: boolean;
}

export const VtsInput = forwardRef<HTMLInputElement, VtsInputProps>(function VtsInput(
  {
    label,
    error,
    hint,
    prefix,
    suffix,
    labelRight,
    id,
    className = '',
    containerClassName = '',
    containerStyle,
    required,
    isCurrency = false,
    disabled,
    readOnly,
    ...props
  },
  ref
) {
  const generatedId = useId();
  const inputId = id || generatedId;

  const hasError = Boolean(error);
  const hasHint = Boolean(hint && !hasError);

  const errorId = `${inputId}-error`;
  const hintId = `${inputId}-hint`;

  const ariaDescribedBy = hasError ? errorId : hasHint ? hintId : undefined;
  const hasAdornment = Boolean(prefix || suffix);

  return (
    <div className={`form-group ${containerClassName}`.trim()} style={containerStyle}>
      {(label || labelRight) && (
        <div className="form-label">
          {label && (
            <label htmlFor={inputId}>
              {label}
              {required && <> <span className="form-label-required">*</span></>}
            </label>
          )}
          {labelRight && <div>{labelRight}</div>}
        </div>
      )}

      <div
        className={hasAdornment ? 'currency-input-wrapper' : undefined}
        style={hasAdornment ? { position: 'relative', width: '100%' } : undefined}
      >
        {prefix && (
          <span className="currency-prefix" aria-hidden="true">
            {prefix}
          </span>
        )}

        <input
          ref={ref}
          id={inputId}
          required={required}
          disabled={disabled}
          readOnly={readOnly}
          aria-invalid={hasError ? 'true' : undefined}
          aria-describedby={ariaDescribedBy}
          className={`input-field ${isCurrency ? 'currency-input' : ''} ${hasError ? 'input-error' : ''} ${className}`.trim()}
          {...props}
        />

        {suffix && (
          <span
            style={{
              position: 'absolute',
              right: '0.85rem',
              top: '50%',
              transform: 'translateY(-50%)',
              color: 'var(--text-muted)',
              fontSize: '0.8125rem',
              pointerEvents: 'none',
            }}
          >
            {suffix}
          </span>
        )}
      </div>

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
