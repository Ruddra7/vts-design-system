# VTS Design System — Cross-Platform Parity & Architecture

This document defines the conceptual parity relationship between the Flutter (`vts_ui_flutter`) and React/Web (`vts_ui_web`) implementations.

---

## 1. Parity Philosophy

> **The VTS Parity Principle**:
> *VTS aims for the same design language, interaction principles, semantic meaning, and conceptual component model — NOT identical platform implementation.*

Mobile touch devices and desktop web browsers represent fundamentally different ergonomics, navigation paradigms, and screen sizes. Forcing identical code structures across platforms leads to degraded user experience on both. Instead, VTS embraces platform idioms while guaranteeing consistent visual aesthetics, spacing, colors, and token contracts.

---

## 2. Conceptual Parity Matrix

| VTS Concept | Flutter Primitive | Web Primitive | Parity Classification | Architectural Rationale |
| :--- | :--- | :--- | :--- | :--- |
| **Primary Action** | `PrimaryButton` / `VtsButton` | `Button(variant: 'primary')` | **Full Parity** | Identical brand color, states, and touch target constraints |
| **Secondary Action** | `SecondaryButton` / `VtsButton` | `Button(variant: 'secondary')` | **Full Parity** | Outlined button for secondary actions |
| **Destructive Action**| `DestructiveButton` / `VtsButton` | `Button(variant: 'destructive')` | **Full Parity** | Red danger fill or border for high-risk actions |
| **Icon Button** | `VtsIconButton` | `IconButton` | **Full Parity** | Padded hit target with accessible tooltip/aria-label |
| **Text Field** | `AppTextField` | `VtsInput` / `InputField` | **Full Parity** | Consistent focus rings, label typography, and error states |
| **Multiline Text** | `VtsTextArea` | `VtsTextarea` / `TextareaField`| **Full Parity** | Resizable or auto-expanding multi-line text input |
| **Dropdown Selection**| `VtsSelectField` | `CustomSelect` / `SelectField` | **Platform Parity** | Mobile uses bottom sheet; Web uses floating popover menu |
| **Date Selection** | `VtsDateField` | `VtsDatePicker` | **Platform Parity** | Mobile invokes system dialog; Web renders interactive calendar |
| **Search Input** | `VtsSearchBar` | `VtsSearchInput` | **Full Parity** | 48dp input with debounced querying and clear button |
| **Card Surface** | `AppSurface` / `VtsSectionCard` | `Card` | **Full Parity** | 12dp radius, 1dp border (`#E2E8F0`), pure white surface |
| **Metric / Stat Card**| `VtsStatCard` | `StatCard` | **Full Parity** | Supports title, value, subtitle, and trend indicators |
| **Status Badge** | `StatusBadge` | `Badge` | **Full Parity** | 5 semantic status variants (`neutral`, `info`, `success`, `warning`, `danger`) |
| **Numeric Display** | `VtsNumericDisplay` | `VtsNumericDisplay` | **Exact Parity** | JetBrains Mono tabular numeral rendering with explicit currency |
| **Confirm Dialog** | `ConfirmationDialog` | `ConfirmDialog` | **Full Parity** | Destructive / standard confirmation dialog |
| **Loading State** | `LoadingState` | `LoadingState` | **Full Parity** | Centered spinner with message |
| **Empty State** | `EmptyState` | `EmptyState` | **Full Parity** | Icon, headline, description, and action CTA |
| **Navigation Tabs** | `VtsTabBar` / `VtsPrimaryTabBar`| `VtsTabs` | **Full Parity** | Segmented navigation controls |
| **Screen Header** | `VtsPageHeader` | `PageHeader` | **Full Parity** | Screen title, subtitle, and action buttons |
| **Bottom Navigation** | `VtsBottomNavBar` | — | **Mobile-Specific** | Primary mobile navigation (76dp height, active pill) |
| **Table & Grid** | — | `VtsTable` / `VtsPagination` | **Web-Specific** | Desktop enterprise data grid with column headers & pagination |
| **Drawer Panel** | — | `VtsDrawer` | **Web-Specific** | Desktop slide-out drawer for inspecting details |
| **File Upload** | — | `VtsFileUpload` | **Web-Specific** | Drag-and-drop file upload target |
| **Alert / Toast** | `VtsAlertBanner` | `ToastProvider` / `useToast` | **Platform Difference**| Mobile uses inline banners & snackbars; Web uses toast notifications |
| **Theme Contract** | `VtsProductTheme` | `VtsProductThemeTokens` | **Exact Parity** | 6 brand tokens, 3-tier architecture, WCAG validation |

---

## 3. Detailed Architectural Differences

### 1. Selection & Pickers: Bottom Sheet vs Popover
- **Mobile (`VtsSelectField`)**: Screen real estate is limited, and thumb interaction is paramount. Tapping a select field opens an accessible bottom sheet with search filtering and large tap rows.
- **Web (`CustomSelect`)**: Desktop screens have ample space and mouse pointers. A compact popover dropdown menu appears directly beneath the input.

### 2. Navigation: Bottom Nav vs Sidebar
- **Mobile (`VtsBottomNavBar`)**: Bottom navigation bar provides instant thumb access to 3–5 primary product domains.
- **Web (Application Shell)**: Web applications typically utilize a responsive left sidebar or top app bar.

### 3. Data Presentation: Cards vs Tables
- **Mobile**: Dense tabular grids are unreadable on mobile screens. Mobile screens present records using stacked card surfaces (`AppSurface`, `VtsListGroupCard`).
- **Web (`VtsTable`)**: Desktop environments leverage wide aspect ratios to render high-density tables with resizable columns, sorting, pagination, and multi-row selection.

### 4. Feedback: Inline Error Recovery vs Toast Alerts
- **Mobile (`ErrorState`)**: When a network request fails on a mobile view, a full-pane `ErrorState` provides clear recovery context and an immediate "Retry" action.
- **Web (`useToast`)**: Web applications frequently use non-blocking toast notifications for mutation outcomes while preserving existing table/form states.
