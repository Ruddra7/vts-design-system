import React, { useId, useRef } from 'react';
import { Search, X } from 'lucide-react';

export interface VtsSearchInputProps
  extends Omit<React.InputHTMLAttributes<HTMLInputElement>, 'onChange' | 'size'> {
  value: string;
  onChange: (value: string) => void;
  onClear?: () => void;
  clearable?: boolean;
  size?: 'sm' | 'md';
  fullWidth?: boolean;
  label?: string;
  error?: string;
  wrapperClassName?: string;
  wrapperStyle?: React.CSSProperties;
}

export const VtsSearchInput = React.forwardRef<HTMLInputElement, VtsSearchInputProps>(
  (
    {
      value,
      onChange,
      onClear,
      clearable = true,
      size = 'md',
      fullWidth = false,
      label,
      error,
      id: explicitId,
      placeholder = 'Search...',
      disabled = false,
      className = '',
      style,
      wrapperClassName = '',
      wrapperStyle,
      'aria-label': ariaLabelProp,
      ...props
    },
    forwardedRef
  ) => {
    const generatedId = useId();
    const id = explicitId || generatedId;
    const internalInputRef = useRef<HTMLInputElement>(null);

    // Merge forwardedRef with internalInputRef so we can focus on clear
    const setRefs = (node: HTMLInputElement | null) => {
      (internalInputRef as React.MutableRefObject<HTMLInputElement | null>).current = node;
      if (typeof forwardedRef === 'function') {
        forwardedRef(node);
      } else if (forwardedRef) {
        (forwardedRef as React.MutableRefObject<HTMLInputElement | null>).current = node;
      }
    };

    const handleClear = (e: React.MouseEvent) => {
      e.preventDefault();
      e.stopPropagation();
      if (onClear) {
        onClear();
      } else {
        onChange('');
      }
      internalInputRef.current?.focus();
    };

    const isSmall = size === 'sm';
    const showClear = clearable && Boolean(value) && !disabled;
    const resolvedAriaLabel = ariaLabelProp || (label ? undefined : placeholder);

    const inputElement = (
      <div
        className={`vts-search-wrapper ${isSmall ? 'vts-search-wrapper-sm' : ''} ${wrapperClassName}`.trim()}
        style={{
          width: fullWidth ? '100%' : undefined,
          ...wrapperStyle,
        }}
      >
        <span className="vts-search-icon" aria-hidden="true">
          <Search size={isSmall ? 14 : 16} />
        </span>

        <input
          ref={setRefs}
          id={id}
          type="text"
          role="searchbox"
          value={value}
          onChange={(e) => onChange(e.target.value)}
          placeholder={placeholder}
          disabled={disabled}
          aria-invalid={error ? 'true' : undefined}
          aria-label={resolvedAriaLabel}
          className={`input-field vts-search-input ${isSmall ? 'vts-search-input-sm' : ''} ${
            showClear ? 'has-clear' : ''
          } ${error ? 'input-error' : ''} ${className}`.trim()}
          style={style}
          {...props}
        />

        {showClear && (
          <button
            type="button"
            className="vts-search-clear-btn"
            aria-label="Clear search"
            onClick={handleClear}
            tabIndex={0}
          >
            <X size={isSmall ? 13 : 15} aria-hidden="true" />
          </button>
        )}
      </div>
    );

    if (label || error) {
      return (
        <div className="form-group" style={{ width: fullWidth ? '100%' : undefined }}>
          {label && (
            <label htmlFor={id} className="form-label">
              {label}
            </label>
          )}
          {inputElement}
          {error && (
            <span className="form-error" role="alert">
              {error}
            </span>
          )}
        </div>
      );
    }

    return inputElement;
  }
);

VtsSearchInput.displayName = 'VtsSearchInput';
