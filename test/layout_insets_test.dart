import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';

void main() {
  for (final (name, inset) in [('3-button', 48.0), ('gesture', 24.0)]) {
    testWidgets('FAB sits at the standard place above the tab bar ($name)', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(400, 800));
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(400, 800),
              padding: EdgeInsets.only(top: 24, bottom: inset),
              viewPadding: EdgeInsets.only(top: 24, bottom: inset),
            ),
            child: ShellContentInsets(
              size: const Size(400, 700),
              child: Scaffold(
                body: ListView(
                  padding: const EdgeInsets.only(bottom: 96),
                  children: const [Text('x')],
                ),
                floatingActionButton: FloatingActionButton.extended(
                  key: const Key('fab'),
                  onPressed: () {},
                  label: const Text('Neuer Ordner'),
                ),
              ),
            ),
          ),
        ),
      );
      final scaffoldBottom = tester.getBottomLeft(find.byType(Scaffold)).dy;
      final fabBottom = tester.getBottomLeft(find.byKey(const Key('fab'))).dy;
      // Standard margin (16) only; the system inset is not added again.
      expect(scaffoldBottom - fabBottom, closeTo(16, 0.5));
    });
  }
}
