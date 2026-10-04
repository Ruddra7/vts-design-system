# VTS Design System — Component Catalog

This document provides a comprehensive reference for all public, domain-neutral UI primitives exported by `vts_ui_flutter` and `vts_ui_web`.

---

## 1. Actions

### Button / PrimaryButton / VtsButton

Variant-driven interactive buttons adhering to WCAG touch targets (min 48dp on mobile).

| Platform | Canonical Export | Description |
| :--- | :--- | :--- |
| **Flutter** | `PrimaryButton`, `SecondaryButton`, `DestructiveButton`, `VtsButton` | Dedicated classes and unified variant primitive |
| **Web** | `Button` | Standard variant-driven button primitive |

- **Variants**: `primary`, `secondary` (outlined), `destructive` / `danger`, `compact`
- **States**: `default`, `hover`, `active`, `loading` (shows spinner and locks interactions), `disabled`
- **Accessibility**: Enforces minimum touch target (48dp height on Flutter; padded hit target on Web). Exposes `button` semantic role.

#### Flutter Example
```dart
PrimaryButton(
  label: 'Save Changes',
  isLoading: false,
  icon: Icons.check,
  onPressed: () => handleSave(),
)
```

#### Web Example
```tsx
<Button variant="primary" isLoading={false} onClick={handleSave}>
  Save Changes
</Button>
```

---

### IconButton / VtsIconButton

Compact button for iconography, toolbar actions, and close triggers with guaranteed minimum 48dp hit bounds.

| Platform | Canonical Export | Description |
| :--- | :--- | :--- |
| **Flutter** | `VtsIconButton` | Padded touch-target icon button |
| **Web** | `IconButton` | Padded touch-target icon button |

- **Variants**: `primary`, `secondary`, `ghost`, `outline`
- **Accessibility**: Requires `tooltip` (Flutter) or `aria-label` (Web) for screen readers.

---

## 2. Form Inputs

### Text Input (`AppTextField` / `VtsInput` / `InputField`)

Single-line and numerical text input fields with floating/fixed labels and inline validation errors.

| Platform | Canonical Export | Description |
| :--- | :--- | :--- |
| **Flutter** | `AppTextField` | Complete field with label, error text, and prefix/suffix |
| **Web** | `VtsInput` & `InputField` | `VtsInput` is raw element; `InputField` wraps label & error |

- **States**: `default`, `focus` (brand ring $\ge 3:1$), `error` (danger border), `disabled`

#### Flutter Example
```dart
AppTextField(
  label: 'Document Title',
  hintText: 'Enter title...',
  controller: _controller,
  errorText: _errorMessage,
)
```

#### Web Example
```tsx
<InputField
  label="Document Title"
  placeholder="Enter title..."
  value={title}
  onChange={(e) => setTitle(e.target.value)}
  error={errorMessage}
/>
```

---

### Dropdown Select (`VtsSelectField` / `CustomSelect` / `SelectField`)

Dropdown selection supporting option search, clearable values, and custom rendering.

| Platform | Canonical Export | Paradigm |
| :--- | :--- | :--- |
| **Flutter** | `VtsSelectField<T>` | Mobile bottom sheet modal picker |
| **Web** | `CustomSelect` / `SelectField` | Desktop popover dropdown menu |

- **Accessibility**: Keyboard navigable; options expose proper ARIA roles (`listbox`, `option`).

---

### Date Picker (`VtsDateField` / `VtsDatePicker`)

Date and date-range selection control.

| Platform | Canonical Export | Paradigm |
| :--- | :--- | :--- |
| **Flutter** | `VtsDateField` | Triggers platform date picker dialog |
| **Web** | `VtsDatePicker` | Inline/popover calendar with month/year navigation |

---

### Search Input (`VtsSearchBar` / `VtsSearchInput`)

Domain-neutral search input featuring debounced callbacks and instant clear button.

| Platform | Canonical Export | Description |
| :--- | :--- | :--- |
| **Flutter** | `VtsSearchBar` | 48dp mobile search bar with clear button |
| **Web** | `VtsSearchInput` | Clearable search input |

---

### Selection Controls (`VtsCheckbox`, `VtsRadio`, `VtsSwitch`)

Binary and multi-option selection primitives.

| Component | Web Export | Description |
| :--- | :--- | :--- |
| **Checkbox** | `VtsCheckbox` | Accessible checked, unchecked, indeterminate |
| **Radio** | `VtsRadio`, `VtsRadioGroup` | Mutually exclusive grouped options |
| **Switch** | `VtsSwitch` | Instant-toggle activation control |

---

## 3. Containers & Layout

### Surface Card (`AppSurface` / `Card`)

Base container providing 12dp border radius, 1dp border (`#E2E8F0`), and pure white surface background.

| Platform | Canonical Export |
| :--- | :--- |
| **Flutter** | `AppSurface`, `VtsSectionCard`, `VtsListGroupCard` |
| **Web** | `Card` |

