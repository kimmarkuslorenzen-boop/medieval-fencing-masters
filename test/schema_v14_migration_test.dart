import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/training/training_repository.dart';

void main() {
  test('v13 -> v14 adds the device-local folder position', () async {
    final dir = await Directory.systemTemp.createTemp('hema_v14_');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/hema.sqlite');

    final first = HemaDatabase.forExecutor(NativeDatabase(file));
    final repo = TrainingRepository(first);
    final f = await repo.createFolder('Montag');
    await first.customStatement(
      'ALTER TABLE local_training_folders DROP COLUMN position',
    );
    await first.customStatement('PRAGMA user_version = 13');
    await first.close();

    final upgraded = HemaDatabase.forExecutor(NativeDatabase(file));
    addTearDown(upgraded.close);
    final folders = await TrainingRepository(upgraded).listFolders();
    expect(folders.single.folder.id, f.id);
    expect(folders.single.folder.position, isNull);
    // The column is usable after the upgrade.
    final b = await TrainingRepository(upgraded).createFolder('Dienstag');
    await TrainingRepository(upgraded).moveFolderBy(b.id, 1);
    expect(
      (await TrainingRepository(upgraded).getFolder(b.id))!.position,
      isNotNull,
    );
  });
}
