# VTS Design System — Theming & Tokens Architecture

This document defines the canonical token architecture, color contracts, mathematical derivation rules, and accessibility constraints for the VTS Design System.

---

## 1. Architectural Model

The design system separates concerns into three distinct tiers:

```text
Tier 1: Product Theme Contract
    └── High-level brand identity injected by applications (e.g. Finance Blue, Ops Teal)
         ↓
Tier 2: Semantic Action Layer
    └── Abstracted action & content tokens bridging brand into presentation logic
         ↓
Tier 3: Generic UI Components
    └── Reusable widgets consuming action tokens and immutable status primitives
```

---

## 2. Tier 1 — Canonical Product Theme Contract

Each product application provides up to six canonical tokens adhering to the frozen Phase 5 specification:

| Token | Requirement | Description | Default / Derivation Rule |
| :--- | :--- | :--- | :--- |
| `primary` | **Required** | Core brand color; primary interactive CTA background | None (provided by application) |
| `onPrimary` | **Required** | Foreground text and iconography on `primary` | None (must achieve $\ge 4.5:1$ contrast) |
| `primaryHover` | Optional | Hover state background for pointer devices | `mix(primary, #000000, 8%)` |
| `primaryActive` | Optional | Active / pressed state background | `mix(primary, #000000, 16%)` |
| `primarySoft` | Optional | Tinted surface for selected rows, badges, or chips | `10% primary` over `#FFFFFF` canvas |
| `onPrimarySoft` | Optional | Guaranteed accessible text/icon color on `primarySoft` | Two-step fallback resolution algorithm |

### Deterministic Derivation Rules

When optional tokens are omitted from `VtsProductTheme.create()` or `createProductTheme()`, the system derives them automatically:

1. **`primaryHover`**: Darkens `primary` by 8% against black.
2. **`primaryActive`**: Darkens `primary` by 16% against black.
3. **`primarySoft`**: Renders `primary` at 10% opacity over an opaque white (`#FFFFFF`) canvas.
4. **`onPrimarySoft`**: Resolved via the **Two-Step Fallback Algorithm**:
   - **Step 1**: Test if `primary` on `primarySoft` achieves WCAG 2.1 AA ($\ge 4.5:1$). If valid, use `primary`.
   - **Step 2**: If invalid, fall back to high-contrast dark neutral `#0F172A`.
   - **Step 3**: If an explicit override is supplied, it must independently satisfy $\ge 4.5:1$.

> **Crucial Rule**: *Derivation is a default, not a guarantee.* All derived and explicit colors are mathematically validated.

---

## 3. Tier 2 — Semantic Action Layer

Generic UI components never read `brand.primary` directly. Instead, they consume Tier 2 action tokens:

### Token Mapping Bridge

| Tier 1 Brand Token | Flutter Semantic Action | Web CSS Custom Property |
| :--- | :--- | :--- |
| `primary` | `theme.colorActionPrimary` | `--vts-color-action-primary` |
| `primaryHover` | `theme.colorActionPrimaryHover` | `--vts-color-action-primary-hover` |
| `primaryActive` | `theme.colorActionPrimaryActive` | `--vts-color-action-primary-active` |
| `primarySoft` | `theme.colorActionPrimarySoft` | `--vts-color-action-primary-soft` |
| `onPrimary` | `theme.colorContentOnPrimary` | `--vts-color-content-on-primary` |
| `onPrimarySoft` | `theme.colorContentOnPrimarySoft`| `--vts-color-content-on-primary-soft` |

---

## 4. Status Firewall (Immutable Semantic Status)

A cornerstone architectural rule of VTS is the **Status Firewall**:

> **Product branding MUST NEVER alter semantic status colors.**

Semantic status conveys universal operational state across the organization. Success must mean success, danger must mean danger, and info must mean info regardless of product identity.

### The Five Canonical Semantic Statuses

| Variant | Meaning / Context | Base Hex | Surface Hex | Border Hex | Text Hex |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`neutral`** | Draft, Inactive, Archived | `#64748B` | `#F8FAFC` | `#E2E8F0` | `#0F172A` |
| **`info`** | Issued, In Review, Open | `#0284C7` | `#F0F9FF` | `#BAE6FD` | `#0369A1` |
| **`success`** | Completed, Confirmed, Settled | `#16A34A` | `#F0FDF4` | `#BBF7D0` | `#16A34A` |
| **`warning`** | In Progress, Pending, Partial | `#D97706` | `#FFFBEB` | `#FDE68A` | `#D97706` |
| **`danger`** | Critical, Failed, Rejected | `#DC2626` | `#FEF2F2` | `#FECACA` | `#DC2626` |

