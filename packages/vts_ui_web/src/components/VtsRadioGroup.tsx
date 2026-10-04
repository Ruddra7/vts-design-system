import React, { createContext, useId } from 'react';

export interface RadioGroupContextValue {
  name?: string;
  disabled?: boolean;
}

export const RadioGroupContext = createContext<RadioGroupContextValue>({});

export interface VtsRadioGroupProps {
  name?: string;
  label?: React.ReactNode;
  children: React.ReactNode;
  orientation?: 'vertical' | 'horizontal';
  disabled?: boolean;
  error?: React.ReactNode;
  className?: string;
  style?: React.CSSProperties;
}

export function VtsRadioGroup({
  name,
  label,
  children,
  orientation = 'vertical',
  disabled = false,
  error,
  className = '',
  style,
}: VtsRadioGroupProps) {
  const generatedId = useId();
  const errorId = `${generatedId}-error`;
  const hasError = Boolean(error);

  const orientationClass = orientation === 'horizontal' ? 'vts-radio-group--horizontal' : 'vts-radio-group--vertical';

  return (
    <RadioGroupContext.Provider value={{ name, disabled }}>
      <fieldset
        disabled={disabled}
        aria-invalid={hasError ? true : undefined}
        aria-describedby={hasError ? errorId : undefined}
        className={`vts-radio-group ${orientationClass} ${className}`.trim()}
        style={style}
      >
        {label && <legend className="vts-radio-group-legend">{label}</legend>}
        <div className="vts-radio-group-options">{children}</div>
        {hasError && (
          <div id={errorId} className="vts-radio-group-error">
            {error}
          </div>
        )}
      </fieldset>
    </RadioGroupContext.Provider>
  );
}
