// ── VTS Product Theme Contract (Web / React Implementation) ───────────────────
// Canonical specification: docs/VTS_DESIGN_SYSTEM_V1_PRODUCT_THEME_CONTRACT.md

export interface VtsProductThemeTokens {
  readonly primary: string;
  readonly primaryHover: string;
  readonly primaryActive: string;
  readonly primarySoft: string;
  readonly onPrimary: string;
  readonly onPrimarySoft: string;
}

export interface VtsProductThemeInput {
  readonly primary: string;
  readonly onPrimary?: string;
  readonly primaryHover?: string;
  readonly primaryActive?: string;
  readonly primarySoft?: string;
  readonly onPrimarySoft?: string;
}

export class VtsThemeConfigurationError extends Error {
  constructor(message: string) {
    super(`VtsThemeConfigurationError: ${message}`);
    this.name = 'VtsThemeConfigurationError';
  }
}

// ── Color Utilities & Contrast Math ──────────────────────────────────────────

function parseHex(hex: string): [number, number, number] {
  let clean = hex.replace('#', '').trim();
  if (clean.length === 3) {
    clean = clean.split('').map(c => c + c).join('');
  }
  if (clean.length !== 6) {
    throw new Error(`Invalid hex color: "${hex}"`);
  }
  const r = parseInt(clean.substring(0, 2), 16);
  const g = parseInt(clean.substring(2, 4), 16);
  const b = parseInt(clean.substring(4, 6), 16);
  return [r, g, b];
}

function toHex(r: number, g: number, b: number): string {
  const clamp = (v: number) => Math.max(0, Math.min(255, Math.round(v)));
  const hx = (v: number) => clamp(v).toString(16).padStart(2, '0').toUpperCase();
  return `#${hx(r)}${hx(g)}${hx(b)}`;
}

function darken(hex: string, factor: number): string {
  const [r, g, b] = parseHex(hex);
  const f = 1 - factor;
  return toHex(r * f, g * f, b * f);
}

function deriveSoft(hex: string): string {
  // 10% opacity over #FFFFFF
  const [r, g, b] = parseHex(hex);
  const sr = r * 0.10 + 255 * 0.90;
  const sg = g * 0.10 + 255 * 0.90;
  const sb = b * 0.10 + 255 * 0.90;
  return toHex(sr, sg, sb);
}

export function calculateRelativeLuminance(hex: string): number {
  const [r, g, b] = parseHex(hex);
  const transform = (v: number) => {
    const s = v / 255;
    return s <= 0.03928 ? s / 12.92 : Math.pow((s + 0.055) / 1.055, 2.4);
  };
  return 0.2126 * transform(r) + 0.7152 * transform(g) + 0.0722 * transform(b);
}

export function calculateContrastRatio(fg: string, bg: string): number {
  const l1 = calculateRelativeLuminance(fg);
  const l2 = calculateRelativeLuminance(bg);
  const lighter = Math.max(l1, l2);
  const darker = Math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

// ── Neutral Fallback (Design System Default) ──────────────────────────────────
export const VTS_NEUTRAL_FALLBACK: VtsProductThemeTokens = {
  primary: '#0F172A',
  primaryHover: '#1E293B',
  primaryActive: '#334155',
  primarySoft: '#F1F5F9',
  onPrimary: '#FFFFFF',
  onPrimarySoft: '#0F172A',
};

// ── Theme Factory & Derivation ────────────────────────────────────────────────
export function createProductTheme(input: VtsProductThemeInput): VtsProductThemeTokens {
  const primary = input.primary.toUpperCase();
  const primaryHover = input.primaryHover
    ? input.primaryHover.toUpperCase()
    : darken(primary, 0.08);
  const primaryActive = input.primaryActive
    ? input.primaryActive.toUpperCase()
    : darken(primary, 0.16);
  const primarySoft = input.primarySoft
    ? input.primarySoft.toUpperCase()
    : deriveSoft(primary);

  // 1. Resolve onPrimary with accessible fallback
  let onPrimary = input.onPrimary ? input.onPrimary.toUpperCase() : '#FFFFFF';
  const onPrimaryRatio = calculateContrastRatio(onPrimary, primary);
  if (onPrimaryRatio < 4.5) {
    const whiteRatio = calculateContrastRatio('#FFFFFF', primary);
    const darkRatio = calculateContrastRatio('#0F172A', primary);
    onPrimary = whiteRatio >= darkRatio ? '#FFFFFF' : '#0F172A';
  }

  // 2. Resolve onPrimarySoft with accessible fallback
  let onPrimarySoft: string;
  if (input.onPrimarySoft) {
    onPrimarySoft = input.onPrimarySoft.toUpperCase();
  } else {
    const primaryOnSoftRatio = calculateContrastRatio(primary, primarySoft);
    onPrimarySoft = primaryOnSoftRatio >= 4.5 ? primary : '#0F172A';
  }

  // 3. Accessibility Validation
  const finalOnPrimaryRatio = calculateContrastRatio(onPrimary, primary);
  const finalOnSoftRatio = calculateContrastRatio(onPrimarySoft, primarySoft);

  const env = (globalThis as unknown as { process?: { env?: Record<string, string> } }).process?.env;
  const isProduction = env?.NODE_ENV === 'production';

  if (!isProduction) {
    if (finalOnPrimaryRatio < 4.5) {
      throw new VtsThemeConfigurationError(
        `onPrimary (${onPrimary}) fails WCAG 2.1 AA 4.5:1 contrast against primary (${primary}). Actual: ${finalOnPrimaryRatio.toFixed(2)}:1`
      );
    }
    if (finalOnSoftRatio < 4.5) {
      throw new VtsThemeConfigurationError(
        `onPrimarySoft (${onPrimarySoft}) fails WCAG 2.1 AA 4.5:1 contrast against primarySoft (${primarySoft}). Actual: ${finalOnSoftRatio.toFixed(2)}:1`
      );
    }
  }

  return {
    primary,
    primaryHover,
    primaryActive,
    primarySoft,
    onPrimary,
    onPrimarySoft,
  };
}
