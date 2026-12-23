import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/theme/text_kinds.dart';

void main() {
  test('AI wording is detected from flag or unreviewed status', () {
    expect(
      TextKinds.forTranslation(isAiGenerated: true),
      TextKind.ai,
    );
    expect(
      TextKinds.forTranslation(isAiGenerated: false, reviewStatus: 'unreviewed'),
      TextKind.ai,
    );
    expect(
      TextKinds.forTranslation(isAiGenerated: false, reviewStatus: 'reviewed'),
      TextKind.reviewed,
    );
  });

  testWidgets('AI text is italic, original is serif, legend shows all', (
    tester,
  ) async {
    late TextStyle ai;
    late TextStyle original;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            ai = TextKinds.style(context, TextKind.ai);
            original = TextKinds.style(context, TextKind.original);
            return const Scaffold(body: TextKindLegend());
          },
        ),
      ),
    );
    expect(ai.fontStyle, FontStyle.italic);
    expect(original.fontFamily, 'Georgia');
    expect(find.byKey(const Key('text-kind-legend')), findsOneWidget);
    expect(find.text('Aa'), findsNWidgets(3));
  });
}
