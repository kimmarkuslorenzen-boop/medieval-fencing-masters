import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/widgets/ai_generated_label.dart';

Widget wrap(Widget child, {Locale locale = const Locale('de')}) {
  return MaterialApp(
    locale: locale,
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
    expect(find.text('KI-generiert / ungeprüft'), findsOneWidget);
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
    expect(find.text('AI-generated / unreviewed'), findsOneWidget);
  });
}
