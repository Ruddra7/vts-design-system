# Changelog — `@ruddra7/vts-ui-web`

All notable changes to `@ruddra7/vts-ui-web` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.3] — 2026-11-13

### Fixed
- **Release CI Workflow Step Sequencing**: Corrected `.github/workflows/web-release.yml` to compile package build artifacts (`npm run build`) before running the test suite (`npm test`), ensuring generated build artifacts (`dist/styles.css`) are available for build-artifact tests on clean CI checkouts.
- **Automated Stylesheet Test**: Updated version assertion to track 1.0.3 in `tests/stylesheet.test.ts`.

### Changed
- Bumped version to `1.0.3` in `package.json`.

---

## [1.0.2] — 2026-11-13

### Added
- **Canonical Stylesheet Distribution**: Package now directly provides and exports its official compiled stylesheet (`dist/styles.css`) generated from `src/styles/index.css`.
- **CSS Package Export**: Added documented `@ruddra7/vts-ui-web/styles.css` entry point in `package.json` (`exports`, `style`, and `sideEffects`).
- **Comprehensive Component Styling**: Complete CSS coverage for all exported presentation primitives:
  - Buttons (`.btn`, `.btn-primary`, `.btn-secondary`, `.btn-tertiary`, `.btn-ghost`, `.btn-success`, `.btn-danger`, `.btn-destructive`, `.btn-danger-outline`, `.btn-sm`, `.btn-md`, `.btn-lg`, `.btn-full-width`, `.is-loading`, `.btn-spinner`, `.btn-icon-left`, `.btn-icon-right`).
  - Icon Buttons (`.btn-icon`, `.icon-btn`, `.btn-icon-ghost`, `.btn-icon-outline`, `.btn-icon-primary`, `.btn-icon-secondary`, `.btn-icon-danger`, `.btn-icon-success`, `.btn-icon-sm`, `.btn-icon-md`, `.btn-icon-lg`).
  - Badges (`.badge`, `.badge-neutral`, `.badge-info`, `.badge-success`, `.badge-warning`, `.badge-danger`, `.badge-primary`, `.badge-primary-soft`).
  - Cards & Panels (`.card`, `.card:hover`).
  - Stat Cards (`.stat-card`, `.stat-card-blue`, `.stat-card-green`, `.stat-card-amber`, `.stat-card-red`, `.stat-card-rose`, `.stat-card-purple`, `.stat-card-cyan`, `.stat-card-teal`, `.stat-card-neutral`).
  - Page Headers (`.page-title`, `.page-description`, `.helper-text`).
  - Modals & Confirm Dialogs (`.modal-overlay`, `.modal-content`, `.modal-sm`, `.modal-md`, `.modal-lg`, `.modal-xl`, `.modal-header`, `.modal-title`, `.modal-subtitle`, `.modal-body-container`, `.modal-body-scroll`, `.modal-footer-pinned`).
  - Empty & Loading States (`.empty-state`, `.empty-state-card`, `.empty-state-table`, `.vts-loading-state`, `.vts-spinner`).
  - Pagination (`.vts-pagination`, `.vts-pagination--compact`, `.vts-pagination--table-footer`, `.vts-pagination--centered`, `.vts-pagination-summary`, `.vts-pagination-controls`, `.vts-pagination-status`).
  - Form Inputs & Textareas (`.form-group`, `.form-label`, `.form-label-required`, `.form-hint`, `.form-error`, `.input-field`, `.vts-input`, `.vts-textarea`, `.currency-input-wrapper`, `.currency-prefix`, `.currency-input`, `.input-error`).
  - Search Input (`.vts-search-wrapper`, `.vts-search-wrapper-sm`, `.vts-search-icon`, `.vts-search-input`, `.vts-search-input-sm`, `.has-clear`, `.vts-search-clear-btn`).
  - Custom Select (`.vts-custom-select-container`, `.vts-custom-select-full`, `.vts-custom-select-trigger`, `.vts-custom-select-value`, `.vts-custom-select-chevron`, `.vts-custom-select-menu`, `.vts-custom-select-option`, `.vts-custom-select-check`).
  - Tables (`.table-container`, `.vts-table`, `.vts-table--compact`, `.table-row-interactive`, `.table-row-selected`, `.table-th`, `.table-td`, `.table-amount-cell`, `.table-date-cell`, `.table-action-cell`, `.vts-table-empty`).
  - Navigation Tabs (`.vts-tabs`, `.vts-tabs--pill`, `.vts-tabs--underline`, `.vts-tab-btn`, `.active`, `.vts-tab-icon`, `.vts-tab-label`, `.vts-tab-badge`).
  - Filter Bar (`.vts-filter-bar`, `.vts-filter-bar-main`, `.vts-filter-bar-search`, `.vts-filter-bar-controls`, `.vts-filter-bar-filters`, `.vts-filter-bar-reset`, `.vts-filter-bar-actions`, `.vts-filter-bar-advanced`).
  - Selection Controls (`.vts-checkbox`, `.vts-checkbox-wrapper`, `.vts-radio`, `.vts-radio-wrapper`, `.vts-switch`, `.vts-switch-wrapper`, `.vts-switch-thumb`).
  - Date Picker (`.vts-datepicker-container`, `.vts-datepicker-popup`, `.vts-datepicker-grid`, `.vts-datepicker-days`, `.vts-datepicker-day`).
  - File Upload (`.vts-file-upload-container`, `.vts-file-upload-idle`, `.vts-file-upload-attached`, `.vts-file-upload-error`).
  - Slide-out Drawers (`.vts-drawer-overlay`, `.drawer-panel`, `.vts-drawer-panel`, `.vts-drawer-header`, `.vts-drawer-body`, `.vts-drawer-footer`).
  - Tabular Numerals (`.font-tabular`, `.financial-number`, `.financial-number-lg`, `.financial-number-sm`, `.financial-number-positive`, `.financial-number-negative`, `.financial-number-neutral`).
- **Automated Verification**: Added `tests/stylesheet.test.ts` verifying package token contracts, component class rules, and bundle presence.
- **Workflow Security & Artifact Verification**: Updated `.github/workflows/web-release.yml` for version 1.0.2 with release identity checks and mandatory build artifact verification (`dist/index.js`, `dist/index.d.ts`, `dist/styles.css`).

### Changed
- Bumped version to `1.0.2` in `package.json`.
- Updated package build pipeline (`vite.config.ts`) to emit `dist/styles.css` automatically on `npm run build`.

---

## [1.0.1] — 2026-10-06

### Added
- Standalone web package release workflow (`.github/workflows/web-release.yml`).
- Immutable tag verification and automated package packing.

---

## [1.0.0] — 2026-09-21

### Added
- Initial standalone repository extraction from `vts-fin`.
- Canonical 6-token Product Theme contract implementation via `VtsProductThemeTokens`, `createProductTheme`, and `<VtsThemeProvider>`.
- Core presentation primitives and accessibility assertions.
