/**
 * @vitest-environment jsdom
 */
import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import { render, screen } from '@testing-library/react';
import React from 'react';
import {
  createProductTheme,
  VtsThemeProvider,
  useVtsTheme,
  calculateContrastRatio,
  VtsThemeConfigurationError,
} from '../src/index';

function TestConsumer() {
  const theme = useVtsTheme();
  return (
    <div>
      <span data-testid="primary">{theme.primary}</span>
      <span data-testid="onPrimary">{theme.onPrimary}</span>
      <span data-testid="hover">{theme.primaryHover}</span>
      <span data-testid="active">{theme.primaryActive}</span>
      <span data-testid="soft">{theme.primarySoft}</span>
      <span data-testid="onSoft">{theme.onPrimarySoft}</span>
    </div>
  );
}

describe('VtsProductTheme Contract & Provider Suite', () => {
  beforeEach(() => {
    document.documentElement.style.cssText = '';
  });

  afterEach(() => {
    document.documentElement.style.cssText = '';
  });

  it('creates an explicit theme conforming to the 6-token contract', () => {
    const theme = createProductTheme({
      primary: '#0449D2',
      primaryHover: '#0336A8',
      primaryActive: '#022578',
      primarySoft: '#EFF6FF',
      onPrimary: '#FFFFFF',
      onPrimarySoft: '#0449D2',
    });

    expect(theme.primary).toBe('#0449D2');
    expect(theme.primaryHover).toBe('#0336A8');
    expect(theme.primaryActive).toBe('#022578');
    expect(theme.primarySoft).toBe('#EFF6FF');
    expect(theme.onPrimary).toBe('#FFFFFF');
    expect(theme.onPrimarySoft).toBe('#0449D2');
  });

  it('derives hover, active, soft and onPrimarySoft deterministically when omitted', () => {
    const theme = createProductTheme({
      primary: '#0449D2',
      onPrimary: '#FFFFFF',
    });

    expect(theme.primary).toBe('#0449D2');
    expect(theme.onPrimary).toBe('#FFFFFF');
    expect(theme.primaryHover).toBeDefined();
    expect(theme.primaryActive).toBeDefined();
    expect(theme.primarySoft).toBeDefined();
    expect(theme.onPrimarySoft).toBeDefined();

    // Verify contrast ratio of onPrimarySoft vs primarySoft >= 4.5:1
    const contrast = calculateContrastRatio(theme.onPrimarySoft, theme.primarySoft);
    expect(contrast).toBeGreaterThanOrEqual(4.5);
  });

  it('throws VtsThemeConfigurationError when contrast is insufficient in test/dev', () => {
    expect(() => {
      createProductTheme({
        primary: '#FFFFFF',
        onPrimary: '#FFFFFF',
        primarySoft: '#FFFFFF',
        onPrimarySoft: '#FFFFFF',
      });
    }).toThrow(VtsThemeConfigurationError);
  });

  it('injects CSS variables onto document.documentElement via VtsThemeProvider', () => {
    const theme = {
      primary: '#0449D2',
      primaryHover: '#0336A8',
      primaryActive: '#022578',
      primarySoft: '#EFF6FF',
      onPrimary: '#FFFFFF',
      onPrimarySoft: '#0449D2',
    };

    render(
      <VtsThemeProvider theme={theme}>
        <TestConsumer />
      </VtsThemeProvider>
    );

    expect(screen.getByTestId('primary').textContent).toBe('#0449D2');
    expect(screen.getByTestId('onPrimary').textContent).toBe('#FFFFFF');

    const root = document.documentElement;
    expect(root.style.getPropertyValue('--vts-color-action-primary')).toBe('#0449D2');
    expect(root.style.getPropertyValue('--vts-color-action-primary-hover')).toBe('#0336A8');
    expect(root.style.getPropertyValue('--vts-color-action-primary-active')).toBe('#022578');
    expect(root.style.getPropertyValue('--vts-color-action-primary-soft')).toBe('#EFF6FF');
    expect(root.style.getPropertyValue('--vts-color-content-on-primary')).toBe('#FFFFFF');
    expect(root.style.getPropertyValue('--vts-color-content-on-primary-soft')).toBe('#0449D2');

    // Status firewall verification
    expect(root.style.getPropertyValue('--vts-color-status-info')).toBe('#0284C7');
    expect(root.style.getPropertyValue('--vts-color-status-info-text')).toBe('#0369A1');
    expect(root.style.getPropertyValue('--vts-color-status-info-surface')).toBe('#F0F9FF');
    expect(root.style.getPropertyValue('--vts-color-status-info-border')).toBe('#BAE6FD');
  });
});
