# VTS UI Web (`vts_ui_web`)

Canonical React/Web presentation primitives, design tokens, and theme contracts adhering to the **VTS Design System v1 Specification**.

---

## Purpose

`vts_ui_web` provides cross-product, domain-neutral presentation components, layout primitives, and feedback widgets for web applications across the VTS ecosystem (Finance, Operations, GG, ViprasPlus).

---

## Installation & Setup

Install `vts_ui_web` using the official GitHub Release tarball:

```bash
npm install https://github.com/Ruddra7/vts-design-system/releases/download/v1.0.0/vts_ui_web-1.0.0.tgz
```

Or declare it directly in your application's `package.json`:

```json
{
  "dependencies": {
    "react": "^18.0.0 || ^19.0.0",
    "react-dom": "^18.0.0 || ^19.0.0",
    "lucide-react": ">=0.400.0",
    "vts_ui_web": "https://github.com/Ruddra7/vts-design-system/releases/download/v1.0.0/vts_ui_web-1.0.0.tgz"
  }
}
```

---

## Quick Start & Theme Configuration

Wrap your application root with `<VtsThemeProvider>` and your product's canonical theme tokens:

```tsx
import React from 'react';
import ReactDOM from 'react-dom/client';
import { VtsThemeProvider, createProductTheme, Button, Card } from 'vts_ui_web';

const productTheme = createProductTheme({
  primary: '#0F766E',   // Product primary brand
  onPrimary: '#FFFFFF', // Contrast-compliant text
});

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <VtsThemeProvider theme={productTheme}>
      <Card>
        <Button variant="primary" onClick={() => alert('Clicked!')}>
          Action Button
        </Button>
      </Card>
    </VtsThemeProvider>
  </React.StrictMode>
);
```

---

## Public API Overview

- **Theme & Provider**: `VtsThemeProvider`, `useVtsTheme`, `createProductTheme`, `VTS_NEUTRAL_FALLBACK`, `VtsProductThemeTokens`
- **Actions**: `Button`, `IconButton`
- **Form Controls & Inputs**: `VtsInput`, `InputField`, `VtsTextarea`, `TextareaField`, `CustomSelect`, `SelectField`, `VtsCheckbox`, `VtsRadio`, `VtsRadioGroup`, `VtsSwitch`, `VtsDatePicker`, `VtsFileUpload`, `VtsSearchInput`
- **Data & Layout**: `Card`, `StatCard`, `VtsTable`, `VtsPagination`, `VtsFilterBar`, `PageHeader`, `VtsTabs`
- **Feedback & Overlays**: `Badge` (with `VtsStatusVariant`), `ConfirmDialog`, `Modal`, `VtsDrawer`, `EmptyState`, `LoadingState`, `ToastProvider`, `useToast`
- **Numerics & Utilities**: `VtsNumericDisplay` (requires explicit `currency` and `locale`), `formatCurrencyExplicit`, `resolveCurrencySymbol`

---

## Architectural Rules

1. **Zero Product Knowledge**: This package contains **NO** Finance, Operations, or other product domain semantics.
2. **Decoupled Status Badges**: Contains only generic semantic variants (`neutral`, `info`, `success`, `warning`, `danger`). Business status mapping belongs strictly in product application code.
3. **Decoupled Numeric Display**: Requires explicit `currency` and `locale`. Contains **NO** hardcoded `INR`, `en-IN`, or `₹` defaults.
4. **Dependency Direction**: Products consume `vts_ui_web`. `vts_ui_web` NEVER consumes product or domain code.

---

## Deprecation & Compatibility Policy

Legacy aliases (`VtsBadge`, `VtsStatusBadge`, `VtsStatusChip`) are marked with `@deprecated` JSDoc annotations and scheduled for removal in **Phase 8** (standalone repository extraction). Internal context objects (`ToastContext`, `RadioGroupContext`) are strictly encapsulated.

---

## Semantic Versioning (SemVer) Policy

- **PATCH**: Bug fixes, documentation corrections, accessibility adjustments that do not modify public API signatures.
- **MINOR**: New optional components, optional props, non-breaking utilities.
- **MAJOR**: Breaking API changes, prop removals, token removal, CSS variable renaming, or semantic status modifications.

---

## Documentation

Comprehensive design system guides are available in the repository documentation:
- [Getting Started](../../documentation/GETTING_STARTED.md)
- [Theming & Tokens](../../documentation/THEME_AND_TOKENS.md)
- [Component Catalog](../../documentation/COMPONENT_CATALOG.md)
- [UX Patterns](../../documentation/UX_PATTERNS.md)
- [Product Extension Guidelines](../../documentation/PRODUCT_EXTENSION_GUIDELINES.md)
- [Cross-Platform Parity](../../documentation/CROSS_PLATFORM_PARITY.md)
