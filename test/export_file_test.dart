import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/ui/export_file.dart';

void main() {
  const fallback = 'hema-training-20261223-0905.json';

  test('typed name gets the .json ending', () {
    expect(cleanExportFileName('Training 2026', fallback), 'Training 2026.json');
  });

  test('an existing .json ending is not doubled', () {
    expect(cleanExportFileName('x.JSON', fallback), 'x.json');
    expect(cleanExportFileName('x.json', fallback), 'x.json');
  });

  test('path characters are replaced', () {
    expect(cleanExportFileName('  Mein/Test.json ', fallback), 'Mein-Test.json');
    expect(cleanExportFileName('a:b?c', fallback), 'a-b-c.json');
  });

  test('empty input falls back to the default name', () {
    expect(cleanExportFileName('   ', fallback), fallback);
    expect(cleanExportFileName('...', fallback), fallback);
  });
}
