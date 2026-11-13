# VTS UI Web (`@ruddra7/vts-ui-web`)

Canonical React/Web presentation primitives, design tokens, and theme contracts adhering to the **VTS Design System v1 Specification**.

---

## Purpose

`@ruddra7/vts-ui-web` provides cross-product, domain-neutral presentation components, layout primitives, and feedback widgets for web applications across the VTS ecosystem.

---

## Installation & Setup

### 1. Configure GitHub Packages Authentication

`@ruddra7/vts-ui-web` is distributed privately via GitHub Packages.

Create or update a `.npmrc` file in your application root (or user home directory):

```ini
@ruddra7:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}
```

> [!IMPORTANT]
> Never hardcode personal access tokens (PAT) in source files or commit a token-bearing `.npmrc`. Provide `NODE_AUTH_TOKEN` via your local shell environment or CI secrets.

Export your GitHub Personal Access Token (with `read:packages` scope):

```bash
# Linux/macOS
export NODE_AUTH_TOKEN="ghp_yourPersonalAccessTokenHere"

# Windows PowerShell
$env:NODE_AUTH_TOKEN="ghp_yourPersonalAccessTokenHere"
```

### 2. Install the Package

Install `@ruddra7/vts-ui-web` alongside its required peer dependencies:

```bash
npm install @ruddra7/vts-ui-web
```

Or declare it directly in your `package.json`:

```json
{
  "dependencies": {
    "@ruddra7/vts-ui-web": "^1.0.2",
    "lucide-react": ">=0.400.0",
    "react": "^18.0.0 || ^19.0.0",
    "react-dom": "^18.0.0 || ^19.0.0"
  }
}
```

---

## Canonical Stylesheet Import

`@ruddra7/vts-ui-web` provides a self-contained, canonical stylesheet covering all exported components, status variants, typography, and responsive layouts.

Import the stylesheet in your application's root entry file (e.g. `main.tsx`, `index.tsx`, or `root.tsx`):

```tsx
// Import canonical VTS component styles
import '@ruddra7/vts-ui-web/styles.css';
```

---

## Quick Start & Theming Guide

### 1. Define Product Theme Tokens

Each product defines its brand colors using `createProductTheme()`. All other shades (`primaryHover`, `primaryActive`, `primarySoft`, `onPrimary`, `onPrimarySoft`) are automatically derived and validated for WCAG 2.1 AA accessibility:

```tsx
import { createProductTheme, type VtsProductThemeTokens } from '@ruddra7/vts-ui-web';

export const productTheme: VtsProductThemeTokens = createProductTheme({
  primary: '#0F766E',   // Product brand primary (e.g. Operations Teal)
  onPrimary: '#FFFFFF', // High-contrast foreground text
});
```

### 2. Wrap Application Root with `<VtsThemeProvider>`

```tsx
import React, { useState } from 'react';
import ReactDOM from 'react-dom/client';

// 1. Import canonical styles
import '@ruddra7/vts-ui-web/styles.css';

// 2. Import primitives and provider
import {
  VtsThemeProvider,
  createProductTheme,
  PageHeader,
  Card,
  StatCard,
  Button,
  Badge,
  VtsSearchInput,
  CustomSelect,
  VtsTableContainer,
  VtsTable,
  VtsTableHeader,
  VtsTableRow,
  VtsTableHead,
  VtsTableBody,
  VtsTableCell,
  VtsPagination,
} from '@ruddra7/vts-ui-web';

const productTheme = createProductTheme({
  primary: '#0F766E',
  onPrimary: '#FFFFFF',
});

function App() {
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState('all');
  const [currentPage, setCurrentPage] = useState(1);

  return (
    <VtsThemeProvider theme={productTheme}>
      <div style={{ maxWidth: '1200px', margin: '2rem auto', padding: '0 1rem' }}>
        <PageHeader
          title="Operations Console"
          description="Live infrastructure status and equipment telemetry."
          actions={
            <Button variant="primary" onClick={() => alert('New Record')}>
              Add Asset
            </Button>
          }
        />

        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '1rem', marginBottom: '1.5rem' }}>
          <StatCard title="Active Systems" value="142" status="success" />
          <StatCard title="Pending Inspections" value="8" status="warning" />
          <StatCard title="Critical Alerts" value="0" status="danger" />
        </div>

        <Card>
          <div style={{ display: 'flex', gap: '1rem', marginBottom: '1rem' }}>
            <VtsSearchInput
              value={search}
              onChange={setSearch}
              placeholder="Filter assets..."
              style={{ flex: 1 }}
            />
            <CustomSelect
              value={statusFilter}
              onChange={setStatusFilter}
              options={[
                { value: 'all', label: 'All Statuses' },
                { value: 'active', label: 'Active' },
                { value: 'maintenance', label: 'Maintenance' },
              ]}
              width="200px"
            />
          </div>

          <VtsTableContainer>
            <VtsTable>
              <VtsTableHeader>
                <VtsTableRow>
                  <VtsTableHead>Asset ID</VtsTableHead>
                  <VtsTableHead>System Model</VtsTableHead>
                  <VtsTableHead>Status</VtsTableHead>
                  <VtsTableHead align="right">Actions</VtsTableHead>
                </VtsTableRow>
              </VtsTableHeader>
              <VtsTableBody>
                <VtsTableRow isInteractive>
                  <VtsTableCell className="font-tabular">RO-PLANT-091</VtsTableCell>
                  <VtsTableCell>Industrial RO 500 LPH</VtsTableCell>
                  <VtsTableCell>
                    <Badge variant="success">Operational</Badge>
                  </VtsTableCell>
                  <VtsTableCell align="right">
                    <Button variant="ghost" size="sm">Inspect</Button>
                  </VtsTableCell>
                </VtsTableRow>
              </VtsTableBody>
            </VtsTable>
          </VtsTableContainer>

          <VtsPagination
            currentPage={currentPage}
            totalPages={5}
            onPageChange={setCurrentPage}
            summary={<span>Showing 1 to 10 of 48 items</span>}
            isTableFooter
          />
        </Card>
      </div>
    </VtsThemeProvider>
  );
}

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
```

