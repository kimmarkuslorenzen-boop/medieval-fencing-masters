import 'dart:typed_data';

import 'package:hema_app/data/sync/training_remote.dart';

/// In-memory stand-in for Supabase with the same cascade rules as the
/// migration (folder -> blocks -> photo rows; objects are separate).
class FakeRemote implements TrainingRemote {
  FakeRemote(this.userId);

  @override
  final String? userId;
  final tables = <String, Map<String, Map<String, dynamic>>>{
    'training_folders': {},
    'training_blocks': {},
    'training_block_images': {},
    'technique_progress': {},
    'training_sessions': {},
  };
  final objects = <String, Uint8List>{};

  /// false = the hierarchy migration is not applied on the server yet.
  bool hasParentIdColumn = true;

  String _key(String table, Map<String, dynamic> row) =>
      table == 'technique_progress'
      ? '${row['user_id']}|${row['technique_id']}'
      : row['id'] as String;

  @override
  Future<List<Map<String, dynamic>>> selectAll(String table) async => [
    for (final r in tables[table]!.values)
      Map.of(r)..remove(!hasParentIdColumn ? 'parent_id' : '_'),
  ];

  @override
  Future<List<Map<String, dynamic>>> selectIn(
    String table,
    String column,
    List<String> values,
  ) async => [
    for (final r in tables[table]!.values)
      if (values.contains(r[column])) Map.of(r),
  ];

  /// Called before every upsert; tests use it to change local rows while
  /// an upload is in flight.
  Future<void> Function(String table, Map<String, dynamic> row)? beforeUpsert;

  @override
  Future<Map<String, dynamic>?> upsert(
    String table,
    Map<String, dynamic> row, {
    String? onConflict,
  }) async {
    await beforeUpsert?.call(table, row);
    if (table == 'training_folders') {
      if (!hasParentIdColumn && row.containsKey('parent_id')) {
        throw Exception(
          "Could not find the 'parent_id' column of 'training_folders'",
        );
      }
      final p = row['parent_id'];
      // Same as the FK parent_id -> training_folders(id).
      if (p != null && !tables[table]!.containsKey(p)) {
        throw Exception('foreign key violation: parent_id $p');
      }
    }
    tables[table]![_key(table, row)] = Map.of(row);
    return Map.of(row);
  }

  @override
  Future<void> deleteWhere(String table, Map<String, String> match) async {
    final ids = [
      for (final e in tables[table]!.entries)
        if (match.entries.every((m) => e.value[m.key] == m.value)) e.key,
    ];
    for (final id in ids) {
      tables[table]!.remove(id);
      if (table == 'training_folders') {
        // on delete set null
        for (final r in tables[table]!.values) {
          if (r['parent_id'] == id) r['parent_id'] = null;
        }
        await deleteWhere('training_blocks', {'folder_id': id});
      }
      if (table == 'training_blocks') {
        await deleteWhere('training_block_images', {'block_id': id});
      }
    }
  }

  @override
  Future<void> uploadObject(
    String path,
    Uint8List bytes,
    String mimeType,
  ) async {
    objects[path] = bytes;
  }

  @override
  Future<Uint8List> downloadObject(String path) async => objects[path]!;

  @override
  Future<void> removeObjects(List<String> paths) async {
    paths.forEach(objects.remove);
  }
}
