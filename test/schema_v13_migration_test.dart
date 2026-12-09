import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart';

void main() {
  test(
    'v12 -> v13 adds the facsimile tables and resets the watermark',
    () async {
      final dir = await Directory.systemTemp.createTemp('hema_v13_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/hema.sqlite');

      // A database as schema 12 left it: no facsimile tables, synced far ahead.
      final first = HemaDatabase.forExecutor(NativeDatabase(file));
      await first.readSyncMeta();
      await first.customStatement('DROP TABLE source_works');
      await first.customStatement('DROP TABLE source_images');
      await first.customStatement(
        'UPDATE local_sync_meta SET last_content_version = 999999',
      );
      await first.customStatement('PRAGMA user_version = 12');
      await first.close();

      final upgraded = HemaDatabase.forExecutor(NativeDatabase(file));
      addTearDown(upgraded.close);
      expect(await upgraded.select(upgraded.sourceWorks).get(), isEmpty);
      expect(await upgraded.select(upgraded.sourceImages).get(), isEmpty);
      // One full pull will fetch the stamped Fiore rows.
      expect((await upgraded.readSyncMeta()).lastContentVersion, 0);
    },
  );
}
