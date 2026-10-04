import React, { forwardRef, useContext, useId } from 'react';
import { RadioGroupContext } from './VtsRadioGroup';

export interface VtsRadioProps
  extends Omit<React.InputHTMLAttributes<HTMLInputElement>, 'type' | 'size'> {
  label?: React.ReactNode;
  description?: React.ReactNode;
  size?: 'sm' | 'md';
  containerClassName?: string;
  containerStyle?: React.CSSProperties;
}

export const VtsRadio = forwardRef<HTMLInputElement, VtsRadioProps>(
  function VtsRadio(
    {
      label,
      description,
      size = 'md',
      id,
      name: directName,
      checked,
      defaultChecked,
      disabled: directDisabled,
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
    const group = useContext(RadioGroupContext);
    const radioName = directName ?? group.name;
    const isRadioDisabled = directDisabled !== undefined ? directDisabled : (group.disabled ?? false);

    const generatedId = useId();
    const inputId = id || (label || description ? generatedId : undefined);

    const hasDescription = Boolean(description);
    const descId = inputId ? `${inputId}-desc` : undefined;

    const describedByIds = [
      hasDescription ? descId : null,
      ariaDescribedByProp || null,
    ]
      .filter(Boolean)
      .join(' ') || undefined;

    const sizeClass = size === 'sm' ? 'vts-radio--sm' : '';
    const inputClasses = `vts-radio ${sizeClass} ${className}`.trim();

    const inputElement = (
      <input
        {...props}
        ref={ref}
        type="radio"
        id={inputId}
        name={radioName}
        checked={checked}
        defaultChecked={defaultChecked}
        disabled={isRadioDisabled}
        required={required}
        aria-describedby={describedByIds}
        className={inputClasses}
        style={style}
        onChange={onChange}
      />
    );

    if (!label && !description) {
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
        className={`vts-radio-wrapper ${isRadioDisabled ? 'vts-radio-wrapper--disabled' : ''} ${containerClassName}`.trim()}
        style={containerStyle}
      >
        <span className="vts-radio-control">{inputElement}</span>
        <span className="vts-radio-content">
          {label && (
            <span className="vts-radio-label">
              {label}
              {required && <span className="vts-radio-required">*</span>}
            </span>
          )}
          {hasDescription && (
            <span id={descId} className="vts-radio-description">
              {description}
            </span>
          )}
        </span>
      </label>
    );
  }
);

VtsRadio.displayName = 'VtsRadio';
