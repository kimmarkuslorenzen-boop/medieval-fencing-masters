import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';

Widget wrap(
  Widget child, {
  Locale locale = const Locale('de'),
  ThemeData? theme,
}) {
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
    home: Scaffold(body: SingleChildScrollView(child: child)),
  );
}

const _passage = PassageView(
  id: 'p1',
  manuscriptId: 'ms1',
  sortOrder: 1,
  folioStart: '1.11r',
  transcription: 'Item merck den Zornhauw.',
  translation: 'Merke den Zornhau.',
  isAiGenerated: true,
  reviewStatus: 'unreviewed',
);

void main() {
  testWidgets(
    'shows bold folio, transcription and translation headings in German',
    (tester) async {
      await tester.pumpWidget(wrap(const PassageCard(passage: _passage)));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('passage-folio')), findsOneWidget);
      expect(find.text('1.11r'), findsOneWidget);
      expect(find.text('Originaltext (Transkription)'), findsOneWidget);
      expect(find.text('Moderne Übersetzung'), findsOneWidget);
      expect(find.text('Item merck den Zornhauw.'), findsOneWidget);
      expect(find.text('Merke den Zornhau.'), findsOneWidget);
      expect(find.text('(KI-generiert)'), findsNothing);
      final tr = tester.widget<Text>(find.text('Merke den Zornhau.'));
      final style = DefaultTextStyle.of(
        tester.element(find.text('Merke den Zornhau.')),
      );
      expect(tr.style?.fontStyle ?? style.style.fontStyle, FontStyle.italic);

      final heading = tester.widget<Text>(
        find.byKey(const Key('passage-transcription-heading')),
      );
      expect(heading.style?.fontWeight, FontWeight.w800);
    },
  );

  testWidgets('uses English headings and keeps pending copy under the title', (
    tester,
  ) async {
    const pending = PassageView(
      id: 'p2',
      manuscriptId: 'ms1',
      sortOrder: 2,
      folioStart: '2.1r',
      transcription: 'Ein stuck im Dussack.',
    );
    await tester.pumpWidget(
      wrap(const PassageCard(passage: pending), locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Original text (transcription)'), findsOneWidget);
    expect(find.text('Modern translation'), findsOneWidget);
    expect(find.text('Ein stuck im Dussack.'), findsOneWidget);
    expect(find.byKey(const Key('translation-pending')), findsOneWidget);
    expect(find.text('Translation forthcoming'), findsOneWidget);
  });

  testWidgets('transcription stays dark on parchment in dark and light mode', (
    tester,
  ) async {
    Future<void> expectDarkInkOnParchment() async {
      final body = tester.widget<SizedBox>(
        find.byKey(const Key('passage-transcription-body')),
      );
      final decorated = tester.widget<DecoratedBox>(
        find
            .ancestor(
              of: find.byKey(const Key('passage-transcription-body')),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      final fill = (decorated.decoration as BoxDecoration).color!;
      expect(
        fill.computeLuminance(),
        greaterThan(0.7),
        reason: 'transcription panel must stay on a light parchment fill',
      );

      final element = tester.element(find.text('Item merck den Zornhauw.'));
      final color = DefaultTextStyle.of(element).style.color!;
      expect(
        color.computeLuminance(),
        lessThan(0.4),
        reason: 'transcription ink must stay dark on parchment',
      );
      expect(body, isNotNull);
    }

    await tester.pumpWidget(wrap(const PassageCard(passage: _passage)));
    await tester.pumpAndSettle();
    await expectDarkInkOnParchment();

    await tester.pumpWidget(
      wrap(const PassageCard(passage: _passage), theme: AppTheme.dark()),
    );
    await tester.pumpAndSettle();
    await expectDarkInkOnParchment();
  });
}
