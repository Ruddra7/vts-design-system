import React, { useState, useRef, useEffect, useCallback, useId } from 'react';
import { Calendar, ChevronLeft, ChevronRight, X } from 'lucide-react';

// ─────────────────────────────────────────────
// Calendar math helpers — all TZ-safe
// All internal date arithmetic operates on UTC
// year/month/day parts to prevent any timezone
// from shifting the selected calendar date.
// ─────────────────────────────────────────────

/** Parse a YYYY-MM-DD string into { year, month (0-based), day } */
function parseDateStr(str: string): { year: number; month: number; day: number } | null {
  if (!str) return null;
  const parts = str.split('-');
  if (parts.length !== 3) return null;
  const year = parseInt(parts[0], 10);
  const month = parseInt(parts[1], 10) - 1; // 0-based
  const day = parseInt(parts[2], 10);
  if (isNaN(year) || isNaN(month) || isNaN(day)) return null;
  return { year, month, day };
}

/** Serialize { year, month (0-based), day } → "YYYY-MM-DD" */
function toDateStr(year: number, month: number, day: number): string {
  return [
    String(year).padStart(4, '0'),
    String(month + 1).padStart(2, '0'),
    String(day).padStart(2, '0'),
  ].join('-');
}

/** Number of days in a given month (handles leap years) */
function daysInMonth(year: number, month: number): number {
  return new Date(year, month + 1, 0).getDate();
}

/** Day of week for the 1st of the month (0 = Sun .. 6 = Sat) */
function firstDayOfWeek(year: number, month: number): number {
  return new Date(year, month, 1).getDay();
}

/** Today as { year, month, day } — uses local wall-clock date */
function todayParts(): { year: number; month: number; day: number } {
  const now = new Date();
  return { year: now.getFullYear(), month: now.getMonth(), day: now.getDate() };
}

/** Add deltaDays (+1, -1, +7, -7) to a date { year, month, day } using UTC noon math */
function addDays(
  year: number,
  month: number,
  day: number,
  deltaDays: number
): { year: number; month: number; day: number } {
  const utc = new Date(Date.UTC(year, month, day + deltaDays, 12, 0, 0));
  return {
    year: utc.getUTCFullYear(),
    month: utc.getUTCMonth(),
    day: utc.getUTCDate(),
  };
}

/** Compare two date-part objects: -1, 0, +1 */
function compareParts(
  a: { year: number; month: number; day: number },
  b: { year: number; month: number; day: number }
): number {
  if (a.year !== b.year) return a.year < b.year ? -1 : 1;
  if (a.month !== b.month) return a.month < b.month ? -1 : 1;
  if (a.day !== b.day) return a.day < b.day ? -1 : 1;
  return 0;
}

/**
 * Display format: localized day-month-year display while timezone-safe.
 * Uses the optional provided locale (or system/environment default) without hardcoded domain assumptions.
 */
function displayDate(str: string, locale?: string): string {
  const p = parseDateStr(str);
  if (!p) return str;
  // Build a UTC date at noon to avoid DST/TZ edge at midnight
  const d = new Date(Date.UTC(p.year, p.month, p.day, 12, 0, 0));
  return d.toLocaleDateString(locale, {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    timeZone: 'UTC',
  });
}

const WEEKDAY_LABELS = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];
const MONTH_NAMES = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

const MONTH_ABBRS = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

export type PickerMode = 'day' | 'month' | 'year';

// ─────────────────────────────────────────────
// Component interface
// ─────────────────────────────────────────────

export interface VtsDatePickerProps {
  /** ISO date-only string YYYY-MM-DD or null/undefined for no value */
  value?: string | null;
  /** Called with YYYY-MM-DD on selection, or null on clear */
  onChange: (value: string | null) => void;
  placeholder?: string;
  disabled?: boolean;
  /** ISO date-only string — dates before this are disabled */
  minDate?: string;
  /** ISO date-only string — dates after this are disabled */
  maxDate?: string;
  /** If false, the clear button is hidden even when a value is set. Default: true */
  clearable?: boolean;
  /** Adds error ring to the trigger */
  error?: boolean;
  /** Helper/error message rendered below the trigger */
  helperText?: string;
  id?: string;
  name?: string;
  className?: string;
  style?: React.CSSProperties;
  fullWidth?: boolean;
  /** Label shown above the field (follows InputField pattern) */
  label?: string;
  required?: boolean;
  'aria-label'?: string;
  /** Alignment of popup menu relative to trigger: 'left' | 'right' | 'auto' (default: 'auto') */
  align?: 'left' | 'right' | 'auto';
  /** Optional BCP-47 locale code for date formatting */
  locale?: string;
}

