# Changelog

All notable changes to the VTS Design System will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.0.0] - Standalone Extraction & Web Distribution (Phase 8)

### Added
- Established standalone repository `vts-design-system` extracted from `vts-fin` Phase 7 baseline (`6d8839f`).
- `packages/vts_ui_flutter`: Flutter UI package containing 20+ design system widgets, tokens, and `VtsProductThemeProvider`.
- `packages/vts_ui_web`: React UI package containing 20+ design system components, tokens, and `VtsThemeProvider`.
- Web library distribution via Vite Library Mode (ESM bundle) and emitted TypeScript declarations (`dist/index.d.ts`).
- `documentation/`: Six authoritative design system guides:
  - `GETTING_STARTED.md`
  - `THEME_AND_TOKENS.md`
  - `COMPONENT_CATALOG.md`
  - `UX_PATTERNS.md`
  - `PRODUCT_EXTENSION_GUIDELINES.md`
  - `CROSS_PLATFORM_PARITY.md`
- Standalone CI workflows:
  - `.github/workflows/flutter.yml`: Validates `vts_ui_flutter` with `flutter analyze --no-pub` and `flutter test`.
  - `.github/workflows/web.yml`: Validates `vts_ui_web` with `npm ci`, `npm run typecheck`, `npm test`, `npm run build`, and `npm pack --dry-run`.

### Provenance
- Source repository: `vts-fin`
- Source commit: `6d8839f485db6e1e63a15dc0cb6bc684618e77a2`
- Phases completed prior to extraction: Phase 1 (Audit & Architecture), Phase 2 (Design System Foundations), Phase 3 (Cross-Platform Parity), Phase 4 (Package Extraction), Phase 5 (Product Theme Contract), Phase 6 (Finance Application Theme Migration), Phase 7 (Documentation & API Stabilization).
