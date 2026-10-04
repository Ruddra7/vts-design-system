# VTS UI Flutter (`vts_ui_flutter`)

Canonical Flutter presentation primitives, design tokens, and theme contracts adhering to the **VTS Design System v1 Specification**.

---

## Purpose

`vts_ui_flutter` provides cross-product, domain-neutral presentation components, typography, layout, and styling tokens for Flutter applications across the VTS ecosystem (Finance, Operations, GG, ViprasPlus).

---

## Installation & Setup

Add `vts_ui_flutter` as a Git dependency in your Flutter app's `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  vts_ui_flutter:
    git:
      url: https://github.com/Ruddra7/vts-design-system.git
      path: packages/vts_ui_flutter
      ref: v1.0.0
```

---

## Quick Start & Theme Configuration

Initialize your application with `AppTheme.create()` and your product's canonical `VtsProductTheme`:

```dart
import 'package:flutter/material.dart';
import 'package:vts_ui_flutter/vts_ui_flutter.dart';

void main() {
  final productTheme = VtsProductTheme.create(
    primary: const Color(0xFF0F766E),   // Product primary brand
    onPrimary: const Color(0xFFFFFFFF), // Contrast-compliant text
  );

  runApp(
    MaterialApp(
      theme: AppTheme.create(productTheme: productTheme),
      home: const MyScreen(),
    ),
  );
}

class MyScreen extends StatelessWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const VtsAppBar(title: 'Overview'),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: PrimaryButton(
          label: 'Submit Action',
          onPressed: () {},
        ),
      ),
    );
  }
}
```

---

## Public API Overview

- **Theme & Tokens**: `AppColors`, `AppSpacing`, `AppRadius`, `AppElevation`, `AppDuration`, `AppTextStyles`, `AppTheme`, `VtsProductTheme`, `VtsActionColors`
- **Actions**: `PrimaryButton`, `SecondaryButton`, `DestructiveButton`, `VtsCompactButton`, `VtsButton`, `VtsTextButton`, `VtsIconButton`
- **Inputs**: `AppTextField`, `VtsSelectField`, `VtsDateField`, `VtsSearchBar`, `VtsTextArea`
- **Containers**: `AppSurface`, `VtsSectionCard`, `VtsListGroupCard`, `VtsStatCard`
- **Navigation**: `VtsAppBar`, `VtsBottomNavBar`, `VtsPageHeader`, `SectionHeader`, `VtsTabBar`, `VtsPrimaryTabBar`
- **Feedback & States**: `StatusBadge`, `VtsTag`, `VtsAlertBanner`, `ConfirmationDialog`, `VtsModalSheet`, `EmptyState`, `LoadingState`, `ErrorState`, `VtsIconBox`
- **Data & Numerics**: `VtsNumericDisplay` (requires explicit `currency` and `locale`), `Formatters`

---

## Architectural Rules

1. **Zero Product Knowledge**: This package contains **NO** Finance, Operations, or other product domain semantics.
2. **Decoupled Status Badges**: Contains only generic semantic variants (`neutral`, `info`, `success`, `warning`, `danger`). Business status mapping belongs strictly in product application code.
3. **Decoupled Numeric Display**: Requires explicit `currency` and `locale`. Contains **NO** hardcoded `INR`, `en_IN`, or `₹` defaults.
4. **Dependency Direction**: Products consume `vts_ui_flutter`. `vts_ui_flutter` NEVER consumes product or domain code.

---

## Deprecation & Compatibility Policy

Legacy aliases (e.g. `VtsPrimaryButton`, `AppIconButton`, `VtsBadge`, `FilterChipBar`) are marked with `@Deprecated` and scheduled for removal in **Phase 8** (standalone repository extraction).

---

## Semantic Versioning (SemVer) Policy

- **PATCH**: Bug fixes, documentation corrections, accessibility adjustments that do not modify public API signatures.
- **MINOR**: New optional components, optional constructor arguments, non-breaking utilities.
- **MAJOR**: Breaking API changes, required constructor alterations, token removal, or semantic status modifications.

---

## Documentation

Comprehensive design system guides are available in the repository documentation:
- [Getting Started](../../documentation/GETTING_STARTED.md)
- [Theming & Tokens](../../documentation/THEME_AND_TOKENS.md)
- [Component Catalog](../../documentation/COMPONENT_CATALOG.md)
- [UX Patterns](../../documentation/UX_PATTERNS.md)
- [Product Extension Guidelines](../../documentation/PRODUCT_EXTENSION_GUIDELINES.md)
- [Cross-Platform Parity](../../documentation/CROSS_PLATFORM_PARITY.md)
