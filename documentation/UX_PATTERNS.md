# VTS Design System — Canonical UX Patterns

This document describes the canonical user experience patterns and interaction workflows implemented across the VTS application ecosystem.

---

## 1. List / Search / Filter Pattern

The List pattern provides efficient scanning, filtering, and rapid item selection across large sets of records.

### Anatomy
```text
┌────────────────────────────────────────────────────────┐
│ Page Header (Title, Subtitle, Primary CTA)             │
├────────────────────────────────────────────────────────┤
│ Search Input (48dp height, instant clear button)       │
├────────────────────────────────────────────────────────┤
│ Filter Bar / Tab Bar (All, Active, Pending, Completed) │
├────────────────────────────────────────────────────────┤
│ List Container / Data Table                            │
│ ┌────────────────────────────────────────────────────┐ │
│ │ Record Row / Card                                  │ │
│ │ • Title & Key Identifiers                          │ │
│ │ • Status Badge (Success / Warning / etc.)          │ │
│ │ • Metric / Numeric Display (Tabular Mono)          │ │
│ └────────────────────────────────────────────────────┘ │
├────────────────────────────────────────────────────────┤
│ Pagination / Infinite Scroll                           │
└────────────────────────────────────────────────────────┘
```

### Behavioral Rules
1. **Debounce Search**: Search inputs must debounce text changes (typically 300ms) before querying network APIs.
2. **Clear Triggers**: Clear buttons must instantly reset search state without re-triggering unnecessary network roundtrips.
3. **Empty Filter States**: When filters return 0 items, render an inline `EmptyState` explaining that no matching records were found and offering a "Clear Filters" action.

---

## 2. Record Detail Pattern

The Record Detail pattern organizes complex record entities into an scannable, hierarchical summary.

### Anatomy
- **Header**: Back navigation button, entity title, entity code/ID, primary action buttons (Edit, Share, Export).
- **Summary Banner**: Key operational status badge and primary monetary or numerical figure (rendered via `VtsNumericDisplay`).
- **Section Cards**: Group related fields into modular containers (`VtsSectionCard` / `Card`) with distinct headers (e.g. "General Information", "Audit Trail", "Itemized Breakdown").
- **Activity & History**: Chronological log of status changes and user notes.

---

## 3. Forms & Data Entry Pattern

Forms emphasize clarity, touch precision, and unambiguous validation feedback.

### Behavioral Rules
1. **Touch Targets**: All interactive form fields and buttons must have a minimum height of 48dp on mobile devices.
2. **Inline Validation**:
   - Validation triggers on submit or on blur (never on initial focus).
   - Errors display immediately beneath the invalid field using `AppColors.danger` with an explanatory message.
   - Scrolling automatically focuses the first invalid input when submission fails.
3. **Progress & Submission**:
   - Primary action buttons must display a loading spinner (`isLoading = true`) and disable repeated clicks during pending network mutations.

---

## 4. Confirmation Pattern

Destructive, financial, or irreversible actions require explicit user confirmation.

### Rules
- Use `ConfirmationDialog` (Flutter) or `ConfirmDialog` (Web).
- Dialogs must clearly state:
  1. What entity is affected.
  2. The permanent consequence of the action.
  3. Action buttons: An explicit Destructive Button (e.g. "Delete Record") and a secondary "Cancel" button.

---

## 5. Loading, Empty, and Error States

Standardized states provide visual continuity during network roundtrips and edge conditions:

### Loading State (`LoadingState`)
- Displayed when fetching initial screen data.
- Shows a centered spinner with an optional contextual message (e.g. "Loading record details...").
- For small mutations, use inline button spinners rather than full-page loaders.

### Empty State (`EmptyState`)
- Displayed when a list or collection has 0 items.
- Must feature:
  - An illustrative icon (neutral/muted tint).
  - A clear headline explaining that no items exist.
  - A helpful description suggesting next steps.
  - An optional primary CTA (e.g. "Create First Item").

### Error State (`ErrorState`)
- Displayed when an unrecoverable network or server error prevents screen rendering.
- Must feature a user-friendly error explanation and a primary "Retry" button.

---

## 6. Notification & Feedback Pattern

- **Transient Success / Info**: Use lightweight toasts (`useToast`) on Web or snackbars on mobile. Do not block the screen.
- **Persistent Critical Alerts**: Use inline dismissible alert banners (`VtsAlertBanner`) pinned to the top of the relevant container.
- **Color Discipline**: Toasts and banners must strictly adhere to the Status Firewall (`success`, `warning`, `danger`, `info`).

---

## 7. Navigation Architecture

Navigation is tailored to platform-idiomatic conventions while sharing identical information architecture:

### Mobile Navigation (Flutter)
- **Top Bar**: `VtsAppBar` with contextual back navigation and title.
- **Bottom Bar**: `VtsBottomNavBar` with 3–5 top-level destinations (e.g., Home, Records, Approvals, More).
- **Transient Views**: Modal bottom sheets (`VtsModalSheet`) for creation forms, filters, and picker sheets.

### Web Navigation (React)
- **Top Bar**: Organization/workspace switcher, user menu, global search.
- **Side Navigation**: Collapsible sidebar with hierarchical application modules.
- **Transient Views**: Modals (`Modal`) for short confirmations; slide-out drawers (`VtsDrawer`) for detailed inspection panels.
