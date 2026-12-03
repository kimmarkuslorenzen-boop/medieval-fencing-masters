import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

/// The few remote operations the folder sync needs. Production uses
/// Supabase (RLS scopes every call to the signed-in user); tests use an
/// in-memory fake.
abstract class TrainingRemote {
  String? get userId;

  Future<List<Map<String, dynamic>>> selectAll(String table);

  Future<List<Map<String, dynamic>>> selectIn(
    String table,
    String column,
    List<String> values,
  );

  /// Upserts and returns the stored row (server `updated_at`).
  Future<Map<String, dynamic>?> upsert(
    String table,
    Map<String, dynamic> row, {
    String? onConflict,
  });

  Future<void> deleteWhere(String table, Map<String, String> match);

  Future<void> uploadObject(String path, Uint8List bytes, String mimeType);

  Future<Uint8List> downloadObject(String path);

  Future<void> removeObjects(List<String> paths);
}

const kBlockImagesBucket = 'training-block-images';

class SupabaseTrainingRemote implements TrainingRemote {
  SupabaseTrainingRemote(this._client);

  final SupabaseClient _client;

  @override
  String? get userId => _client.auth.currentUser?.id;

  List<Map<String, dynamic>> _rows(Object? raw) =>
      (raw as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();

  @override
  Future<List<Map<String, dynamic>>> selectAll(String table) async =>
      _rows(await _client.from(table).select());

  @override
  Future<List<Map<String, dynamic>>> selectIn(
    String table,
    String column,
    List<String> values,
  ) async {
    if (values.isEmpty) return const [];
    final out = <Map<String, dynamic>>[];
    for (var i = 0; i < values.length; i += 200) {
      final chunk = values.sublist(
        i,
        i + 200 > values.length ? values.length : i + 200,
      );
      out.addAll(
        _rows(await _client.from(table).select().inFilter(column, chunk)),
      );
    }
    return out;
  }

  @override
  Future<Map<String, dynamic>?> upsert(
    String table,
    Map<String, dynamic> row, {
    String? onConflict,
  }) async {
    final res = await _client
        .from(table)
        .upsert(row, onConflict: onConflict)
        .select()
        .maybeSingle();
    return res == null ? null : Map<String, dynamic>.from(res);
  }

  @override
  Future<void> deleteWhere(String table, Map<String, String> match) async {
    var q = _client.from(table).delete();
    for (final e in match.entries) {
      q = q.eq(e.key, e.value);
    }
    await q;
  }

  @override
  Future<void> uploadObject(String path, Uint8List bytes, String mimeType) =>
      _client.storage
          .from(kBlockImagesBucket)
          .uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(contentType: mimeType, upsert: true),
          );

  @override
  Future<Uint8List> downloadObject(String path) =>
      _client.storage.from(kBlockImagesBucket).download(path);

  @override
  Future<void> removeObjects(List<String> paths) async {
    if (paths.isEmpty) return;
    await _client.storage.from(kBlockImagesBucket).remove(paths);
  }
}
