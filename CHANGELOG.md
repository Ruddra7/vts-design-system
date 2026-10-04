# Changelog

All notable changes to the VTS Design System will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased] - Standalone Extraction

### Added
- Established standalone repository ts-design-system extracted from ts-fin Phase 7 baseline (6d8839f).
- packages/vts_ui_flutter: Flutter UI package containing 20+ design system widgets, tokens, and VtsProductThemeProvider.
- packages/vts_ui_web: React UI package containing 20+ design system components, tokens, and VtsThemeProvider.
- documentation/: Six authoritative design system guides:
  - GETTING_STARTED.md
  - THEME_AND_TOKENS.md
  - COMPONENT_CATALOG.md
  - UX_PATTERNS.md
  - PRODUCT_EXTENSION_GUIDELINES.md
  - CROSS_PLATFORM_PARITY.md
- Standalone CI workflows:
  - .github/workflows/flutter.yml: Validates ts_ui_flutter with lutter analyze --no-pub and lutter test.
  - .github/workflows/web.yml: Validates ts_ui_web with 
pm ci, 
px tsc --noEmit, and 
pm test.

### Provenance
- Source repository: ts-fin
- Source commit: 6d8839f485db6e1e63a15dc0cb6bc684618e77a2
- Phases completed prior to extraction: Phase 1 (Audit & Architecture), Phase 2 (Design System Foundations), Phase 3 (Cross-Platform Parity), Phase 4 (Package Extraction), Phase 5 (Product Theme Contract), Phase 6 (Finance Application Theme Migration), Phase 7 (Documentation & API Stabilization).
