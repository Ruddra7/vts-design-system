import React, { useRef } from 'react';

export interface VtsTabItem<T extends string = string> {
  id: T;
  label: React.ReactNode;
  icon?: React.ReactNode;
  count?: number | string;
  disabled?: boolean;
}

export interface VtsTabsProps<T extends string = string> {
  items: VtsTabItem<T>[];
  value: T;
  onChange: (id: T) => void;
  variant?: 'pill' | 'underline';
  ariaLabel?: string;
  className?: string;
  style?: React.CSSProperties;
}

export function VtsTabs<T extends string = string>({
  items,
  value,
  onChange,
  variant = 'pill',
  ariaLabel = 'Navigation tabs',
  className = '',
  style,
}: VtsTabsProps<T>) {
  const tabRefs = useRef<Map<T, HTMLButtonElement>>(new Map());

  const enabledItems = items.filter((item) => !item.disabled);

  const handleKeyDown = (e: React.KeyboardEvent<HTMLButtonElement>, currentId: T) => {
    if (['ArrowRight', 'ArrowLeft', 'ArrowDown', 'ArrowUp', 'Home', 'End'].includes(e.key)) {
      e.preventDefault();

      const currentIndex = enabledItems.findIndex((item) => item.id === currentId);
      if (currentIndex === -1) return;

      let targetItem: VtsTabItem<T> | undefined;

      switch (e.key) {
        case 'ArrowRight':
        case 'ArrowDown':
          targetItem = enabledItems[(currentIndex + 1) % enabledItems.length];
          break;
        case 'ArrowLeft':
        case 'ArrowUp':
          targetItem = enabledItems[(currentIndex - 1 + enabledItems.length) % enabledItems.length];
          break;
        case 'Home':
          targetItem = enabledItems[0];
          break;
        case 'End':
          targetItem = enabledItems[enabledItems.length - 1];
          break;
      }

      if (targetItem && targetItem.id !== currentId) {
        onChange(targetItem.id);
        const el = tabRefs.current.get(targetItem.id);
        el?.focus();
      }
    }
  };

  const containerClasses = `vts-tabs vts-tabs--${variant} ${className}`.trim();

  return (
    <div role="tablist" aria-label={ariaLabel} className={containerClasses} style={style}>
      {items.map((item) => {
        const isActive = value === item.id;
        const buttonClasses = [
          'vts-tab-btn',
          variant === 'underline' ? 'vts-tab-btn--underline' : '',
          isActive ? 'active' : '',
        ]
          .filter(Boolean)
          .join(' ');

        return (
          <button
            key={item.id}
            ref={(el) => {
              if (el) {
                tabRefs.current.set(item.id, el);
              } else {
                tabRefs.current.delete(item.id);
              }
            }}
            type="button"
            role="tab"
            id={`vts-tab-${item.id}`}
            aria-selected={isActive}
            tabIndex={isActive ? 0 : -1}
            disabled={item.disabled}
            onClick={() => {
              if (!item.disabled && !isActive) {
                onChange(item.id);
              }
            }}
            onKeyDown={(e) => handleKeyDown(e, item.id)}
            className={buttonClasses}
          >
            {item.icon && <span className="vts-tab-icon">{item.icon}</span>}
            <span className="vts-tab-label">{item.label}</span>
            {item.count !== undefined && item.count !== null && (
              <span className="vts-tab-badge">{item.count}</span>
            )}
          </button>
        );
      })}
    </div>
  );
}
