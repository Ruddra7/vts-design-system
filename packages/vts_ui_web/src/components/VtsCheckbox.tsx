import React, { forwardRef, useEffect, useId, useRef } from 'react';

export interface VtsCheckboxProps
  extends Omit<React.InputHTMLAttributes<HTMLInputElement>, 'type' | 'size'> {
  label?: React.ReactNode;
  description?: React.ReactNode;
  error?: React.ReactNode;
  indeterminate?: boolean;
  size?: 'sm' | 'md';
  containerClassName?: string;
  containerStyle?: React.CSSProperties;
}

export const VtsCheckbox = forwardRef<HTMLInputElement, VtsCheckboxProps>(
  function VtsCheckbox(
    {
      label,
      description,
      error,
      indeterminate = false,
      size = 'md',
      id,
      checked,
      defaultChecked,
      disabled,
      required,
      className = '',
      containerClassName = '',
      containerStyle,
      style,
      onChange,
      'aria-describedby': ariaDescribedByProp,
      ...props
    },
    ref
  ) {
    const generatedId = useId();
    const inputId = id || (label || description || error ? generatedId : undefined);
    const internalRef = useRef<HTMLInputElement | null>(null);

    // Synchronize DOM indeterminate property whenever it changes
    useEffect(() => {
      if (internalRef.current) {
        internalRef.current.indeterminate = Boolean(indeterminate);
      }
    }, [indeterminate]);

    const handleRef = (node: HTMLInputElement | null) => {
      internalRef.current = node;
      if (node) {
        node.indeterminate = Boolean(indeterminate);
      }
      if (typeof ref === 'function') {
        ref(node);
      } else if (ref) {
        (ref as React.MutableRefObject<HTMLInputElement | null>).current = node;
      }
    };

    const hasError = Boolean(error);
    const hasDescription = Boolean(description);

    const errorId = inputId ? `${inputId}-error` : undefined;
    const descId = inputId ? `${inputId}-desc` : undefined;

    const describedByIds = [
      hasError ? errorId : null,
      hasDescription ? descId : null,
      ariaDescribedByProp || null,
    ]
      .filter(Boolean)
      .join(' ') || undefined;

    const ariaChecked = indeterminate
      ? 'mixed'
      : checked !== undefined
      ? checked
      : undefined;

    const sizeClass = size === 'sm' ? 'vts-checkbox--sm' : '';
    const errorClass = hasError ? 'vts-checkbox--error' : '';
    const inputClasses = `vts-checkbox ${sizeClass} ${errorClass} ${className}`.trim();

    const inputElement = (
      <input
        {...props}
        ref={handleRef}
        type="checkbox"
        id={inputId}
        checked={checked}
        defaultChecked={defaultChecked}
        disabled={disabled}
        required={required}
        aria-checked={ariaChecked}
        aria-describedby={describedByIds}
        aria-invalid={hasError ? true : undefined}
        className={inputClasses}
        style={style}
        onChange={onChange}
      />
    );

    // If no label, description, or error, return the input directly or within container
    if (!label && !description && !error) {
      if (containerClassName || containerStyle) {
        return (
          <span className={containerClassName} style={containerStyle}>
            {inputElement}
          </span>
        );
      }
      return inputElement;
    }

    return (
      <label
        htmlFor={inputId}
        className={`vts-checkbox-wrapper ${disabled ? 'vts-checkbox-wrapper--disabled' : ''} ${containerClassName}`.trim()}
        style={containerStyle}
      >
        <span className="vts-checkbox-control">{inputElement}</span>
        <span className="vts-checkbox-content">
          {label && (
            <span className="vts-checkbox-label">
              {label}
              {required && <span className="vts-checkbox-required">*</span>}
            </span>
          )}
          {hasDescription && (
            <span id={descId} className="vts-checkbox-description">
              {description}
            </span>
          )}
          {hasError && (
            <span id={errorId} className="vts-checkbox-error">
              {error}
            </span>
          )}
        </span>
      </label>
    );
  }
);

VtsCheckbox.displayName = 'VtsCheckbox';
