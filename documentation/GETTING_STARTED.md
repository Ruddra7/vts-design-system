# Getting Started with VTS Design System v1

The **VTS Design System** provides canonical, cross-product UI presentation primitives, design tokens, and theme contracts for all applications in the VTS ecosystem (including Finance, Operations, GG, and ViprasPlus).

---

## Architecture Overview

The system is structured as a 3-tier token and component hierarchy:

```text
Tier 1: Product Theme
    ├── Primary CTA & interaction brand colors (6 canonical tokens)
    └── Accessibility contract (WCAG 2.1 AA luminance validation)
         ↓
Tier 2: Semantic Action Layer
    ├── Flutter: VtsActionColors & VtsThemeData
    └── Web: --vts-color-action-* CSS Custom Properties
         ↓
Tier 3: Generic UI Components
    ├── Buttons, Form Inputs, Cards, Layout Surfaces
    ├── Decoupled Status Badges (neutral, info, success, warning, danger)
    └── Decoupled Numeric Display (requires explicit currency & locale)
```

---

## 1. Flutter Integration (`vts_ui_flutter`)

### Package Installation

Add `vts_ui_flutter` as a Git dependency in your Flutter application's `pubspec.yaml`:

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

*(For local repository development, a path dependency `path: <path-to>/vts-design-system/packages/vts_ui_flutter` may also be used.)*

### Importing Components

Import the canonical top-level barrel in your Dart files:

```dart
import 'package:vts_ui_flutter/vts_ui_flutter.dart';
```

### Configuring & Registering a Product Theme

Each product application registers its brand theme at the application root. The theme is validated at initialization to guarantee WCAG 2.1 AA contrast compliance.

```dart
import 'package:flutter/material.dart';
import 'package:vts_ui_flutter/vts_ui_flutter.dart';

// 1. Define your product's canonical brand theme
final myProductTheme = VtsProductTheme.create(
  primary: const Color(0xFF0F766E),   // Product brand primary (teal)
  onPrimary: const Color(0xFFFFFFFF), // Text on primary (≥ 4.5:1)
  // Optional overrides (automatically derived if omitted):
  // primaryHover: Color(...),
  // primaryActive: Color(...),
  // primarySoft: Color(...),
  // onPrimarySoft: Color(...),
);

// 2. Inject into AppTheme.create() at the root of your MaterialApp
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Operations Hub',
      theme: AppTheme.create(productTheme: myProductTheme),
      home: const HomeScreen(),
    );
  }
}
```

### Using VTS Primitives in Flutter

```dart
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const VtsAppBar(
        title: 'Operations Dashboard',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VtsPageHeader(
              title: 'Dispatch Overview',
              subtitle: 'Manage and review active fleet dispatches.',
            ),
            const SizedBox(height: AppSpacing.md),

            // Base Card Surface
            AppSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Route #1042', style: TextStyle(fontWeight: FontWeight.bold)),
                      StatusBadge(
                        label: 'Active',
                        variant: VtsStatusVariant.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const VtsNumericDisplay(
                    amount: 450.75,
                    currency: 'USD',
                    locale: 'en_US',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PrimaryButton(
                    label: 'Assign Driver',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 2. Web Integration (`@ruddra7/vts-ui-web`)

### Package Installation

`@ruddra7/vts-ui-web` is published privately via GitHub Packages.

#### 1. Configure Registry & Token Authentication

Create or update `.npmrc` in your consuming application's root directory:

```ini
@ruddra7:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}
```

Set your GitHub Personal Access Token (`read:packages` scope) in your shell environment:

```bash
export NODE_AUTH_TOKEN="ghp_yourTokenHere"
```

#### 2. Install Package

```bash
npm install @ruddra7/vts-ui-web
```

Or declare it directly in your application's `package.json`:

```json
{
  "dependencies": {
    "@ruddra7/vts-ui-web": "^1.0.2",
    "lucide-react": ">=0.400.0",
    "react": "^18.0.0 || ^19.0.0",
    "react-dom": "^18.0.0 || ^19.0.0"
  }
}
```

### Required Stylesheet Import

`@ruddra7/vts-ui-web` provides its own official, canonical stylesheet covering all primitives, form inputs, status firewall tokens, modals, tables, and states.

Import the stylesheet once at your application's root entry point:

```tsx
import '@ruddra7/vts-ui-web/styles.css';
```

### Importing Components & Providers

Import components and hooks from the package:

```tsx
import {
  VtsThemeProvider,
  createProductTheme,
  Button,
  Card,
  Badge,
  VtsNumericDisplay,
} from '@ruddra7/vts-ui-web';
```

### Configuring & Registering a Product Theme

Wrap your React tree with `<VtsThemeProvider>` at the application entry point:

```tsx
import React from 'react';
import ReactDOM from 'react-dom/client';
import '@ruddra7/vts-ui-web/styles.css';
import { VtsThemeProvider, createProductTheme } from '@ruddra7/vts-ui-web';
import App from './App';

// 1. Create compliant theme tokens
const opsProductTheme = createProductTheme({
  primary: '#0F766E',   // Product brand primary
  onPrimary: '#FFFFFF', // High-contrast text
});

// 2. Wrap root with VtsThemeProvider
ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <VtsThemeProvider theme={opsProductTheme}>
      <App />
    </VtsThemeProvider>
  </React.StrictMode>
);
```

### CSS Variables & Theming Behavior

`<VtsThemeProvider>` automatically injects Tier 2 semantic action variables and the canonical Info status firewall into `:root`:

```css
:root {
  --vts-color-action-primary: #0F766E;
  --vts-color-action-primary-hover: #0E665F;
  --vts-color-action-primary-active: #0C5650;
  --vts-color-action-primary-soft: #E7F1F0;
  --vts-color-content-on-primary: #FFFFFF;
  --vts-color-content-on-primary-soft: #0F766E;

  /* Immutable Status Firewall */
  --vts-color-status-info: #0284C7;
  --vts-color-status-info-text: #0369A1;
  --vts-color-status-info-surface: #F0F9FF;
  --vts-color-status-info-border: #BAE6FD;
}
```

### Using VTS Primitives in Web

```tsx
import React from 'react';
import {
  Button,
  Card,
  Badge,
  VtsNumericDisplay,
  PageHeader,
} from '@ruddra7/vts-ui-web';

export function DispatchView() {
  return (
    <div className="container">
      <PageHeader
        title="Dispatch Overview"
        subtitle="Manage and review active fleet dispatches."
        actions={
          <Button variant="primary" onClick={() => alert('New Route')}>
            Create Route
          </Button>
        }
      />

      <Card>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <h3>Route #1042</h3>
          <Badge variant="success">Completed</Badge>
        </div>

        <div style={{ marginTop: '1rem' }}>
          <VtsNumericDisplay
            amount={1250.00}
            currency="USD"
            locale="en-US"
            size="lg"
            weight={700}
          />
        </div>
      </Card>
    </div>
  );
}
```

---

## 3. Neutral Fallback Behavior

If an application is initialized without a product theme (or `theme` is omitted), the system automatically defaults to the **VTS Neutral Fallback**:

```text
primary:       #0F172A (Deep Slate)
primaryHover:  #1E293B
primaryActive: #334155
primarySoft:   #F1F5F9
onPrimary:     #FFFFFF
onPrimarySoft: #0F172A
```

This guarantees that unbranded tools, administrative consoles, and micro-frontends maintain full WCAG accessibility without runtime crashes.
