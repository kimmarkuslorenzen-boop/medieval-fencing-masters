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

  /// PostgREST caps every response at `max-rows` (1000 on this project).
  /// A list that is cut off must never be treated as complete: the sync
  /// would take the missing rows for remote deletes (review finding H3).
  static const pageSize = 1000;

  /// Stable order for paging. `technique_progress` has no `id` column.
  static String orderColumn(String table) =>
      table == 'technique_progress' ? 'technique_id' : 'id';

  @override
  Future<List<Map<String, dynamic>>> selectAll(String table) => fetchAllPages(
    (from, to) => _client
        .from(table)
        .select()
        .order(orderColumn(table), ascending: true)
        .range(from, to),
  );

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
        await fetchAllPages(
          (from, to) => _client
              .from(table)
              .select()
              .inFilter(column, chunk)
              .order(orderColumn(table), ascending: true)
              .range(from, to),
        ),
      );
    }
    return out;
  }

  /// Reads page after page until a short page arrives. Errors propagate,
  /// so a failed page aborts the sync instead of yielding a partial list.
  static Future<List<Map<String, dynamic>>> fetchAllPages(
    Future<Object?> Function(int from, int to) page, {
    int size = pageSize,
  }) async {
    final out = <Map<String, dynamic>>[];
    for (var from = 0; ; from += size) {
      final raw = await page(from, from + size - 1);
      final rows = (raw as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      out.addAll(rows);
      if (rows.length < size) break;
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
