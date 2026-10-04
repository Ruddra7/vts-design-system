import React from 'react';

export interface VtsFilterBarProps {
  search?: React.ReactNode;
  filters?: React.ReactNode;
  actions?: React.ReactNode;
  activeCount?: number;
  onReset?: () => void;
  resetLabel?: string;
  advancedFilters?: React.ReactNode;
  advancedOpen?: boolean;
  onAdvancedToggle?: (open: boolean) => void;
  className?: string;
  style?: React.CSSProperties;
}

export function VtsFilterBar({
  search,
  filters,
  actions,
  activeCount = 0,
  onReset,
  resetLabel = 'Reset filters',
  advancedFilters,
  advancedOpen = false,
  onAdvancedToggle: _onAdvancedToggle,
  className = '',
  style,
}: VtsFilterBarProps) {
  const hasActiveFilters = activeCount > 0;

  return (
    <section aria-label="Filters" className={`vts-filter-bar ${className}`.trim()} style={style}>
      <div className="vts-filter-bar-main">
        {search && <div className="vts-filter-bar-search">{search}</div>}

        {(filters || actions || onReset) && (
          <div className="vts-filter-bar-controls">
            {filters && <div className="vts-filter-bar-filters">{filters}</div>}

            {onReset && hasActiveFilters && (
              <button
                type="button"
                onClick={onReset}
                className="vts-filter-bar-reset"
                aria-label={resetLabel}
              >
                {resetLabel}
              </button>
            )}

            {actions && <div className="vts-filter-bar-actions">{actions}</div>}
          </div>
        )}
      </div>

      {advancedFilters && advancedOpen && (
        <div className="vts-filter-bar-advanced" role="region" aria-label="Advanced filters">
          {advancedFilters}
        </div>
      )}
    </section>
  );
}
