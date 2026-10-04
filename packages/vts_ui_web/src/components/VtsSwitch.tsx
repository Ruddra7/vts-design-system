import React, { forwardRef, useId, useState } from 'react';

export interface VtsSwitchProps
  extends Omit<React.ButtonHTMLAttributes<HTMLButtonElement>, 'onChange'> {
  checked?: boolean;
  defaultChecked?: boolean;
  onChange?: (checked: boolean) => void;
  label?: React.ReactNode;
  description?: React.ReactNode;
  size?: 'sm' | 'md';
  containerClassName?: string;
  containerStyle?: React.CSSProperties;
}

export const VtsSwitch = forwardRef<HTMLButtonElement, VtsSwitchProps>(
  function VtsSwitch(
    {
      checked: controlledChecked,
      defaultChecked = false,
      onChange,
      disabled = false,
      label,
      description,
      size = 'md',
      id,
      className = '',
      containerClassName = '',
      containerStyle,
      onClick,
      onKeyDown,
      'aria-label': ariaLabelProp,
      'aria-labelledby': ariaLabelledByProp,
      'aria-describedby': ariaDescribedByProp,
      ...props
    },
    ref
  ) {
    const generatedId = useId();
    const switchId = id || (label || description ? generatedId : undefined);

    const isControlled = controlledChecked !== undefined;
    const [uncontrolledChecked, setUncontrolledChecked] = useState(Boolean(defaultChecked));
    const isChecked = isControlled ? Boolean(controlledChecked) : uncontrolledChecked;

    const handleToggle = () => {
      if (disabled) return;
      const nextChecked = !isChecked;
      if (!isControlled) {
        setUncontrolledChecked(nextChecked);
      }
      onChange?.(nextChecked);
    };

    const handleClick = (e: React.MouseEvent<HTMLButtonElement>) => {
      onClick?.(e);
      if (!e.defaultPrevented) {
        handleToggle();
      }
    };

    const handleKeyDown = (e: React.KeyboardEvent<HTMLButtonElement>) => {
      onKeyDown?.(e);
      if (e.key === ' ' || e.key === 'Enter') {
        e.preventDefault();
        handleToggle();
      }
    };

    const hasLabel = Boolean(label);
    const hasDescription = Boolean(description);

    const labelId = switchId && hasLabel ? `${switchId}-label` : undefined;
    const descId = switchId && hasDescription ? `${switchId}-desc` : undefined;

    const labelledBy = ariaLabelledByProp || (hasLabel && !ariaLabelProp ? labelId : undefined);

    const describedByIds = [
      hasDescription ? descId : null,
      ariaDescribedByProp || null,
    ]
      .filter(Boolean)
      .join(' ') || undefined;

    const sizeClass = size === 'sm' ? 'vts-switch--sm' : 'vts-switch--md';
    const switchClasses = `vts-switch ${sizeClass} ${className}`.trim();

    const switchButton = (
      <button
        {...props}
        ref={ref}
        type="button"
        role="switch"
        id={switchId}
        aria-checked={isChecked}
        aria-label={ariaLabelProp}
        aria-labelledby={labelledBy}
        aria-describedby={describedByIds}
        disabled={disabled}
        onClick={handleClick}
        onKeyDown={handleKeyDown}
        className={switchClasses}
      >
        <span className="vts-switch-thumb" aria-hidden="true" />
      </button>
    );

    if (!label && !description) {
      if (containerClassName || containerStyle) {
        return (
          <span className={containerClassName} style={containerStyle}>
            {switchButton}
          </span>
        );
      }
      return switchButton;
    }

    return (
      <div
        className={`vts-switch-wrapper ${disabled ? 'vts-switch-wrapper--disabled' : ''} ${containerClassName}`.trim()}
        style={containerStyle}
      >
        {switchButton}
        <div
          className="vts-switch-content"
          onClick={disabled ? undefined : handleToggle}
          style={{ cursor: disabled ? 'not-allowed' : 'pointer' }}
        >
          {label && (
            <label
              id={labelId}
              htmlFor={switchId}
              className="vts-switch-label"
              onClick={(e) => {
                e.preventDefault();
                handleToggle();
              }}
              style={{ cursor: disabled ? 'not-allowed' : 'pointer' }}
            >
              {label}
            </label>
          )}
          {hasDescription && (
            <span id={descId} className="vts-switch-description">
              {description}
            </span>
          )}
        </div>
      </div>
    );
  }
);

VtsSwitch.displayName = 'VtsSwitch';
