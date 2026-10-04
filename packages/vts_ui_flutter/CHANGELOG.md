# Changelog — `vts_ui_flutter`

All notable changes to `vts_ui_flutter` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [0.1.0] — Unreleased (Local Workspace Package)

### Added
- Canonical 6-token Product Theme contract implementation via `VtsProductTheme` (`primary`, `primaryHover`, `primaryActive`, `primarySoft`, `onPrimary`, `onPrimarySoft`).
- Mathematical contrast validation enforcing WCAG 2.1 AA luminance standards ($\ge 4.5:1$ for text, $\ge 3:1$ for UI).
- Two-step fallback resolution algorithm for `onPrimarySoft`.
- Tier 2 semantic action tokens bridge via `VtsActionColors` and `VtsProductThemeContext`.
- VTS Neutral Fallback theme (`#0F172A`).
- Core presentation primitives:
  - Buttons: `PrimaryButton`, `SecondaryButton`, `DestructiveButton`, `VtsCompactButton`, `VtsButton`, `VtsTextButton`, `VtsIconButton`.
  - Inputs: `AppTextField`, `VtsSelectField`, `VtsDateField`, `VtsSearchBar`, `VtsTextArea`.
  - Containers: `AppSurface`, `VtsSectionCard`, `VtsListGroupCard`, `VtsStatCard`.
  - Navigation: `VtsAppBar`, `VtsBottomNavBar`, `VtsPageHeader`, `SectionHeader`, `VtsTabBar`, `VtsPrimaryTabBar`.
  - Feedback: `StatusBadge`, `VtsTag`, `VtsAlertBanner`, `ConfirmationDialog`, `VtsModalSheet`, `EmptyState`, `LoadingState`, `ErrorState`, `VtsIconBox`.
  - Numerics: Decoupled `VtsNumericDisplay` with explicit currency and locale requirements.

### Deprecated
- `VtsPrimaryButton` — Deprecated in favor of `PrimaryButton` or `VtsButton`.
- `VtsSecondaryButton` — Deprecated in favor of `SecondaryButton` or `VtsButton`.
- `VtsDangerButton` — Deprecated in favor of `DestructiveButton` or `VtsButton`.
- `AppIconButton` — Deprecated in favor of `VtsIconButton`.
- `VtsSectionHeader` — Deprecated in favor of `SectionHeader`.
- `VtsStatusBadge`, `VtsBadge`, `VtsStatusChip` — Deprecated in favor of `StatusBadge`.
- `FilterChipBar` — Deprecated; scheduled for removal in Phase 8 (use `VtsTabBar`).

### Security & Accessibility
- Strict Status Firewall: Canonical Info palette (`#0284C7`) is protected from brand theme mutations.
- Minimum 48dp touch target enforcement across all interactive buttons and inputs.
