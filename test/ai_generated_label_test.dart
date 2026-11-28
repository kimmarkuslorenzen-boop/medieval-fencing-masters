import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:hema_app/ui/widgets/ai_generated_label.dart';

Widget wrap(Widget child, {Locale locale = const Locale('de'), ThemeData? theme}) {
  return MaterialApp(
    locale: locale,
    theme: theme ?? AppTheme.light(),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('hides when content is not AI-generated and reviewed', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const AiGeneratedLabel(
          isAiGenerated: false,
          reviewStatus: 'reviewed',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ai-generated-label')), findsNothing);
    expect(find.byKey(const Key('ai-label-hidden')), findsOneWidget);
  });

  testWidgets('marks AI + unreviewed content in German', (tester) async {
    await tester.pumpWidget(
      wrap(
        const AiGeneratedLabel(
          isAiGenerated: true,
          reviewStatus: 'unreviewed',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ai-generated-label')), findsOneWidget);
    expect(find.text('(KI-generiert)'), findsOneWidget);
  });

  testWidgets('uses English copy when locale is en', (tester) async {
    await tester.pumpWidget(
      wrap(
        const AiGeneratedLabel(
          isAiGenerated: true,
          reviewStatus: 'unreviewed',
        ),
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('(AI generated)'), findsOneWidget);
  });

  testWidgets('uses a yellow fill, dark ink and no warning icon in both themes',
      (tester) async {
    Future<void> expectQuietYellowLabel() async {
      expect(find.byIcon(Icons.warning_amber_rounded), findsNothing);
      expect(find.text('(KI-generiert)'), findsOneWidget);
      final box = tester.widget<DecoratedBox>(
        find.byKey(const Key('ai-generated-label')),
      );
      final fill = (box.decoration as BoxDecoration).color!;
      expect(fill, AppTheme.aiLabelFill);
      expect(fill.computeLuminance(), greaterThan(0.7));
      final style = tester.widget<Text>(find.text('(KI-generiert)')).style!;
      expect(style.color, AppTheme.ink);
      expect(style.color!.computeLuminance(), lessThan(0.4));
    }

    const label = AiGeneratedLabel(
      isAiGenerated: true,
      reviewStatus: 'unreviewed',
    );
    await tester.pumpWidget(wrap(label, theme: AppTheme.light()));
    await tester.pumpAndSettle();
    await expectQuietYellowLabel();

    await tester.pumpWidget(wrap(label, theme: AppTheme.dark()));
    await tester.pumpAndSettle();
    await expectQuietYellowLabel();
  });
}
