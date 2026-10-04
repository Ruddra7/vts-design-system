import React, { createContext, useContext, useEffect, useMemo } from 'react';
import {
  type VtsProductThemeTokens,
  VTS_NEUTRAL_FALLBACK,
  createProductTheme,
  type VtsProductThemeInput,
} from './VtsProductTheme';

export interface VtsThemeContextValue {
  theme: VtsProductThemeTokens;
}

const VtsThemeContext = createContext<VtsThemeContextValue>({
  theme: VTS_NEUTRAL_FALLBACK,
});

export interface VtsThemeProviderProps {
  theme?: VtsProductThemeTokens | VtsProductThemeInput;
  applyToRoot?: boolean;
  children: React.ReactNode;
}

export function VtsThemeProvider({
  theme: inputTheme,
  applyToRoot = true,
  children,
}: VtsThemeProviderProps) {
  const resolvedTheme = useMemo<VtsProductThemeTokens>(() => {
    if (!inputTheme) return VTS_NEUTRAL_FALLBACK;
    if ('primaryHover' in inputTheme && 'primaryActive' in inputTheme && 'primarySoft' in inputTheme) {
      return inputTheme as VtsProductThemeTokens;
    }
    return createProductTheme(inputTheme);
  }, [inputTheme]);

  useEffect(() => {
    if (!applyToRoot || typeof document === 'undefined') return;

    const root = document.documentElement;
    // Inject semantic action tokens into CSS custom properties
    root.style.setProperty('--vts-color-action-primary', resolvedTheme.primary);
    root.style.setProperty('--vts-color-action-primary-hover', resolvedTheme.primaryHover);
    root.style.setProperty('--vts-color-action-primary-active', resolvedTheme.primaryActive);
    root.style.setProperty('--vts-color-action-primary-soft', resolvedTheme.primarySoft);
    root.style.setProperty('--vts-color-content-on-primary', resolvedTheme.onPrimary);
    root.style.setProperty('--vts-color-content-on-primary-soft', resolvedTheme.onPrimarySoft);

    // Canonical Info palette firewall (VTS Core status tokens)
    root.style.setProperty('--vts-color-status-info', '#0284C7');
    root.style.setProperty('--vts-color-status-info-text', '#0369A1');
    root.style.setProperty('--vts-color-status-info-surface', '#F0F9FF');
    root.style.setProperty('--vts-color-status-info-border', '#BAE6FD');
  }, [resolvedTheme, applyToRoot]);

  const contextValue = useMemo(() => ({ theme: resolvedTheme }), [resolvedTheme]);

  const cssStyleVariables = useMemo(() => {
    if (applyToRoot) return undefined;
    return {
      '--vts-color-action-primary': resolvedTheme.primary,
      '--vts-color-action-primary-hover': resolvedTheme.primaryHover,
      '--vts-color-action-primary-active': resolvedTheme.primaryActive,
      '--vts-color-action-primary-soft': resolvedTheme.primarySoft,
      '--vts-color-content-on-primary': resolvedTheme.onPrimary,
      '--vts-color-content-on-primary-soft': resolvedTheme.onPrimarySoft,
      '--vts-color-status-info': '#0284C7',
      '--vts-color-status-info-text': '#0369A1',
      '--vts-color-status-info-surface': '#F0F9FF',
      '--vts-color-status-info-border': '#BAE6FD',
    } as React.CSSProperties;
  }, [resolvedTheme, applyToRoot]);

  if (!applyToRoot) {
    return (
      <VtsThemeContext.Provider value={contextValue}>
        <div style={cssStyleVariables} className="vts-theme-provider-scope">
          {children}
        </div>
      </VtsThemeContext.Provider>
    );
  }

  return (
    <VtsThemeContext.Provider value={contextValue}>
      {children}
    </VtsThemeContext.Provider>
  );
}

export function useVtsTheme(): VtsProductThemeTokens {
  const context = useContext(VtsThemeContext);
  return context.theme;
}
