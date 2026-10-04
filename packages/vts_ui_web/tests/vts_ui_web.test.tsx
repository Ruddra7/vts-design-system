/**
 * @vitest-environment jsdom
 */
import { describe, it, expect, vi } from 'vitest';
import { render, screen, fireEvent } from '@testing-library/react';
import {
  Button,
  Badge,
  Card,
  VtsNumericDisplay,
  LoadingState,
  EmptyState,
  VtsTabs,
  VtsDatePicker,
} from '../src/index';

describe('vts_ui_web Generic Primitives Suite', () => {
  it('renders Button with variants and handles click events', () => {
    const handleClick = vi.fn();
    render(<Button variant="primary" onClick={handleClick}>Submit Action</Button>);

    const button = screen.getByRole('button', { name: 'Submit Action' });
    expect(button).toBeDefined();
    expect(button.className).toContain('btn-primary');

    fireEvent.click(button);
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  it('renders Badge with domain-neutral semantic variants', () => {
    const { rerender } = render(<Badge variant="neutral">Draft</Badge>);
    expect(screen.getByText('Draft').className).toContain('badge-neutral');

    rerender(<Badge variant="success">Completed</Badge>);
    expect(screen.getByText('Completed').className).toContain('badge-success');

    rerender(<Badge variant="danger">Failed</Badge>);
    expect(screen.getByText('Failed').className).toContain('badge-danger');
  });

  it('renders Card container with children', () => {
    render(
      <Card className="custom-card-class">
        <span>Card Body Content</span>
      </Card>
    );

    expect(screen.getByText('Card Body Content')).toBeDefined();
  });

  it('renders VtsNumericDisplay domain-neutrally with explicit currency and locale', () => {
    render(
      <VtsNumericDisplay
        amount={1250000}
        currency="USD"
        locale="en-US"
      />
    );

    expect(screen.getByText('$1,250,000.00')).toBeDefined();
  });

  it('renders LoadingState with domain-neutral default', () => {
    render(<LoadingState message="Processing payload..." />);
    expect(screen.getByText('Processing payload...')).toBeDefined();
    expect(screen.getByRole('status')).toBeDefined();
  });

  it('renders EmptyState with title and description', () => {
    render(
      <EmptyState
        title="No Records Available"
        description="Try adjusting your search criteria."
      />
    );

    expect(screen.getByText('No Records Available')).toBeDefined();
    expect(screen.getByText('Try adjusting your search criteria.')).toBeDefined();
  });

  it('renders VtsTabs and handles tab switching', () => {
    const handleTabChange = vi.fn();
    const tabs = [
      { id: 'tab1', label: 'Overview' },
      { id: 'tab2', label: 'History' },
    ];

    render(<VtsTabs items={tabs} value="tab1" onChange={handleTabChange} />);

    const tab2 = screen.getByText('History');
    fireEvent.click(tab2);
    expect(handleTabChange).toHaveBeenCalledWith('tab2');
  });

  it('renders VtsDatePicker domain-neutrally and supports explicit locale', () => {
    const handleChange = vi.fn();
    render(
      <VtsDatePicker
        value="2026-09-21"
        onChange={handleChange}
        locale="en-US"
      />
    );

    // In en-US locale, 2026-09-21 formats as "Sep 21, 2026"
    expect(screen.getByText('Sep 21, 2026')).toBeDefined();
  });
});
