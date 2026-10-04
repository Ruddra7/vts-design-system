import React from 'react';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import { IconButton } from './IconButton';

export interface VtsPaginationProps extends React.HTMLAttributes<HTMLElement> {
  currentPage: number;
  onPageChange: (newPage: number) => void;

  /**
   * Optional total page count.
   * When supplied, the component operates in known-total mode.
   */
  totalPages?: number;

  /**
   * Used when total page count is unknown.
   * Determines whether Next is available.
   */
  hasNextPage?: boolean;

  /**
   * Disables both controls, typically while loading.
   */
  disabled?: boolean;

  /**
   * Optional summary/context rendered alongside the controls.
   */
  summary?: React.ReactNode;

  /**
   * Optional accessible label for the navigation landmark.
   * Default: "Pagination"
   */
  'aria-label'?: string;

  /**
   * Visual density.
   */
  density?: 'normal' | 'compact';

  /**
   * Optional flag to apply table footer divider styling when rendered directly beneath a table.
   */
  isTableFooter?: boolean;
}

export const VtsPagination = React.forwardRef<HTMLElement, VtsPaginationProps>(
  (
    {
      currentPage,
      onPageChange,
      totalPages,
      hasNextPage,
      disabled = false,
      summary,
      'aria-label': ariaLabel = 'Pagination',
      density = 'normal',
      isTableFooter = false,
      className = '',
      ...props
    },
    ref
  ) => {
    // 1-based page indexing with defensive lower bound
    const safeCurrentPage = Math.max(1, currentPage);

    // Calculate disabled states
    const isPrevDisabled = disabled || safeCurrentPage <= 1;

    const isNextDisabled =
      disabled ||
      (totalPages !== undefined
        ? safeCurrentPage >= totalPages
        : hasNextPage !== true);

    const handlePrevious = () => {
      if (isPrevDisabled) return;
      const targetPage = safeCurrentPage - 1;
      if (targetPage >= 1) {
        onPageChange(targetPage);
      }
    };

    const handleNext = () => {
      if (isNextDisabled) return;
      const targetPage = safeCurrentPage + 1;
      if (totalPages !== undefined && targetPage > totalPages) return;
      onPageChange(targetPage);
    };

    const densityClass = density === 'compact' ? 'vts-pagination--compact' : '';
    const footerClass = isTableFooter ? 'vts-pagination--table-footer' : '';
    const centeredClass = !summary ? 'vts-pagination--centered' : '';

    const classes = [
      'vts-pagination',
      densityClass,
      footerClass,
      centeredClass,
      className,
    ]
      .filter(Boolean)
      .join(' ');

    const iconSize = density === 'compact' ? 14 : 16;
    const buttonSize = 'sm';

    return (
      <nav
        ref={ref}
        className={classes}
        aria-label={ariaLabel}
        {...props}
      >
        {summary && <div className="vts-pagination-summary">{summary}</div>}

        <div className="vts-pagination-controls">
          <IconButton
            icon={<ChevronLeft size={iconSize} />}
            aria-label="Previous page"
            tooltip="Previous page"
            variant="primary"
            size={buttonSize}
            disabled={isPrevDisabled}
            onClick={handlePrevious}
          />

          <span className="vts-pagination-status">
            Page <strong>{safeCurrentPage}</strong>
            {totalPages !== undefined && (
              <>
                {' '}of <strong>{totalPages}</strong>
              </>
            )}
          </span>

          <IconButton
            icon={<ChevronRight size={iconSize} />}
            aria-label="Next page"
            tooltip="Next page"
            variant="primary"
            size={buttonSize}
            disabled={isNextDisabled}
            onClick={handleNext}
          />
        </div>
      </nav>
    );
  }
);

VtsPagination.displayName = 'VtsPagination';
