import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vts_ui_flutter/vts_ui_flutter.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.light,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('vts_ui_flutter Generic Primitives', () {
    testWidgets('PrimaryButton renders label and triggers onPressed', (tester) async {
      var pressed = false;
      await tester.pumpWidget(_wrap(
        PrimaryButton(
          label: 'Save Changes',
          onPressed: () => pressed = true,
        ),
      ));

      expect(find.text('Save Changes'), findsOneWidget);
      await tester.tap(find.text('Save Changes'));
      expect(pressed, isTrue);
    });

    testWidgets('StatusBadge renders semantic variants domain-neutrally', (tester) async {
      for (final variant in VtsStatusVariant.values) {
        await tester.pumpWidget(_wrap(
          StatusBadge(
            label: variant.name.toUpperCase(),
            variant: variant,
          ),
        ));

        expect(find.text(variant.name.toUpperCase()), findsOneWidget);
      }
    });

    testWidgets('VtsNumericDisplay formats with explicit currency and locale', (tester) async {
      await tester.pumpWidget(_wrap(
        const VtsNumericDisplay(
          amount: 1500000,
          currency: 'USD',
          locale: 'en_US',
        ),
      ));

      expect(find.textContaining('1,500,000'), findsOneWidget);
    });

    testWidgets('VtsStatCard renders neutral metrics', (tester) async {
      await tester.pumpWidget(_wrap(
        const VtsStatCard(
          label: 'Active Users',
          value: '42',
          icon: Icons.people,
        ),
      ));

      expect(find.text('Active Users'), findsOneWidget);
      expect(find.text('42'), findsOneWidget);
      expect(find.byIcon(Icons.people), findsOneWidget);
    });

    testWidgets('EmptyState displays title, subtitle, and action', (tester) async {
      var acted = false;
      await tester.pumpWidget(_wrap(
        EmptyState(
          title: 'No Data Found',
          subtitle: 'Try changing your search parameters.',
          action: ElevatedButton(
            onPressed: () => acted = true,
            child: const Text('Reset'),
          ),
        ),
      ));

      expect(find.text('No Data Found'), findsOneWidget);
      expect(find.text('Try changing your search parameters.'), findsOneWidget);
      await tester.tap(find.text('Reset'));
      expect(acted, isTrue);
    });

    testWidgets('LoadingState renders circular indicator', (tester) async {
      await tester.pumpWidget(_wrap(
        const LoadingState(message: 'Loading records...'),
      ));

      expect(find.text('Loading records...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('ErrorState displays message and retry button', (tester) async {
      var retried = false;
      await tester.pumpWidget(_wrap(
        ErrorState(
          title: 'Connection Lost',
          message: 'Unable to connect to service.',
          retryLabel: 'Try Again',
          onRetry: () => retried = true,
        ),
      ));

      expect(find.text('Connection Lost'), findsOneWidget);
      expect(find.text('Unable to connect to service.'), findsOneWidget);
      await tester.tap(find.text('Try Again'));
      expect(retried, isTrue);
    });

    testWidgets('VtsOrganizationCard renders generic tax and registration identifiers', (tester) async {
      await tester.pumpWidget(_wrap(
        const VtsOrganizationCard(
          name: 'Acme Corporation',
          code: 'ACM',
          baseCurrency: 'USD',
          status: 'ACTIVE',
          taxId: 'US-EIN-123456789',
          taxIdLabel: 'EIN',
          secondaryId: 'REG-98765',
          secondaryIdLabel: 'Registration No',
        ),
      ));

      expect(find.text('Acme Corporation'), findsOneWidget);
      expect(find.text('Code: ACM · Base: USD'), findsOneWidget);
      expect(find.text('EIN'), findsOneWidget);
      expect(find.text('US-EIN-123456789'), findsOneWidget);
      expect(find.text('Registration No'), findsOneWidget);
      expect(find.text('REG-98765'), findsOneWidget);
    });
  });

  group('VtsProductTheme Contract & Resolution', () {
    test('creates explicit theme without errors', () {
      final theme = VtsProductTheme.create(
        primary: const Color(0xFF0449D2),
        primaryHover: const Color(0xFF0336A8),
        primaryActive: const Color(0xFF022578),
        primarySoft: const Color(0xFFEFF6FF),
        onPrimary: const Color(0xFFFFFFFF),
        onPrimarySoft: const Color(0xFF0449D2),
      );

      expect(theme.primary, const Color(0xFF0449D2));
      expect(theme.primaryHover, const Color(0xFF0336A8));
      expect(theme.primaryActive, const Color(0xFF022578));
      expect(theme.primarySoft, const Color(0xFFEFF6FF));
      expect(theme.onPrimary, const Color(0xFFFFFFFF));
      expect(theme.onPrimarySoft, const Color(0xFF0449D2));
    });

    test('derives optional tokens deterministically and safely', () {
      final theme = VtsProductTheme.create(
        primary: const Color(0xFF0449D2),
        onPrimary: const Color(0xFFFFFFFF),
      );

      expect(theme.primary, const Color(0xFF0449D2));
      expect(theme.onPrimary, const Color(0xFFFFFFFF));
      // Derived hover is darkened by 8%
      expect(theme.primaryHover, isNotNull);
      // Derived active is darkened by 16%
      expect(theme.primaryActive, isNotNull);
      // Derived soft is 10% opacity over white
      expect(theme.primarySoft, isNotNull);
      // Contrast of onPrimarySoft against primarySoft must be >= 4.5:1
      final contrast = VtsProductTheme.calculateContrastRatio(theme.onPrimarySoft, theme.primarySoft);
      expect(contrast, greaterThanOrEqualTo(4.5));
    });

    test('validates accessibility and throws exception on insufficient contrast in dev mode', () {
      expect(
        () => VtsProductTheme.create(
          primary: const Color(0xFFFFFFFF),
          onPrimary: const Color(0xFFFFFFFF), // 1:1 contrast ratio!
        ),
        throwsA(isA<VtsThemeConfigurationException>()),
      );
    });

    testWidgets('resolves theme via BuildContext extensions', (tester) async {
      final customTheme = VtsProductTheme.create(
        primary: const Color(0xFF0449D2),
        onPrimary: const Color(0xFFFFFFFF),
      );

      late VtsProductTheme resolvedTheme;
      late VtsActionColors resolvedActions;

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.create(productTheme: customTheme),
        home: Builder(builder: (context) {
          resolvedTheme = context.vtsProductTheme;
          resolvedActions = context.vtsActionColors;
          return const Scaffold(body: Text('Theme Check'));
        }),
      ));

      expect(resolvedTheme.primary, const Color(0xFF0449D2));
      expect(resolvedActions.primary, const Color(0xFF0449D2));
      expect(resolvedActions.onPrimary, const Color(0xFFFFFFFF));
    });

    testWidgets('falls back to neutral fallback when theme extension not registered', (tester) async {
      late VtsProductTheme resolvedTheme;

      await tester.pumpWidget(MaterialApp(
        theme: ThemeData.light(), // No VtsProductTheme extension
        home: Builder(builder: (context) {
          resolvedTheme = context.vtsProductTheme;
          return const Scaffold(body: Text('Fallback Check'));
        }),
      ));

      expect(resolvedTheme.primary, VtsProductTheme.neutralFallback.primary);
      expect(resolvedTheme.onPrimary, VtsProductTheme.neutralFallback.onPrimary);
    });
  });
}
