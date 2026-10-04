# Changelog — `vts_ui_web`

All notable changes to `vts_ui_web` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [0.1.0] — Unreleased (Local Workspace Package)

### Added
- Canonical 6-token Product Theme contract implementation via `VtsProductThemeTokens`, `createProductTheme`, and `<VtsThemeProvider>`.
- Mathematical contrast validation enforcing WCAG 2.1 AA luminance standards ($\ge 4.5:1$ for text, $\ge 3:1$ for UI).
- Two-step fallback resolution algorithm for `onPrimarySoft`.
- Tier 2 semantic action CSS variables (`--vts-color-action-*` and `--vts-color-content-*`).
- VTS Neutral Fallback theme (`#0F172A`).
- Core presentation primitives:
  - Actions: `Button`, `IconButton`.
  - Inputs: `VtsInput`, `InputField`, `VtsTextarea`, `TextareaField`, `CustomSelect`, `SelectField`, `VtsCheckbox`, `VtsRadio`, `VtsRadioGroup`, `VtsSwitch`, `VtsDatePicker`, `VtsFileUpload`, `VtsSearchInput`.
  - Data & Layout: `Card`, `StatCard`, `VtsTable`, `VtsPagination`, `VtsFilterBar`, `PageHeader`, `VtsTabs`.
  - Feedback: `Badge` (with `VtsStatusVariant`), `ConfirmDialog`, `Modal`, `VtsDrawer`, `EmptyState`, `LoadingState`, `ToastProvider`, `useToast`.
  - Numerics: Decoupled `VtsNumericDisplay` with explicit currency and locale requirements.

### Deprecated
- `VtsBadge`, `VtsStatusBadge`, `VtsStatusChip` — Deprecated in favor of `Badge`.

### Encapsulation
- Removed internal context instances (`ToastContext`, `RadioGroupContext`) from public barrel export.

### Security & Accessibility
- Strict Status Firewall: Canonical Info palette CSS variables are protected from brand theme mutations.
- Enforced focus rings and ARIA attributes across all form controls and modal dialogues.
