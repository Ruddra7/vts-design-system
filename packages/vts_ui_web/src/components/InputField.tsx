import React, { forwardRef } from 'react';
import { VtsInput, type VtsInputProps } from './VtsInput';
import { VtsTextarea, type VtsTextareaProps } from './VtsTextarea';

export interface InputFieldProps extends VtsInputProps {}

export const InputField = forwardRef<HTMLInputElement, InputFieldProps>(function InputField(
  { prefix, isCurrency, ...props },
  ref
) {
  return <VtsInput ref={ref} prefix={prefix} isCurrency={isCurrency} {...props} />;
});

export interface TextareaFieldProps extends VtsTextareaProps {}

export const TextareaField = forwardRef<HTMLTextAreaElement, TextareaFieldProps>(function TextareaField(
  props,
  ref
) {
  return <VtsTextarea ref={ref} {...props} />;
});

export interface SelectFieldProps extends React.SelectHTMLAttributes<HTMLSelectElement> {
  label?: string;
  error?: string;
  hint?: string;
  labelRight?: React.ReactNode;
  containerClassName?: string;
  children: React.ReactNode;
}

export function SelectField({
  label,
  error,
  hint,
  labelRight,
  id,
  className = '',
  containerClassName = '',
  required,
  children,
  ...props
}: SelectFieldProps) {
  const selectId = id || (label ? label.toLowerCase().replace(/[^a-z0-9]+/g, '-') : undefined);

  return (
    <div className={`form-group ${containerClassName}`.trim()}>
      {(label || labelRight) && (
        <div className="form-label">
          {label && (
            <label htmlFor={selectId}>
              {label}
              {required && <> <span className="form-label-required">*</span></>}
            </label>
          )}
          {labelRight && <div>{labelRight}</div>}
        </div>
      )}
      <select
        id={selectId}
        required={required}
        aria-invalid={!!error}
        className={`input-field ${error ? 'input-error' : ''} ${className}`.trim()}
        {...props}
      >
        {children}
      </select>
      {hint && !error && <span className="form-hint">{hint}</span>}
      {error && <span className="form-error" role="alert">{error}</span>}
    </div>
  );
}