---

## Public API Overview

- **Theme & Provider**: `VtsThemeProvider`, `useVtsTheme`, `createProductTheme`, `VTS_NEUTRAL_FALLBACK`, `VtsProductThemeTokens`
- **Actions**: `Button`, `IconButton`
- **Form Controls & Inputs**: `VtsInput`, `InputField`, `VtsTextarea`, `TextareaField`, `CustomSelect`, `SelectField`, `VtsCheckbox`, `VtsRadio`, `VtsRadioGroup`, `VtsSwitch`, `VtsDatePicker`, `VtsFileUpload`, `VtsSearchInput`
- **Data & Layout**: `Card`, `StatCard`, `VtsTableContainer`, `VtsTable`, `VtsTableHeader`, `VtsTableBody`, `VtsTableRow`, `VtsTableHead`, `VtsTableCell`, `VtsTableEmpty`, `VtsPagination`, `VtsFilterBar`, `PageHeader`, `VtsTabs`
- **Feedback & Overlays**: `Badge` (with `VtsStatusVariant`), `ConfirmDialog`, `Modal`, `ModalBody`, `ModalFooter`, `VtsDrawer`, `EmptyState`, `LoadingState`, `ToastProvider`, `useToast`
- **Numerics & Formatters**: `VtsNumericDisplay` (requires explicit `currency` and `locale`), `formatCurrencyExplicit`, `resolveCurrencySymbol`

---

## Architectural Rules

1. **Zero Product Knowledge**: This package contains **NO** Finance, Operations, or other product domain semantics.
2. **Decoupled Status Badges**: Contains only canonical semantic variants (`neutral`, `info`, `success`, `warning`, `danger`). Business status mapping belongs strictly in product application code.
3. **Decoupled Numeric Display**: Requires explicit `currency` and `locale`. Contains **NO** hardcoded `INR`, `en-IN`, or `₹` defaults.
4. **Dependency Direction**: Products consume `@ruddra7/vts-ui-web`. `@ruddra7/vts-ui-web` NEVER consumes product or domain code.

---

## Development, Build & Release

### Run Typecheck
```bash
npm run typecheck
```

### Run Automated Tests
```bash
npm test
```

### Build Package
Compiles the ESM JavaScript bundle, TypeScript declarations, and canonical CSS:
```bash
npm run build
```

The output in `dist/` contains:
- `dist/index.js` — ESM bundle.
- `dist/index.d.ts` — TypeScript definitions.
- `dist/styles.css` — Compiled canonical stylesheet.

### Dry-run Package Packing
```bash
npm pack --dry-run
```

### Publishing to GitHub Packages
Publication is managed by the automated GitHub Actions workflow (`.github/workflows/web-release.yml`):
1. Create a release tag matching `v1.0.2`:
   ```bash
   git tag v1.0.2
   git push origin v1.0.2
   ```
2. Or dispatch the workflow manually via GitHub Actions with input `release_tag: v1.0.2`.
3. The workflow builds, runs all tests, verifies build artifacts (`dist/styles.css`, `dist/index.js`, `dist/index.d.ts`), and publishes the package to `https://npm.pkg.github.com`.