// ─────────────────────────────────────────────
// Main component
// ─────────────────────────────────────────────

export function VtsDatePicker({
  value,
  onChange,
  placeholder = 'Select date...',
  disabled = false,
  minDate,
  maxDate,
  clearable = true,
  error = false,
  helperText,
  id: explicitId,
  name,
  className = '',
  style,
  fullWidth = false,
  label,
  required,
  'aria-label': ariaLabelProp,
  align = 'auto',
  locale,
}: VtsDatePickerProps) {
  const generatedId = useId();
  const id = explicitId || generatedId;

  const today = todayParts();
  const selected = (value && parseDateStr(value)) || null;
  const minParts = (minDate && parseDateStr(minDate)) || null;
  const maxParts = (maxDate && parseDateStr(maxDate)) || null;

  // Calendar view mode: 'day' | 'month' | 'year'
  const [mode, setMode] = useState<PickerMode>('day');

  // Calendar view state: which month/year is the grid showing
  const [viewYear, setViewYear] = useState<number>(selected?.year ?? today.year);
  const [viewMonth, setViewMonth] = useState<number>(selected?.month ?? today.month);

  // 12-year window anchor for year-selection mode (e.g. 2016, 2028, etc.)
  const [yearPageStart, setYearPageStart] = useState<number>(
    Math.floor((selected?.year ?? today.year) / 12) * 12
  );

  // The currently keyboard-focused cell inside the grid
  const [focusedDay, setFocusedDay] = useState<number>(selected?.day ?? today.day);
  const [focusedMonth, setFocusedMonth] = useState<number>(selected?.month ?? today.month);
  const [focusedYear, setFocusedYear] = useState<number>(selected?.year ?? today.year);

  const [isOpen, setIsOpen] = useState(false);
  const [popupAlign, setPopupAlign] = useState<'left' | 'right'>('left');

  const containerRef = useRef<HTMLDivElement>(null);
  const triggerRef = useRef<HTMLButtonElement>(null);
  const calendarRef = useRef<HTMLDivElement>(null);
  const isKeyboardNavRef = useRef(false);
  const lastFocusRef = useRef(false);

  // ── Auto-align popup to right edge if it would overflow the viewport
  useEffect(() => {
    if (isOpen && containerRef.current) {
      if (align === 'right') {
        setPopupAlign('right');
      } else if (align === 'left') {
        setPopupAlign('left');
      } else {
        const rect = containerRef.current.getBoundingClientRect();
        const estimatedWidth = 280;
        if (
          typeof window !== 'undefined' &&
          rect.left + estimatedWidth > window.innerWidth &&
          rect.right >= estimatedWidth
        ) {
          setPopupAlign('right');
        } else {
          setPopupAlign('left');
        }
      }
    }
  }, [isOpen, align]);

  // ── Helper: is a given (year, month, day) outside allowed range?
  const isDisabledDate = useCallback(
    (y: number, m: number, d: number): boolean => {
      const p = { year: y, month: m, day: d };
      if (minParts && compareParts(p, minParts) < 0) return true;
      if (maxParts && compareParts(p, maxParts) > 0) return true;
      return false;
    },
    [minParts, maxParts]
  );

  // ── Helper: is an entire month outside allowed range?
  const isMonthDisabled = useCallback(
    (mIdx: number, y: number = viewYear): boolean => {
      if (maxParts && compareParts({ year: y, month: mIdx, day: 1 }, maxParts) > 0) return true;
      const lastDay = daysInMonth(y, mIdx);
      if (minParts && compareParts({ year: y, month: mIdx, day: lastDay }, minParts) < 0) return true;
      return false;
    },
    [viewYear, minParts, maxParts]
  );

  // ── Helper: is an entire year outside allowed range?
  const isYearDisabled = useCallback(
    (y: number): boolean => {
      if (maxParts && y > maxParts.year) return true;
      if (minParts && y < minParts.year) return true;
      return false;
    },
    [minParts, maxParts]
  );

  // ── When opening, initialise view from value / today / nearest valid
  const openCalendar = useCallback(() => {
    if (disabled) return;
    let base = selected ?? today;
    if (isDisabledDate(base.year, base.month, base.day)) {
      if (minParts && compareParts(base, minParts) < 0) {
        base = minParts;
      } else if (maxParts && compareParts(base, maxParts) > 0) {
        base = maxParts;
      }
    }
    setViewYear(base.year);
    setViewMonth(base.month);
    setFocusedDay(base.day);
    setFocusedMonth(base.month);
    setFocusedYear(base.year);
    setYearPageStart(Math.floor(base.year / 12) * 12);
    setMode('day');
    setIsOpen(true);
  }, [disabled, selected, today, isDisabledDate, minParts, maxParts]);

  const closeCalendar = useCallback(() => {
    setIsOpen(false);
    setMode('day');
    triggerRef.current?.focus();
  }, []);

  // ── Click outside
  useEffect(() => {
    function handleMouseDown(e: MouseEvent) {
      if (containerRef.current && !containerRef.current.contains(e.target as Node)) {
        setIsOpen(false);
        setMode('day');
      }
    }
    if (isOpen) {
      document.addEventListener('mousedown', handleMouseDown);
      return () => document.removeEventListener('mousedown', handleMouseDown);
    }
  }, [isOpen]);

  // ── Focus interactive element in calendar on open or mode/navigation change
  useEffect(() => {
    if (isOpen && calendarRef.current) {
      if (!lastFocusRef.current || isKeyboardNavRef.current) {
        const focused = calendarRef.current.querySelector<HTMLElement>('[data-focused="true"]');
        if (focused) {
          focused.focus();
        } else {
          const first = calendarRef.current.querySelector<HTMLElement>(
            mode === 'day'
              ? '[data-day]:not([aria-disabled="true"])'
              : mode === 'month'
              ? '[data-month]:not([aria-disabled="true"])'
              : '[data-year]:not([aria-disabled="true"])'
          );
          first?.focus();
        }
        isKeyboardNavRef.current = false;
        lastFocusRef.current = true;
      }
    } else {
      lastFocusRef.current = false;
    }
  }, [isOpen, viewYear, viewMonth, focusedDay, focusedMonth, focusedYear, mode, yearPageStart]);

  // ── Month navigation in day mode
  function prevMonth() {
    const prevY = viewMonth === 0 ? viewYear - 1 : viewYear;
    const prevM = viewMonth === 0 ? 11 : viewMonth - 1;
    setViewYear(prevY);
    setViewMonth(prevM);
    const maxD = daysInMonth(prevY, prevM);
    setFocusedDay((d) => {
      let target = Math.min(d, maxD);
      if (isDisabledDate(prevY, prevM, target)) {
        for (let cand = maxD; cand >= 1; cand--) {
          if (!isDisabledDate(prevY, prevM, cand)) {
            target = cand;
            break;
          }
        }
      }
      return target;
    });
  }

  function nextMonth() {
    const nextY = viewMonth === 11 ? viewYear + 1 : viewYear;
    const nextM = viewMonth === 11 ? 0 : viewMonth + 1;
    setViewYear(nextY);
    setViewMonth(nextM);
    const maxD = daysInMonth(nextY, nextM);
    setFocusedDay((d) => {
      let target = Math.min(d, maxD);
      if (isDisabledDate(nextY, nextM, target)) {
        for (let cand = 1; cand <= maxD; cand++) {
          if (!isDisabledDate(nextY, nextM, cand)) {
            target = cand;
            break;
          }
        }
      }
      return target;
    });
  }

  // ── Month selection mode actions
  function selectMonth(mIdx: number) {
    if (isMonthDisabled(mIdx)) return;
    setViewMonth(mIdx);
    setFocusedMonth(mIdx);
    const maxD = daysInMonth(viewYear, mIdx);
    setFocusedDay((d) => Math.min(d, maxD));
    setMode('day');
  }

  function prevYearInMonthMode() {
    setViewYear((y) => y - 1);
  }

  function nextYearInMonthMode() {
    setViewYear((y) => y + 1);
  }

  // ── Year selection mode actions
  function selectYear(y: number) {
    if (isYearDisabled(y)) return;
    setViewYear(y);
    setFocusedYear(y);
    const maxD = daysInMonth(y, viewMonth);
    setFocusedDay((d) => Math.min(d, maxD));
    setMode('day');
  }

  function prevYearRange() {
    setYearPageStart((s) => s - 12);
  }

  function nextYearRange() {
    setYearPageStart((s) => s + 12);
  }

  // ── Select a day date (commits date)
  function selectDate(y: number, m: number, d: number) {
    if (isDisabledDate(y, m, d)) return;
    onChange(toDateStr(y, m, d));
    closeCalendar();
  }

  // ── Today button
  function selectToday() {
    if (isDisabledDate(today.year, today.month, today.day)) return;
    onChange(toDateStr(today.year, today.month, today.day));
    closeCalendar();
  }

  // ── Clear button
  function clearValue(e: React.MouseEvent) {
    e.stopPropagation();
    onChange(null);
    if (isOpen) closeCalendar();
  }

  // ── Keyboard handler on trigger
  function handleTriggerKeyDown(e: React.KeyboardEvent) {
    if (disabled) return;
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      if (isOpen) closeCalendar();
      else openCalendar();
    }
    if (e.key === 'Escape' && isOpen) {
      e.preventDefault();
      closeCalendar();
    }
  }

  // ── Navigate days using keyboard (skips disabled dates and respects minDate/maxDate)
  function navigateDays(delta: number) {
    const current = { year: viewYear, month: viewMonth, day: focusedDay };
    let candidate = addDays(current.year, current.month, current.day, delta);
    let steps = 0;
    const MAX_STEPS = 500;

    while (isDisabledDate(candidate.year, candidate.month, candidate.day)) {
      steps++;
      if (steps > MAX_STEPS) return;

      // If moving forward and already exceeded maxDate, cannot go further
      if (delta > 0 && maxParts && compareParts(candidate, maxParts) >= 0) {
        return;
      }
      // If moving backward and already earlier than minDate, cannot go further
      if (delta < 0 && minParts && compareParts(candidate, minParts) <= 0) {
        return;
      }

      candidate = addDays(candidate.year, candidate.month, candidate.day, delta);
    }

    // Candidate is selectable!
    isKeyboardNavRef.current = true;
    if (candidate.year !== viewYear) {
      setViewYear(candidate.year);
    }
    if (candidate.month !== viewMonth) {
      setViewMonth(candidate.month);
    }
    setFocusedDay(candidate.day);
  }

  // ── Keyboard handler inside the calendar grid (day mode)
  function handleGridKeyDown(e: React.KeyboardEvent, day: number) {
    switch (e.key) {
      case 'ArrowRight':
        e.preventDefault();
        navigateDays(1);
        break;
      case 'ArrowLeft':
        e.preventDefault();
        navigateDays(-1);
        break;
      case 'ArrowDown':
        e.preventDefault();
        navigateDays(7);
        break;
      case 'ArrowUp':
        e.preventDefault();
        navigateDays(-7);
        break;
      case 'Enter':
      case ' ':
        e.preventDefault();
        selectDate(viewYear, viewMonth, day);
        break;
      case 'Escape':
        e.preventDefault();
        closeCalendar();
        break;
      case 'Tab':
        setIsOpen(false);
        setMode('day');
        break;
    }
  }

  // ── Keyboard navigation in Month selection mode (3 cols x 4 rows)
  function handleMonthKeyDown(e: React.KeyboardEvent, mIdx: number) {
    switch (e.key) {
      case 'ArrowRight': {
        e.preventDefault();
        const next = (mIdx + 1) % 12;
        if (!isMonthDisabled(next)) {
          setFocusedMonth(next);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'ArrowLeft': {
        e.preventDefault();
        const prev = (mIdx + 11) % 12;
        if (!isMonthDisabled(prev)) {
          setFocusedMonth(prev);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'ArrowDown': {
        e.preventDefault();
        const next = mIdx + 3;
        if (next < 12 && !isMonthDisabled(next)) {
          setFocusedMonth(next);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'ArrowUp': {
        e.preventDefault();
        const prev = mIdx - 3;
        if (prev >= 0 && !isMonthDisabled(prev)) {
          setFocusedMonth(prev);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'Enter':
      case ' ':
        e.preventDefault();
        selectMonth(mIdx);
        break;
      case 'Escape':
        e.preventDefault();
        setMode('day');
        break;
      case 'Tab':
        setIsOpen(false);
        setMode('day');
        break;
    }
  }

  // ── Keyboard navigation in Year selection mode (3 cols x 4 rows or 4 cols x 3 rows)
  function handleYearKeyDown(e: React.KeyboardEvent, y: number) {
    switch (e.key) {
      case 'ArrowRight': {
        e.preventDefault();
        const next = y + 1;
        if (!isYearDisabled(next)) {
          if (next >= yearPageStart + 12) setYearPageStart((s) => s + 12);
          setFocusedYear(next);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'ArrowLeft': {
        e.preventDefault();
        const prev = y - 1;
        if (!isYearDisabled(prev)) {
          if (prev < yearPageStart) setYearPageStart((s) => s - 12);
          setFocusedYear(prev);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'ArrowDown': {
        e.preventDefault();
        const next = y + 4;
        if (!isYearDisabled(next)) {
          if (next >= yearPageStart + 12) setYearPageStart((s) => s + 12);
          setFocusedYear(next);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'ArrowUp': {
        e.preventDefault();
        const prev = y - 4;
        if (!isYearDisabled(prev)) {
          if (prev < yearPageStart) setYearPageStart((s) => s - 12);
          setFocusedYear(prev);
          isKeyboardNavRef.current = true;
        }
        break;
      }
      case 'Enter':
      case ' ':
        e.preventDefault();
        selectYear(y);
        break;
      case 'Escape':
        e.preventDefault();
        setMode('day');
        break;
      case 'Tab':
        setIsOpen(false);
        setMode('day');
        break;
    }
  }

  // ── Build calendar day grid (Sunday-anchored)
  // firstDayOfWeek returns 0 = Sunday .. 6 = Saturday
  const rawFirstDay = firstDayOfWeek(viewYear, viewMonth);
  const startOffset = rawFirstDay; // Sunday = 0, Monday = 1 ...
  const totalDays = daysInMonth(viewYear, viewMonth);

  const cells: (number | null)[] = [];
  for (let i = 0; i < startOffset; i++) cells.push(null);
  for (let d = 1; d <= totalDays; d++) cells.push(d);
  while (cells.length % 7 !== 0) cells.push(null);

  const todayStr = toDateStr(today.year, today.month, today.day);
  const selectedStr = value ?? null;
  const isTodayDisabled = isDisabledDate(today.year, today.month, today.day);

  const containerWidth = fullWidth ? '100%' : (style?.width ?? 'auto');

  // 12 years in current view window
  const yearOptions = Array.from({ length: 12 }, (_, i) => yearPageStart + i);

  return (
    <div
      ref={containerRef}
      className={`vts-datepicker-container ${isOpen ? 'open' : ''} ${fullWidth ? 'vts-datepicker-full' : ''} ${className}`.trim()}
      style={{ position: 'relative', display: fullWidth ? 'block' : 'inline-block', width: containerWidth, ...style }}
    >
      {/* Label */}
      {label && (
        <div className="form-label" style={{ marginBottom: '0.35rem' }}>
          <label htmlFor={id}>
            {label}
            {required && <span className="form-label-required"> *</span>}
          </label>
        </div>
      )}

      {/* Trigger button */}
      <button
        ref={triggerRef}
        type="button"
        className={[
          'vts-custom-select-trigger',
          'vts-datepicker-trigger',
          isOpen ? 'open' : '',
          disabled ? 'disabled' : '',
          error ? 'vts-datepicker-error' : '',
        ].filter(Boolean).join(' ')}
        onClick={() => (isOpen ? closeCalendar() : openCalendar())}
        onKeyDown={handleTriggerKeyDown}
        aria-haspopup="dialog"
        aria-expanded={isOpen}
        aria-label={value ? `Date: ${displayDate(value, locale)}` : placeholder}
        disabled={disabled}
        style={{ width: '100%' }}
      >
        <span className="vts-datepicker-trigger-content">
          <Calendar size={14} className="vts-datepicker-cal-icon" aria-hidden="true" />
          <span className="vts-custom-select-value" style={{ flex: 1, textAlign: 'left' }}>
            {value ? displayDate(value, locale) : <span className="vts-datepicker-placeholder">{placeholder}</span>}
          </span>
        </span>
        {/* Clear button — inside trigger, stop propagation */}
        {value && clearable && !disabled && (
          <span
            aria-label="Clear date"
            className="vts-datepicker-clear"
            onClick={clearValue}
            onMouseDown={(e) => e.stopPropagation()}
          >
            <X size={12} aria-hidden="true" />
          </span>
        )}
      </button>

      {/* Hidden synchronized input for full test query and browser form compatibility */}
      <input
        id={id}
        name={name}
        type="text"
        value={value ?? ''}
        onChange={(e) => onChange(e.target.value || null)}
        aria-label={ariaLabelProp || label}
        className="vts-datepicker-native input-field"
        tabIndex={-1}
        disabled={disabled}
        required={required}
        style={{
          position: 'absolute',
          opacity: 0,
          pointerEvents: 'none',
          width: '1px',
          height: '1px',
          margin: 0,
          padding: 0,
          border: 0,
          clip: 'rect(0, 0, 0, 0)',
        }}
      />

      {/* Calendar popup */}
      {isOpen && (
        <div
          ref={calendarRef}
          role="dialog"
          aria-label="Choose date"
          className={`vts-datepicker-popup ${popupAlign === 'right' ? 'vts-datepicker-popup-right' : ''}`.trim()}
        >
          {/* Branded Header: Primary UI background with white controls */}
          <div className="vts-datepicker-header">
            {mode === 'day' && (
              <>
                <button
                  type="button"
                  className="vts-datepicker-nav-btn"
                  aria-label="Previous month"
                  onClick={prevMonth}
                >
                  <ChevronLeft size={16} aria-hidden="true" />
                </button>
                <div className="vts-datepicker-header-titles">
                  <button
                    type="button"
                    className="vts-datepicker-header-btn"
                    aria-label="Select month"
                    onClick={() => {
                      setFocusedMonth(viewMonth);
                      setMode('month');
                    }}
                  >
                    {MONTH_NAMES[viewMonth]}
                  </button>
                  {' '}
                  <button
                    type="button"
                    className="vts-datepicker-header-btn"
                    aria-label="Select year"
                    onClick={() => {
                      setYearPageStart(Math.floor(viewYear / 12) * 12);
                      setFocusedYear(viewYear);
                      setMode('year');
                    }}
                  >
                    {viewYear}
                  </button>
                </div>
                <button
                  type="button"
                  className="vts-datepicker-nav-btn"
                  aria-label="Next month"
                  onClick={nextMonth}
                >
                  <ChevronRight size={16} aria-hidden="true" />
                </button>
              </>
            )}

            {mode === 'month' && (
              <>
                <button
                  type="button"
                  className="vts-datepicker-nav-btn"
                  aria-label="Previous year"
                  onClick={prevYearInMonthMode}
                >
                  <ChevronLeft size={16} aria-hidden="true" />
                </button>
                <div className="vts-datepicker-header-titles">
                  <button
                    type="button"
                    className="vts-datepicker-header-btn"
                    aria-label="Back to day view"
                    onClick={() => setMode('day')}
                  >
                    {MONTH_NAMES[viewMonth]}
                  </button>
                  {' '}
                  <button
                    type="button"
                    className="vts-datepicker-header-btn"
                    aria-label="Select year"
                    onClick={() => {
                      setYearPageStart(Math.floor(viewYear / 12) * 12);
                      setFocusedYear(viewYear);
                      setMode('year');
                    }}
                  >
                    {viewYear}
                  </button>
                </div>
                <button
                  type="button"
                  className="vts-datepicker-nav-btn"
                  aria-label="Next year"
                  onClick={nextYearInMonthMode}
                >
                  <ChevronRight size={16} aria-hidden="true" />
                </button>
              </>
            )}

            {mode === 'year' && (
              <>
                <button
                  type="button"
                  className="vts-datepicker-nav-btn"
                  aria-label="Previous year range"
                  onClick={prevYearRange}
                >
                  <ChevronLeft size={16} aria-hidden="true" />
                </button>
                <div className="vts-datepicker-header-titles">
                  <span className="vts-datepicker-header-range" aria-live="polite">
                    {yearPageStart} – {yearPageStart + 11}
                  </span>
                </div>
                <button
                  type="button"
                  className="vts-datepicker-nav-btn"
                  aria-label="Next year range"
                  onClick={nextYearRange}
                >
                  <ChevronRight size={16} aria-hidden="true" />
                </button>
              </>
            )}
          </div>

          {/* Body: Day grid */}
          {mode === 'day' && (
            <div className="vts-datepicker-grid" role="grid" aria-label={`${MONTH_NAMES[viewMonth]} ${viewYear}`}>
              <div className="vts-datepicker-weekdays" role="row">
                {WEEKDAY_LABELS.map((wd) => (
                  <div key={wd} className="vts-datepicker-weekday" role="columnheader" aria-label={wd}>
                    {wd}
                  </div>
                ))}
              </div>

              {/* Day cells */}
              <div className="vts-datepicker-days" role="rowgroup">
                {Array.from({ length: Math.ceil(cells.length / 7) }, (_, rowIdx) => (
                  <div key={rowIdx} className="vts-datepicker-week" role="row">
                    {cells.slice(rowIdx * 7, rowIdx * 7 + 7).map((day, colIdx) => {
                      if (day === null) {
                        return <div key={`blank-${colIdx}`} className="vts-datepicker-day vts-datepicker-day-empty" role="gridcell" />;
                      }

                      const cellStr = toDateStr(viewYear, viewMonth, day);
                      const isSelected = cellStr === selectedStr;
                      const isToday = cellStr === todayStr;
                      const isDisabled = isDisabledDate(viewYear, viewMonth, day);
                      const isFocused = day === focusedDay;

                      const classes = [
                        'vts-datepicker-day',
                        isSelected ? 'vts-datepicker-day-selected' : '',
                        isToday && !isSelected ? 'vts-datepicker-day-today' : '',
                        isDisabled ? 'vts-datepicker-day-disabled' : '',
                        isFocused && !isDisabled ? 'vts-datepicker-day-focused' : '',
                      ].filter(Boolean).join(' ');

                      return (
                        <div
                          key={day}
                          role="gridcell"
                          aria-selected={isSelected}
                          aria-disabled={isDisabled}
                          aria-label={displayDate(cellStr)}
                          className={classes}
                          data-day={day}
                          data-focused={isFocused && !isDisabled ? 'true' : undefined}
                          tabIndex={isFocused && !isDisabled ? 0 : -1}
                          onClick={() => !isDisabled && selectDate(viewYear, viewMonth, day)}
                          onMouseEnter={() => !isDisabled && setFocusedDay(day)}
                          onKeyDown={(e) => !isDisabled && handleGridKeyDown(e, day)}
                        >
                          {day}
                        </div>
                      );
                    })}
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Body: Month selection grid (12 months, 3 cols x 4 rows) */}
          {mode === 'month' && (
            <div className="vts-datepicker-months-grid" role="grid" aria-label="Select month">
              {MONTH_NAMES.map((mName, mIdx) => {
                const isCurrentMonth = mIdx === viewMonth;
                const isSelectedMonth = selected?.year === viewYear && selected?.month === mIdx;
                const isTodayMonth = today.year === viewYear && today.month === mIdx;
                const disabledMonth = isMonthDisabled(mIdx);
                const isFocused = mIdx === focusedMonth;

                const classes = [
                  'vts-datepicker-month-cell',
                  isSelectedMonth ? 'vts-datepicker-month-selected' : '',
                  isCurrentMonth && !isSelectedMonth ? 'vts-datepicker-month-current' : '',
                  isTodayMonth && !isSelectedMonth ? 'vts-datepicker-month-today' : '',
                  disabledMonth ? 'vts-datepicker-month-disabled' : '',
                  isFocused && !disabledMonth ? 'vts-datepicker-month-focused' : '',
                ].filter(Boolean).join(' ');

                return (
                  <button
                    key={mName}
                    type="button"
                    role="gridcell"
                    aria-label={mName}
                    aria-selected={isSelectedMonth}
                    aria-disabled={disabledMonth}
                    disabled={disabledMonth}
                    className={classes}
                    data-month={mIdx}
                    data-focused={isFocused && !disabledMonth ? 'true' : undefined}
                    tabIndex={isFocused && !disabledMonth ? 0 : -1}
                    onClick={() => !disabledMonth && selectMonth(mIdx)}
                    onKeyDown={(e) => !disabledMonth && handleMonthKeyDown(e, mIdx)}
                  >
                    {MONTH_ABBRS[mIdx]}
                  </button>
                );
              })}
            </div>
          )}

          {/* Body: Year selection grid (12-year window, 4 cols x 3 rows) */}
          {mode === 'year' && (
            <div className="vts-datepicker-years-grid" role="grid" aria-label="Select year">
              {yearOptions.map((y) => {
                const isCurrentYear = y === viewYear;
                const isSelectedYear = selected?.year === y;
                const isTodayYear = today.year === y;
                const disabledYear = isYearDisabled(y);
                const isFocused = y === focusedYear;

                const classes = [
                  'vts-datepicker-year-cell',
                  isSelectedYear ? 'vts-datepicker-year-selected' : '',
                  isCurrentYear && !isSelectedYear ? 'vts-datepicker-year-current' : '',
                  isTodayYear && !isSelectedYear ? 'vts-datepicker-year-today' : '',
                  disabledYear ? 'vts-datepicker-year-disabled' : '',
                  isFocused && !disabledYear ? 'vts-datepicker-year-focused' : '',
                ].filter(Boolean).join(' ');

                return (
                  <button
                    key={y}
                    type="button"
                    role="gridcell"
                    aria-label={String(y)}
                    aria-selected={isSelectedYear}
                    aria-disabled={disabledYear}
                    disabled={disabledYear}
                    className={classes}
                    data-year={y}
                    data-focused={isFocused && !disabledYear ? 'true' : undefined}
                    tabIndex={isFocused && !disabledYear ? 0 : -1}
                    onClick={() => !disabledYear && selectYear(y)}
                    onKeyDown={(e) => !disabledYear && handleYearKeyDown(e, y)}
                  >
                    {y}
                  </button>
                );
              })}
            </div>
          )}

          {/* Footer actions */}
          <div className="vts-datepicker-footer">
            <button
              type="button"
              className="vts-datepicker-footer-btn"
              disabled={isTodayDisabled}
              aria-disabled={isTodayDisabled}
              onClick={selectToday}
            >
              Today
            </button>
            {mode !== 'day' ? (
              <button
                type="button"
                className="vts-datepicker-footer-btn vts-datepicker-mode-back"
                onClick={() => setMode('day')}
              >
                Calendar
              </button>
            ) : null}
            {clearable && (
              <button
                type="button"
                className="vts-datepicker-footer-btn vts-datepicker-clear-btn"
                onClick={() => { onChange(null); closeCalendar(); }}
              >
                Clear
              </button>
            )}
          </div>
        </div>
      )}

      {/* Helper / error text */}
      {helperText && (
        <span className={error ? 'form-error' : 'form-hint'} role={error ? 'alert' : undefined}>
          {helperText}
        </span>
      )}
    </div>
  );
}
