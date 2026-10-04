# VTS Design System

The official reusable VTS Design System implementation across Flutter and React/Web platforms.

> The VTS Design System provides a consistent design language across VTS products while allowing each product to maintain its own brand identity.

## Packages

This repository hosts the canonical cross-platform UI packages:

| Package | Platform | Path | Description |
|---|---|---|---|
| `vts_ui_flutter` | Flutter / Mobile | `packages/vts_ui_flutter` | Primitives, widgets, and theming for Flutter applications |
| `vts_ui_web` | React / Web | `packages/vts_ui_web` | Components, hooks, and theming for React applications |

## Architecture

The VTS Design System enforces strict architectural separation:

```text
VTS Core
   ↓
Product Theme Contract
   ↓
Semantic Action Layer
   ↓
Platform UI
   ↓
Product Applications
```

1. **VTS Core**: Immutable design foundations including 4pt/8pt spatial grid, 12-column layout grid, elevation tokens, and cross-product typography scale.
2. **Product Theme Contract**: Standardized contract (`VtsProductTheme`) providing 6 brand semantic tokens (`brand.primary`, `primaryHover`, `primaryActive`, `primarySoft`, `onPrimary`, `onPrimarySoft`) with neutral fallback and firewall-protected status tokens (`success`, `warning`, `error`, `info`).
3. **Semantic Action Layer**: Generic action semantics (`primary`, `secondary`, `danger`, `ghost`) derived dynamically from the active theme.
4. **Platform UI**: Dual-platform UI primitives sharing 100% conceptual parity between Flutter and React.
5. **Product Applications**: Concrete products (Finance, Operations, GG, ViprasPlus, E-commerce) that consume the system by configuring their unique Product Theme.

## Documentation

Full design system specifications, guidelines, and API catalogs are maintained under `documentation/`:

- [Getting Started](documentation/GETTING_STARTED.md) — Quickstart guides for Flutter and Web consumers.
- [Theme & Tokens](documentation/THEME_AND_TOKENS.md) — Core tokens, Product Theme Contract, and semantic color firewall.
- [Component Catalog](documentation/COMPONENT_CATALOG.md) — Comprehensive catalog of 20+ Flutter and React primitives.
- [UX Patterns](documentation/UX_PATTERNS.md) — Reusable patterns for navigation, headers, tables, dialogs, forms, and states.
- [Product Extension Guidelines](documentation/PRODUCT_EXTENSION_GUIDELINES.md) — Rules for onboarding new products without system pollution.
- [Cross-Platform Parity](documentation/CROSS_PLATFORM_PARITY.md) — Detailed mapping of components, tokens, and props across Flutter and Web.

## Historical Provenance

- **Source baseline**: `vts-fin` Phase 7 (`6d8839f`)
- **Extraction Phase**: Phase 8 Standalone Repository Extraction
