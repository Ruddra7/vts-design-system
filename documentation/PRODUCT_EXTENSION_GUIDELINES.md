# VTS Design System — Product Extension Guidelines

This document outlines the strict architectural separation of concerns between core design system packages and product-specific application code.

---

## 1. Core Architectural Separation

The VTS ecosystem maintains a rigid boundary between presentation primitives and business domain logic:

```text
┌────────────────────────────────────────────────────────┐
│ Tier 1: VTS Core Design System                         │
│ • Domain-neutral UI primitives (Buttons, Inputs, Cards) │
│ • Semantic status primitives (neutral, info, etc.)      │
│ • Canonical numeric presentation (VtsNumericDisplay)   │
├────────────────────────────────────────────────────────┤
│ Tier 2: Product Theme Contract                         │
│ • 6 brand tokens (primary, hover, active, soft, etc.)  │
│ • WCAG 2.1 AA luminance validation                     │
├────────────────────────────────────────────────────────┤
│ Tier 3: Product Application Layer                      │
│ • Domain-convenience wrappers (MoneyText, MoneyDisplay)│
│ • Product-specific status mappers (StatusMapper)       │
├────────────────────────────────────────────────────────┤
│ Tier 4: Product Business Domain                        │
│ • Invoices, Work Orders, Dispatches, Bills, Expenses   │
│ • Domain status enums (PAID, DISPATCHED, DRAFT, etc.)  │
└────────────────────────────────────────────────────────┘
```

> **The Golden Rule**:
> *Generic VTS packages provide reusable presentation primitives. Products provide domain meaning.*

---

## 2. Explicit Prohibitions for Core Packages

To ensure `vts_ui_flutter` and `vts_ui_web` can be shared across all VTS products without bloat or conflicts:

1. **NO Business Domain Statuses**:
   Core packages must never contain entity-specific states (e.g. `PAID`, `APPROVED`, `DISPATCHED`, `UNPAID`, `OVERDUE`). Core components only accept the 5 canonical semantic variants (`neutral`, `info`, `success`, `warning`, `danger`).
2. **NO Hardcoded Currency Defaults**:
   Core numeric components (`VtsNumericDisplay`) must **NEVER** default to `INR`, `en_IN`, or `₹`. All currency codes and locales must be explicitly passed.
3. **NO Domain-Specific Entities**:
   Core packages must contain zero knowledge of invoices, tax rules (GST, TDS), imprest balances, purchase orders, or vehicle fleets.
4. **NO Hardcoded Brand Colors**:
   Core packages must not contain hex codes representing a specific product's brand identity (e.g. Finance blue `#0449D2`). All brand interactions must consume Tier 2 action tokens (`colorAction*` / `--vts-color-action-*`).

---

## 3. Product Extension Patterns

When developing a product application (e.g. Operations, GG, ViprasPlus), adhere to the following extension patterns:

### Pattern A: Domain Status Mapping

Products often have specialized business statuses. Rather than modifying `StatusBadge` or `Badge`, products create an application-layer mapper that maps business statuses to canonical `VtsStatusVariant` semantics:

#### Example: Operations Status Mapper
```typescript
// apps/operations/src/utils/opsStatusMapper.ts
import { type VtsStatusVariant } from 'vts_ui_web';

export function mapOpsStatusToVariant(status: string): VtsStatusVariant {
  switch (status.toUpperCase()) {
    case 'COMPLETED':
    case 'DELIVERED':
      return 'success';
    case 'EN_ROUTE':
    case 'DISPATCHED':
      return 'info';
    case 'DELAYED':
    case 'REQUIRES_MAINTENANCE':
      return 'warning';
    case 'CANCELLED':
    case 'BREAKDOWN':
      return 'danger';
    case 'PENDING':
    default:
      return 'neutral';
  }
}
```

```tsx
// Using the mapper in an Operations view
<Badge variant={mapOpsStatusToVariant(route.status)}>
  {route.status}
</Badge>
```

---

### Pattern B: Domain Numeric & Currency Wrappers

If a product operates predominantly in a specific regional currency or locale, it should author an application-layer wrapper around `VtsNumericDisplay` to provide local defaults:

#### Example: Operations Fleet Cost Wrapper (Flutter)
```dart
// apps/operations/lib/shared/widgets/ops_cost_display.dart
import 'package:flutter/material.dart';
import 'package:vts_ui_flutter/vts_ui_flutter.dart';

class OpsCostDisplay extends StatelessWidget {
  final dynamic amount;
  final VtsNumericSize size;
  final bool showSign;

  const OpsCostDisplay({
    super.key,
    required this.amount,
    this.size = VtsNumericSize.medium,
    this.showSign = false,
  });

  @override
  Widget build(BuildContext context) {
    // Encapsulate Operations domain default currency (e.g. USD / en_US)
    return VtsNumericDisplay(
      amount: amount,
      currency: 'USD',
      locale: 'en_US',
      size: size,
      showSign: showSign,
    );
  }
}
```

---

### Pattern C: Product Brand Theme Injection

Each product registers its brand identity at the application root:

```tsx
// apps/operations/src/theme/opsTheme.ts
import { createProductTheme } from 'vts_ui_web';

export const opsTheme = createProductTheme({
  primary: '#0F766E',   // Operations Teal
  onPrimary: '#FFFFFF', // Contrast validated text
});
```

The core components automatically style themselves with the product's brand without any changes to the design system packages.
