import React, { useState, useRef, useEffect, useId } from 'react';
import { ChevronDown, Check } from 'lucide-react';

export interface SelectOption {
  value: string;
  label: string;
  disabled?: boolean;
}

export interface CustomSelectProps {
  id?: string;
  name?: string;
  value: string;
  onChange: (value: string) => void;
  options: SelectOption[];
  placeholder?: string;
  disabled?: boolean;
  ariaLabel?: string;
  'aria-label'?: string;
  className?: string;
  style?: React.CSSProperties;
  width?: string | number;
  fullWidth?: boolean;
  required?: boolean;
  size?: 'sm' | 'md';
}

export function CustomSelect({
  id: explicitId,
  name,
  value,
  onChange,
  options,
  placeholder = 'Select option...',
  disabled = false,
  ariaLabel: camelAriaLabel,
  'aria-label': kebabAriaLabel,
  className = '',
  style,
  width,
  fullWidth = false,
  required = false,
  size = 'md',
}: CustomSelectProps) {
  const ariaLabel = camelAriaLabel || kebabAriaLabel;
  const generatedId = useId();
  const id = explicitId || generatedId;
  const [isOpen, setIsOpen] = useState(false);
  const containerRef = useRef<HTMLDivElement>(null);
  const triggerRef = useRef<HTMLButtonElement>(null);
  const listboxRef = useRef<HTMLUListElement>(null);

  const selectedOption = options.find((opt) => opt.value === value);
  const selectedIndex = options.findIndex((opt) => opt.value === value);
  const [highlightedIndex, setHighlightedIndex] = useState(selectedIndex >= 0 ? selectedIndex : 0);

  // Sync highlightedIndex when value changes or menu opens
  useEffect(() => {
    if (selectedIndex >= 0) {
      setHighlightedIndex(selectedIndex);
    }
  }, [value, selectedIndex, isOpen]);

  // Click outside listener
  useEffect(() => {
    function handleClickOutside(event: MouseEvent) {
      if (containerRef.current && !containerRef.current.contains(event.target as Node)) {
        setIsOpen(false);
      }
    }
    if (isOpen) {
      document.addEventListener('mousedown', handleClickOutside);
      return () => document.removeEventListener('mousedown', handleClickOutside);
    }
  }, [isOpen]);

  // Keyboard navigation
  const handleKeyDown = (e: React.KeyboardEvent) => {
    if (disabled) return;

    switch (e.key) {
      case 'Enter':
      case ' ':
        e.preventDefault();
        if (isOpen) {
          const opt = options[highlightedIndex];
          if (opt && !opt.disabled) {
            onChange(opt.value);
            setIsOpen(false);
          }
        } else {
          setIsOpen(true);
        }
        break;

      case 'ArrowDown':
        e.preventDefault();
        if (!isOpen) {
          setIsOpen(true);
        } else {
          setHighlightedIndex((prev) => {
            const next = prev + 1;
            return next < options.length ? next : prev;
          });
        }
        break;

      case 'ArrowUp':
        e.preventDefault();
        if (!isOpen) {
          setIsOpen(true);
        } else {
          setHighlightedIndex((prev) => {
            const next = prev - 1;
            return next >= 0 ? next : prev;
          });
        }
        break;

      case 'Escape':
        if (isOpen) {
          e.preventDefault();
          setIsOpen(false);
          triggerRef.current?.focus();
        }
        break;

      case 'Tab':
        if (isOpen) {
          setIsOpen(false);
        }
        break;

      default:
        // Type-ahead character search
        if (e.key.length === 1 && !e.ctrlKey && !e.metaKey && !e.altKey && e.key !== ' ') {
          const char = e.key.toLowerCase();
          const startIndex = (highlightedIndex + 1) % options.length;
          let matchIndex = -1;
          for (let i = 0; i < options.length; i++) {
            const idx = (startIndex + i) % options.length;
            const opt = options[idx];
            if (!opt.disabled && opt.label.trim().toLowerCase().startsWith(char)) {
              matchIndex = idx;
            }
          }
          if (matchIndex !== -1) {
            setHighlightedIndex(matchIndex);
            if (!isOpen) {
              onChange(options[matchIndex].value);
            }
          }
        }
        break;
    }
  };

  // Keep highlighted item visible in scrollable menu
  useEffect(() => {
    if (isOpen && listboxRef.current) {
      const item = listboxRef.current.children[highlightedIndex] as HTMLElement;
      if (item && typeof item.scrollIntoView === 'function') {
        item.scrollIntoView({ block: 'nearest' });
      }
    }
  }, [highlightedIndex, isOpen]);

  const handleSelect = (optionValue: string) => {
    onChange(optionValue);
    setIsOpen(false);
    triggerRef.current?.focus();
  };

  return (
    <div
      ref={containerRef}
      className={`vts-custom-select-container ${fullWidth ? 'vts-custom-select-full' : ''} ${className}`.trim()}
      style={{
        position: 'relative',
        display: fullWidth ? 'block' : 'inline-block',
        width: fullWidth ? '100%' : (width || (style?.width ? style.width : 'auto')),
        ...style,
      }}
    >
      {/* Visual Custom Dropdown Trigger */}
      <button
        ref={triggerRef}
        type="button"
        className={`vts-custom-select-trigger vts-custom-select-${size} ${isOpen ? 'open' : ''} ${
          disabled ? 'disabled' : ''
        }`}
        onClick={() => !disabled && setIsOpen(!isOpen)}
        onKeyDown={handleKeyDown}
        aria-haspopup="listbox"
        aria-expanded={isOpen}
        disabled={disabled}
      >
        <span className="vts-custom-select-value">
          {selectedOption ? selectedOption.label : placeholder}
        </span>
        <ChevronDown
          size={14}
          className={`vts-custom-select-chevron ${isOpen ? 'rotated' : ''}`}
          aria-hidden="true"
        />
      </button>

      {/* Dropdown Menu */}
      {isOpen && (
        <ul
          ref={listboxRef}
          className="vts-custom-select-menu"
          role="listbox"
          tabIndex={-1}
          aria-label={ariaLabel}
        >
          {options.map((opt, idx) => {
            const isSelected = opt.value === value;
            const isHighlighted = idx === highlightedIndex;

            return (
              <li
                key={opt.value}
                role="option"
                aria-selected={isSelected}
                className={`vts-custom-select-option ${isSelected ? 'selected' : ''} ${
                  isHighlighted ? 'highlighted' : ''
                } ${opt.disabled ? 'disabled' : ''}`}
                onClick={() => !opt.disabled && handleSelect(opt.value)}
                onMouseEnter={() => setHighlightedIndex(idx)}
              >
                <span>{opt.label}</span>
                {isSelected && (
                  <Check size={14} className="vts-custom-select-check" aria-hidden="true" />
                )}
              </li>
            );
          })}
        </ul>
      )}

      {/* Hidden synchronized select for full test query and browser form compatibility */}
      <select
        id={id}
        name={name}
        value={value}
        onChange={(e) => onChange(e.target.value)}
        aria-label={ariaLabel}
        className="vts-custom-select-native input-field"
        tabIndex={-1}
        disabled={disabled}
        required={required}
      >
        {options.map((opt) => (
          <option
            key={opt.value}
            value={opt.value}
            label={opt.label}
            disabled={opt.disabled}
          >
            {opt.value === value ? undefined : opt.label}
          </option>
        ))}
      </select>
    </div>
  );
}