---

### Stat / Metric Card (`VtsStatCard` / `StatCard`)

Executive metric card supporting numerical display, subtitle, and positive/negative/neutral trend badges.

| Platform | Canonical Export |
| :--- | :--- |
| **Flutter** | `VtsStatCard` |
| **Web** | `StatCard` |

#### Web Example
```tsx
<StatCard
  title="Active Work Orders"
  value="1,420"
  subtitle="vs last month"
  trend={{ value: "+12.4%", direction: "up" }}
  variant="default"
/>
```

---

## 4. Navigation

### Tabs (`VtsTabBar` / `VtsPrimaryTabBar` / `VtsTabs`)

Segmented navigation tabs supporting active pill/underline indicators and badge counts.

| Platform | Canonical Export | Description |
| :--- | :--- | :--- |
| **Flutter** | `VtsTabBar`, `VtsPrimaryTabBar` | Segmented and elevated primary tab bars |
| **Web** | `VtsTabs` | Segmented tab bar with tab item configuration |

---

### Page Header (`VtsPageHeader` / `PageHeader`)

Canonical screen header displaying display title, subtitle description, and action buttons.

| Platform | Canonical Export |
| :--- | :--- |
| **Flutter** | `VtsPageHeader` |
| **Web** | `PageHeader` |

---

### Mobile Navigation Bar (`VtsBottomNavBar`)

- **Platform**: Flutter only (mobile layout).
- **Specs**: Guaranteed 76dp height, active pill indicator using `colorActionPrimarySoft`, labeled icons.

---

## 5. Feedback & Indicators

### Status Badge (`StatusBadge` / `Badge`)

Renders the 5 canonical semantic status variants (`neutral`, `info`, `success`, `warning`, `danger`).

| Platform | Canonical Export | Variants |
| :--- | :--- | :--- |
| **Flutter** | `StatusBadge` | `neutral`, `info`, `success`, `warning`, `danger` |
| **Web** | `Badge` | `neutral`, `info`, `success`, `warning`, `danger` |

- **Rule**: Does not rely on color alone; supports optional leading icon and explicit ARIA/Semantics.

#### Flutter Example
```dart
StatusBadge(
  label: 'Approved',
  variant: VtsStatusVariant.success,
  icon: Icons.check_circle_outline,
)
```

---

### Confirmation Dialog (`ConfirmationDialog` / `ConfirmDialog`)

Modal dialog requiring explicit user confirmation before destructive or irreversible actions.

| Platform | Canonical Export |
| :--- | :--- |
| **Flutter** | `ConfirmationDialog` |
| **Web** | `ConfirmDialog` |

---

### Empty, Loading, and Error States

Standardized system feedback placeholders for network latency, empty data sets, and server errors.

| State | Flutter Export | Web Export | Description |
| :--- | :--- | :--- | :--- |
| **Empty** | `EmptyState` | `EmptyState` | Icon, title, description, and action CTA |
| **Loading** | `LoadingState` | `LoadingState` | Centered spinner with message |
| **Error** | `ErrorState` | Toast / Inline | Mobile-specific full-pane retry state |

---

## 6. Data Presentation

### Decoupled Numeric Display (`VtsNumericDisplay`)

Canonical presentation primitive for monetary amounts and numerical data. Requires explicit currency and locale configuration.

| Platform | Canonical Export | Description |
| :--- | :--- | :--- |
| **Flutter** | `VtsNumericDisplay` | JetBrains Mono tabular numeral renderer |
| **Web** | `VtsNumericDisplay` | JetBrains Mono tabular numeral renderer |

- **Required Props**: `amount`, `currency`, `locale`
- **Optional Props**: `precision`, `symbol`, `size`, `compact`, `showSign`

---

### Web Tabular Data (`VtsTable`, `VtsPagination`, `VtsFilterBar`)

- **Platform**: Web only.
- Compound table components for desktop enterprise data grids.

---

## 7. Deprecated & Compatibility APIs

The following APIs are kept for backward compatibility and scheduled for removal in Phase 8:

| Deprecated Symbol | Package | Canonical Replacement |
| :--- | :--- | :--- |
| `VtsPrimaryButton` | Flutter | `PrimaryButton` or `VtsButton` |
| `VtsSecondaryButton` | Flutter | `SecondaryButton` or `VtsButton` |
| `VtsDangerButton` | Flutter | `DestructiveButton` or `VtsButton` |
| `AppIconButton` | Flutter | `VtsIconButton` |
| `VtsSectionHeader` | Flutter | `SectionHeader` |
| `VtsStatusBadge` | Flutter / Web | `StatusBadge` (Flutter) / `Badge` (Web) |
| `VtsBadge` | Flutter / Web | `StatusBadge` (Flutter) / `Badge` (Web) |
| `VtsStatusChip` | Flutter / Web | `StatusBadge` (Flutter) / `Badge` (Web) |
| `FilterChipBar` | Flutter | `VtsTabBar` |
