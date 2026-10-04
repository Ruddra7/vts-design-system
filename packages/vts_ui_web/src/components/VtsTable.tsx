import React from 'react';

export interface VtsTableContainerProps extends React.HTMLAttributes<HTMLDivElement> {
  children: React.ReactNode;
  className?: string;
}

export interface VtsTableProps extends React.TableHTMLAttributes<HTMLTableElement> {
  density?: 'normal' | 'compact';
  caption?: string;
  children: React.ReactNode;
  className?: string;
}

export interface VtsTableHeaderProps extends React.HTMLAttributes<HTMLTableSectionElement> {
  children: React.ReactNode;
  className?: string;
}

export interface VtsTableBodyProps extends React.HTMLAttributes<HTMLTableSectionElement> {
  children: React.ReactNode;
  className?: string;
}

export interface VtsTableRowProps extends React.HTMLAttributes<HTMLTableRowElement> {
  isInteractive?: boolean;
  isSelected?: boolean;
  children: React.ReactNode;
  className?: string;
}

export interface VtsTableHeadProps extends React.ThHTMLAttributes<HTMLTableCellElement> {
  align?: 'left' | 'center' | 'right';
  children?: React.ReactNode;
  className?: string;
}

export interface VtsTableCellProps extends React.TdHTMLAttributes<HTMLTableCellElement> {
  align?: 'left' | 'center' | 'right';
  variant?: 'default' | 'amount' | 'date' | 'action';
  children?: React.ReactNode;
  className?: string;
}

export interface VtsTableEmptyProps extends React.TdHTMLAttributes<HTMLTableCellElement> {
  colSpan: number;
  message?: React.ReactNode;
  children?: React.ReactNode;
  className?: string;
}

export const VtsTableContainer = React.forwardRef<HTMLDivElement, VtsTableContainerProps>(
  ({ children, className = '', ...props }, ref) => {
    const classes = ['table-container', className].filter(Boolean).join(' ');
    return (
      <div ref={ref} className={classes} {...props}>
        {children}
      </div>
    );
  }
);
VtsTableContainer.displayName = 'VtsTableContainer';

export const VtsTable = React.forwardRef<HTMLTableElement, VtsTableProps>(
  ({ density = 'normal', caption, children, className = '', ...props }, ref) => {
    const classes = [
      'vts-table',
      density === 'compact' ? 'vts-table--compact' : '',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <table ref={ref} className={classes} {...props}>
        {caption && (
          <caption
            className="sr-only"
            style={{
              position: 'absolute',
              width: '1px',
              height: '1px',
              padding: 0,
              margin: '-1px',
              overflow: 'hidden',
              clip: 'rect(0, 0, 0, 0)',
              whiteSpace: 'nowrap',
              border: 0,
            }}
          >
            {caption}
          </caption>
        )}
        {children}
      </table>
    );
  }
);
VtsTable.displayName = 'VtsTable';

export const VtsTableHeader = React.forwardRef<HTMLTableSectionElement, VtsTableHeaderProps>(
  ({ children, className = '', ...props }, ref) => {
    return (
      <thead ref={ref} className={className || undefined} {...props}>
        {children}
      </thead>
    );
  }
);
VtsTableHeader.displayName = 'VtsTableHeader';

export const VtsTableBody = React.forwardRef<HTMLTableSectionElement, VtsTableBodyProps>(
  ({ children, className = '', ...props }, ref) => {
    return (
      <tbody ref={ref} className={className || undefined} {...props}>
        {children}
      </tbody>
    );
  }
);
VtsTableBody.displayName = 'VtsTableBody';

export const VtsTableRow = React.forwardRef<HTMLTableRowElement, VtsTableRowProps>(
  ({ isInteractive = false, isSelected = false, children, className = '', ...props }, ref) => {
    const classes = [
      isInteractive ? 'table-row-interactive' : '',
      isSelected ? 'table-row-selected' : '',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <tr ref={ref} className={classes || undefined} {...props}>
        {children}
      </tr>
    );
  }
);
VtsTableRow.displayName = 'VtsTableRow';

export const VtsTableHead = React.forwardRef<HTMLTableCellElement, VtsTableHeadProps>(
  ({ align, scope = 'col', children, className = '', ...props }, ref) => {
    const alignClass =
      align === 'right' ? 'text-right' : align === 'center' ? 'text-center' : align === 'left' ? 'text-left' : '';
    const classes = ['table-th', alignClass, className].filter(Boolean).join(' ');

    return (
      <th ref={ref} scope={scope} className={classes} {...props}>
        {children}
      </th>
    );
  }
);
VtsTableHead.displayName = 'VtsTableHead';

export const VtsTableCell = React.forwardRef<HTMLTableCellElement, VtsTableCellProps>(
  ({ align, variant = 'default', children, className = '', ...props }, ref) => {
    const variantClass =
      variant === 'amount'
        ? 'table-amount-cell'
        : variant === 'date'
        ? 'table-date-cell'
        : variant === 'action'
        ? 'table-action-cell'
        : '';

    const alignClass =
      align === 'right' ? 'text-right' : align === 'center' ? 'text-center' : align === 'left' ? 'text-left' : '';

    const classes = ['table-td', variantClass, alignClass, className].filter(Boolean).join(' ');

    return (
      <td ref={ref} className={classes} {...props}>
        {children}
      </td>
    );
  }
);
VtsTableCell.displayName = 'VtsTableCell';

export const VtsTableEmpty = React.forwardRef<HTMLTableCellElement, VtsTableEmptyProps>(
  ({ colSpan, message, children, className = '', style, ...props }, ref) => {
    const defaultStyle: React.CSSProperties = {
      textAlign: 'center',
      padding: children ? '0' : '3rem 1.5rem',
      color: 'var(--text-muted)',
      background: 'transparent',
      border: 'none',
      borderBottom: 'none',
      ...style,
    };

    const classes = ['table-td', 'vts-table-empty', 'text-center', className].filter(Boolean).join(' ');

    return (
      <tr className="vts-table-empty-row">
        <td ref={ref} colSpan={colSpan} className={classes} style={defaultStyle} {...props}>
          {children ?? message}
        </td>
      </tr>
    );
  }
);
VtsTableEmpty.displayName = 'VtsTableEmpty';