### The Info Firewall

To prevent blue-branded products (such as Finance `#0449D2`) from conflating product identity with informational notices:
- Canonical `info` is strictly pinned to Sky Blue (`#0284C7` / `#0369A1` / `#F0F9FF` / `#BAE6FD`).
- Theme registration never overwrites `--vts-color-status-info*`.

---

## 5. VTS Core Design Tokens

### Neutrals & Surfaces

- **Canvas Background**: `#F8FAFC` (Slate 50)
- **Card Surface**: `#FFFFFF` (White)
- **Elevated Surface**: `#F1F5F9` (Slate 100)
- **Standard Border**: `#E2E8F0` (Slate 200, 1.0dp)
- **Strong Border**: `#CBD5E1` (Slate 300, 1.0dp)
- **Text Primary**: `#0F172A` (Slate 900)
- **Text Secondary**: `#64748B` (Slate 500)
- **Text Disabled**: `#94A3B8` (Slate 400)

### Spacing Scale (4dp Grid)

```text
xs:  4dp   (tight padding, icon spacing)
sm:  8dp   (inline gaps, chip padding)
md:  12dp  (standard input padding, card gap)
lg:  16dp  (card body padding, page gutters)
xl:  20dp  (section headers)
xl2: 24dp  (modal padding)
xl3: 32dp  (page-level vertical rhythm)
xl4: 48dp  (hero spacing, minimum tap target)
```

### Corner Radius Scale

```text
xs:   4dp   (buttons, badges, inputs)
sm:   8dp   (chips, dialogs)
md:   12dp  (cards, modal sheets)
lg:   16dp  (large containers)
full: 999dp (pill badges, circular avatars)
```

### Elevation Scale

```text
none:   0dp shadow
low:    1dp shadow (subtle card elevation)
medium: 4dp shadow (popovers, dropdowns)
high:   8dp shadow (modals, bottom sheets)
```

### Typography

- **UI Copy & Headings**: **Plus Jakarta Sans**
  - Display: 28sp / Bold (-0.5 tracking)
  - Headings: 18sp–22sp / Bold (-0.3 tracking)
  - Body: 14sp–15sp / Regular & Medium
  - Labels: 12sp–13sp / SemiBold
- **Financial & Tabular Numerals**: **JetBrains Mono**
  - Used strictly for monetary amounts, tabular data, and metrics.
  - Ensures monospaced numeric column alignment.

---

## 6. Accessibility & Contrast Validation Math

Every theme created using `VtsProductTheme.create()` or `createProductTheme()` is validated against WCAG 2.1 AA luminance standards:

### Mathematical Formulas

1. **sRGB Linearization**:
   $$V_{\text{linear}} = \begin{cases} \frac{V}{12.92} & V \le 0.03928 \\ \left(\frac{V + 0.055}{1.055}\right)^{2.4} & V > 0.03928 \end{cases}$$

2. **Relative Luminance**:
   $$L = 0.2126 R_{\text{linear}} + 0.7152 G_{\text{linear}} + 0.0722 B_{\text{linear}}$$

3. **Contrast Ratio**:
   $$\text{Ratio} = \frac{\max(L_1, L_2) + 0.05}{\min(L_1, L_2) + 0.05}$$

### Enforced Contract Assertions

- $\text{Contrast}(\text{onPrimary}, \text{primary}) \ge 4.5:1$ (Standard text contrast)
- $\text{Contrast}(\text{onPrimarySoft}, \text{primarySoft}) \ge 4.5:1$ (Soft text contrast)
- $\text{Contrast}(\text{primary}, \text{canvas}) \ge 3.0:1$ (Graphical UI components)

### Environment Behavior

- **Development / Test**: Throws fatal `VtsThemeConfigurationException` (Flutter) or `VtsThemeConfigurationError` (Web) on any contrast failure.
- **Production**: Gracefully defaults to an accessible high-contrast monochrome fallback while logging diagnostic warnings.
