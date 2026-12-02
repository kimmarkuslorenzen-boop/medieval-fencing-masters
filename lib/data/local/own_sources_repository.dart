import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:uuid/uuid.dart';

/// Marker used in routes for chapters that do not belong to a catalog work.
const kOwnWorkId = 'own';

/// File format identifier and current version for JSON import/export.
const kOwnSourcesFormat = 'hema-own-sources';

/// v1: masters + chapters. v2 (DL-15): optional `notes` (chapter and
/// technique notes with images). v1 files still import unchanged.
const kOwnSourcesFormatVersion = 2;

/// An image to keep or add when saving a user chapter. [id] is null for
/// images that are new in the editor.
class OwnImageDraft {
  const OwnImageDraft({
    this.id,
    required this.bytes,
    this.mimeType = 'image/jpeg',
  });

  final String? id;
  final Uint8List bytes;
  final String mimeType;
}

class OwnChapterBundle {
  const OwnChapterBundle({required this.chapter, required this.images});

  final UserChapter chapter;
  final List<UserChapterImage> images;
}

class OwnImportResult {
  const OwnImportResult({
    this.mastersAdded = 0,
    this.mastersUpdated = 0,
    this.mastersSkipped = 0,
    this.chaptersAdded = 0,
    this.chaptersUpdated = 0,
    this.chaptersSkipped = 0,
    this.notesAdded = 0,
    this.notesUpdated = 0,
    this.notesSkipped = 0,
  });

  final int mastersAdded;
  final int mastersUpdated;
  final int mastersSkipped;
  final int chaptersAdded;
  final int chaptersUpdated;
  final int chaptersSkipped;
  final int notesAdded;
  final int notesUpdated;
  final int notesSkipped;

  int get added => mastersAdded + chaptersAdded + notesAdded;
  int get updated => mastersUpdated + chaptersUpdated + notesUpdated;
  int get skipped => mastersSkipped + chaptersSkipped + notesSkipped;
}

extension _FirstWhereOrNull<T> on List<T> {
  T? firstWhereOrNullLocal(bool Function(T) test) {
    for (final e in this) {
      if (test(e)) return e;
    }
    return null;
  }
}

class OwnSourcesFormatException implements Exception {
  OwnSourcesFormatException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Local CRUD plus JSON import/export for user-created masters and chapters.
/// Nothing here is synced; ids are UUIDs and rows carry updated_at so a
/// later sync can merge with last-write-wins.
class OwnSourcesRepository {
  OwnSourcesRepository(this.db, {DateTime Function()? clock})
    : _clock = clock ?? (() => DateTime.now().toUtc());

  final HemaDatabase db;
  final DateTime Function() _clock;
  static const _uuid = Uuid();

  // ---------- masters ----------

  Stream<List<UserMaster>> watchMasters() {
    return (db.select(
      db.userMasters,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).watch();
  }

  Future<List<UserMaster>> listMasters() {
    return (db.select(
      db.userMasters,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
  }

  Future<UserMaster?> getMaster(String id) {
    return (db.select(
      db.userMasters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<UserMaster?> watchMaster(String id) {
    return (db.select(
      db.userMasters,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Future<UserMaster> createMaster(String name, {String? bio}) async {
    final now = _clock();
    final row = UserMaster(
      id: _uuid.v4(),
      name: name.trim(),
      bio: _blankToNull(bio),
      createdAt: now,
      updatedAt: now,
    );
    await db.into(db.userMasters).insert(row);
    await db.reindexOwnMaster(row.id);
    return row;
  }

  Future<void> renameMaster(String id, String name) async {
    await (db.update(db.userMasters)..where((t) => t.id.equals(id))).write(
      UserMastersCompanion(
        name: Value(name.trim()),
        updatedAt: Value(_clock()),
      ),
    );
    await db.reindexOwnMaster(id);
  }

  /// Deletes an own master together with all of its own chapters.
  Future<void> deleteMaster(String id) async {
    await db.transaction(() async {
      final chapters = await (db.select(
        db.userChapters,
      )..where((t) => t.masterId.equals(id))).get();
      for (final c in chapters) {
        await _deleteChapterRows(c.id);
        await db.reindexOwnChapter(c.id);
      }
      await (db.delete(db.userMasters)..where((t) => t.id.equals(id))).go();
      await db.reindexOwnMaster(id);
    });
  }

  // ---------- chapters ----------

  Stream<List<UserChapter>> watchChaptersForMaster(String masterId) {
    return (db.select(db.userChapters)
          ..where((t) => t.masterId.equals(masterId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .watch();
  }

  Stream<List<UserChapter>> watchAllChapters() {
    return (db.select(db.userChapters)..orderBy([
          (t) => OrderingTerm.asc(t.sortOrder),
          (t) => OrderingTerm.asc(t.createdAt),
        ]))
        .watch();
  }

  Future<List<UserChapter>> listChapters({String? masterId}) {
    final q = db.select(db.userChapters)
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.createdAt),
      ]);
    if (masterId != null) q.where((t) => t.masterId.equals(masterId));
    return q.get();
  }

  Future<UserChapter?> getChapter(String id) {
    return (db.select(
      db.userChapters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<UserChapterImage>> imagesFor(String chapterId) {
    return (db.select(db.userChapterImages)
          ..where((t) => t.chapterId.equals(chapterId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  /// Emits the chapter with its images whenever either changes.
  Stream<OwnChapterBundle?> watchChapter(String id) {
    final chapterStream = (db.select(
      db.userChapters,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
    return chapterStream.asyncMap((chapter) async {
      if (chapter == null) return null;
      return OwnChapterBundle(chapter: chapter, images: await imagesFor(id));
    });
  }

  /// Creates ([id] == null) or updates a chapter and replaces its image set
  /// with [images] (kept ids stay, missing ids are deleted, new ones added).
  Future<UserChapter> saveChapter({
    String? id,
    required String masterId,
    String? parentId,
    required String title,
    String? originalText,
    String? transcription,
    String? translation,
    List<OwnImageDraft> images = const [],
  }) async {
    final now = _clock();
    return db.transaction(() async {
      final existing = id == null ? null : await getChapter(id);
      final chapterId = existing?.id ?? id ?? _uuid.v4();
      String? parent = parentId == chapterId ? null : parentId;
      if (parent != null && await _isDescendant(parent, chapterId)) {
        parent = null;
      }
      final sortOrder =
          existing?.sortOrder ??
          await _nextSortOrder(masterId: masterId, parentId: parent);
      final row = UserChapter(
        id: chapterId,
        masterId: masterId,
        parentId: parent,
        sortOrder: sortOrder,
        title: title.trim(),
        originalText: _blankToNull(originalText),
        transcription: _blankToNull(transcription),
        translation: _blankToNull(translation),
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );
      await db.into(db.userChapters).insertOnConflictUpdate(row);
      // Children follow their parent to a different master.
      if (existing != null && existing.masterId != masterId) {
        await _moveDescendants(chapterId, masterId, now);
      }

      final keep = {
        for (final i in images)
          if (i.id != null) i.id!,
      };
      final current = await imagesFor(chapterId);
      for (final img in current) {
        if (!keep.contains(img.id)) {
          await (db.delete(
            db.userChapterImages,
          )..where((t) => t.id.equals(img.id))).go();
        }
      }
      var order = 0;
      for (final draft in images) {
        if (draft.id != null && current.any((c) => c.id == draft.id)) {
          await (db.update(db.userChapterImages)
                ..where((t) => t.id.equals(draft.id!)))
              .write(UserChapterImagesCompanion(sortOrder: Value(order)));
        } else {
          await db
              .into(db.userChapterImages)
              .insert(
                UserChapterImage(
                  id: draft.id ?? _uuid.v4(),
                  chapterId: chapterId,
                  bytes: draft.bytes,
                  mimeType: draft.mimeType,
                  sortOrder: order,
                  createdAt: now,
                ),
              );
        }
        order++;
      }
      await db.reindexOwnChapter(chapterId);
      return row;
    });
  }

  /// Deletes a chapter, its images and its local notes. Its direct children
  /// move up one level so no content is lost.
  Future<void> deleteChapter(String id) async {
    await db.transaction(() async {
      final row = await getChapter(id);
      if (row == null) return;
      await (db.update(
        db.userChapters,
      )..where((t) => t.parentId.equals(id))).write(
        UserChaptersCompanion(
          parentId: Value(row.parentId),
          updatedAt: Value(_clock()),
        ),
      );
      await _deleteChapterRows(id);
      await db.reindexOwnChapter(id);
    });
  }

  Future<void> _deleteChapterRows(String id) async {
    await (db.delete(
      db.userChapterImages,
    )..where((t) => t.chapterId.equals(id))).go();
    await (db.delete(db.localNoteImages)..where(
          (t) =>
              t.targetType.equals(NoteTargets.chapter) & t.targetId.equals(id),
        ))
        .go();
    await (db.delete(db.localNotes)..where(
          (t) =>
              t.targetType.equals(NoteTargets.chapter) & t.targetId.equals(id),
        ))
        .go();
    await (db.delete(db.userChapters)..where((t) => t.id.equals(id))).go();
  }

  Future<bool> _isDescendant(String candidateId, String ancestorId) async {
    var current = await getChapter(candidateId);
    final seen = <String>{};
    while (current != null && current.parentId != null) {
      if (current.parentId == ancestorId) return true;
      if (!seen.add(current.id)) return false;
      current = await getChapter(current.parentId!);
    }
    return false;
  }

  Future<void> _moveDescendants(
    String parentId,
    String masterId,
    DateTime now,
  ) async {
    final children = await (db.select(
      db.userChapters,
    )..where((t) => t.parentId.equals(parentId))).get();
    for (final c in children) {
      await (db.update(db.userChapters)..where((t) => t.id.equals(c.id))).write(
        UserChaptersCompanion(masterId: Value(masterId), updatedAt: Value(now)),
      );
      await _moveDescendants(c.id, masterId, now);
    }
  }

  Future<int> _nextSortOrder({
    required String masterId,
    String? parentId,
  }) async {
    final rows =
        await (db.select(db.userChapters)..where(
              (t) => parentId == null
                  ? t.masterId.equals(masterId) & t.parentId.isNull()
                  : t.parentId.equals(parentId),
            ))
            .get();
    if (rows.isEmpty) return 0;
    return rows.map((r) => r.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
  }

  // ---------- JSON export / import ----------

  /// Exports all own masters and chapters (images as base64).
  /// [officialMasterNames] lets the file carry readable names for chapters
  /// that hang under catalog masters.
  Future<Map<String, Object?>> exportJson({
    Map<String, String> officialMasterNames = const {},
  }) async {
    final masters = await listMasters();
    final chapters = await listChapters();
    final ownIds = {for (final m in masters) m.id};
    final chapterJson = <Map<String, Object?>>[];
    for (final c in chapters) {
      final images = await imagesFor(c.id);
      chapterJson.add({
        'id': c.id,
        'masterId': c.masterId,
        'masterKind': ownIds.contains(c.masterId) ? 'own' : 'official',
        if (!ownIds.contains(c.masterId) &&
            officialMasterNames[c.masterId] != null)
          'masterName': officialMasterNames[c.masterId],
        'parentId': c.parentId,
        'sortOrder': c.sortOrder,
        'title': c.title,
        'originalText': c.originalText,
        'transcription': c.transcription,
        'translation': c.translation,
        'createdAt': c.createdAt.toUtc().toIso8601String(),
        'updatedAt': c.updatedAt.toUtc().toIso8601String(),
        'images': [
          for (final i in images)
            {
              'id': i.id,
              'mimeType': i.mimeType,
              'sortOrder': i.sortOrder,
              'createdAt': i.createdAt.toUtc().toIso8601String(),
              'data': base64Encode(i.bytes),
            },
        ],
      });
    }
    final notes = await _exportNotes();
    return {
      'format': kOwnSourcesFormat,
      'formatVersion': kOwnSourcesFormatVersion,
      'exportedAt': _clock().toIso8601String(),
      'source': 'Eigene Quelle (Nutzer)',
      'masters': [
        for (final m in masters)
          {
            'id': m.id,
            'name': m.name,
            'bio': m.bio,
            'createdAt': m.createdAt.toUtc().toIso8601String(),
            'updatedAt': m.updatedAt.toUtc().toIso8601String(),
          },
      ],
      'chapters': chapterJson,
      'notes': notes,
    };
  }

  /// Number of local notes (chapter and technique) with text or images.
  Future<int> countNotes() async => (await _exportNotes()).length;

  Future<List<Map<String, Object?>>> _exportNotes() async {
    final notes = await db.select(db.localNotes).get();
    final images = await (db.select(
      db.localNoteImages,
    )..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();
    final byTarget = <String, List<LocalNoteImage>>{};
    for (final i in images) {
      byTarget.putIfAbsent('${i.targetType}/${i.targetId}', () => []).add(i);
    }
    final keys = <String>{
      for (final n in notes) '${n.targetType}/${n.targetId}',
      ...byTarget.keys,
    };
    final out = <Map<String, Object?>>[];
    for (final key in keys) {
      final slash = key.indexOf('/');
      final type = key.substring(0, slash);
      final id = key.substring(slash + 1);
      final note = notes.firstWhereOrNullLocal(
        (n) => n.targetType == type && n.targetId == id,
      );
      final imgs = byTarget[key] ?? const <LocalNoteImage>[];
      if ((note?.body.trim().isEmpty ?? true) && imgs.isEmpty) continue;
      out.add({
        'targetType': type,
        'targetId': id,
        'body': note?.body ?? '',
        'updatedAt':
            (note?.updatedAt ??
                    (imgs.isEmpty ? _clock() : imgs.first.createdAt))
                .toUtc()
                .toIso8601String(),
        'images': [
          for (final i in imgs)
            {
              'id': i.id,
              'mimeType': i.mimeType,
              'sortOrder': i.sortOrder,
              'createdAt': i.createdAt.toUtc().toIso8601String(),
              'data': base64Encode(i.bytes),
            },
        ],
      });
    }
    return out;
  }

  Future<String> exportJsonString({
    Map<String, String> officialMasterNames = const {},
  }) async {
    final data = await exportJson(officialMasterNames: officialMasterNames);
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  Future<OwnImportResult> importJsonString(String raw) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException catch (e) {
      throw OwnSourcesFormatException('Invalid JSON: ${e.message}');
    }
    if (decoded is! Map<String, dynamic>) {
      throw OwnSourcesFormatException('Expected a JSON object');
    }
    return importJson(decoded);
  }

  /// Imports a previously exported file. Duplicates are detected by id:
  /// an existing row is only replaced when the imported `updatedAt` is newer.
  Future<OwnImportResult> importJson(Map<String, dynamic> data) async {
    if (data['format'] != kOwnSourcesFormat) {
      throw OwnSourcesFormatException('Unknown file format');
    }
    final version = data['formatVersion'];
    if (version is! int || version < 1) {
      throw OwnSourcesFormatException('Missing formatVersion');
    }
    if (version > kOwnSourcesFormatVersion) {
      throw OwnSourcesFormatException(
        'File format version $version is newer than supported '
        '($kOwnSourcesFormatVersion)',
      );
    }
    final masters = (data['masters'] as List?) ?? const [];
    final chapters = (data['chapters'] as List?) ?? const [];

    final notes = (data['notes'] as List?) ?? const [];

    var mAdd = 0, mUpd = 0, mSkip = 0, cAdd = 0, cUpd = 0, cSkip = 0;
    var nAdd = 0, nUpd = 0, nSkip = 0;
    final masterIdMap = <String, String>{};
    final touchedMasters = <String>{};
    final touchedChapters = <String>{};
    await db.transaction(() async {
      for (final raw in masters) {
        if (raw is! Map) continue;
        final id = raw['id'];
        final name = raw['name'];
        if (id is! String || name is! String || name.trim().isEmpty) {
          mSkip++;
          continue;
        }
        final updatedAt = _parseDate(raw['updatedAt']) ?? _clock();
        final row = UserMaster(
          id: id,
          name: name.trim(),
          bio: _blankToNull(raw['bio'] as String?),
          createdAt: _parseDate(raw['createdAt']) ?? updatedAt,
          updatedAt: updatedAt,
        );
        final existing = await getMaster(id);
        if (existing == null) {
          // Same master created independently elsewhere (other id, same
          // name): keep ours and hang the imported chapters under it.
          final twin = await _masterByName(row.name);
          if (twin != null) {
            masterIdMap[id] = twin.id;
            mSkip++;
            continue;
          }
          await db.into(db.userMasters).insert(row);
          touchedMasters.add(id);
          mAdd++;
        } else if (updatedAt.isAfter(existing.updatedAt)) {
          touchedMasters.add(id);
          await db.into(db.userMasters).insertOnConflictUpdate(row);
          mUpd++;
        } else {
          mSkip++;
        }
      }
      for (final raw in chapters) {
        if (raw is! Map) continue;
        final id = raw['id'];
        final masterId = raw['masterId'];
        final title = raw['title'];
        if (id is! String ||
            masterId is! String ||
            title is! String ||
            title.trim().isEmpty) {
          cSkip++;
          continue;
        }
        final updatedAt = _parseDate(raw['updatedAt']) ?? _clock();
        final existing = await getChapter(id);
        if (existing != null && !updatedAt.isAfter(existing.updatedAt)) {
          cSkip++;
          continue;
        }
        final targetMaster = masterIdMap[masterId] ?? masterId;
        if (existing == null &&
            await _hasChapterTwin(
              masterId: targetMaster,
              title: title.trim(),
              transcription: _blankToNull(raw['transcription'] as String?),
            )) {
          cSkip++;
          continue;
        }
        touchedChapters.add(id);
        final row = UserChapter(
          id: id,
          masterId: targetMaster,
          parentId: raw['parentId'] as String?,
          sortOrder: (raw['sortOrder'] as num?)?.toInt() ?? 0,
          title: title.trim(),
          originalText: _blankToNull(raw['originalText'] as String?),
          transcription: _blankToNull(raw['transcription'] as String?),
          translation: _blankToNull(raw['translation'] as String?),
          createdAt: _parseDate(raw['createdAt']) ?? updatedAt,
          updatedAt: updatedAt,
        );
        await db.into(db.userChapters).insertOnConflictUpdate(row);
        await (db.delete(
          db.userChapterImages,
        )..where((t) => t.chapterId.equals(id))).go();
        final images = (raw['images'] as List?) ?? const [];
        var order = 0;
        for (final img in images) {
          if (img is! Map || img['data'] is! String) continue;
          final Uint8List bytes;
          try {
            bytes = base64Decode(img['data'] as String);
          } on FormatException {
            continue;
          }
          await db
              .into(db.userChapterImages)
              .insertOnConflictUpdate(
                UserChapterImage(
                  id: (img['id'] as String?) ?? _uuid.v4(),
                  chapterId: id,
                  bytes: bytes,
                  mimeType: (img['mimeType'] as String?) ?? 'image/jpeg',
                  sortOrder: (img['sortOrder'] as num?)?.toInt() ?? order,
                  createdAt: _parseDate(img['createdAt']) ?? updatedAt,
                ),
              );
          order++;
        }
        if (existing == null) {
          cAdd++;
        } else {
          cUpd++;
        }
      }
      for (final raw in notes) {
        if (raw is! Map) continue;
        final type = raw['targetType'];
        final targetId = raw['targetId'];
        if (type is! String ||
            targetId is! String ||
            (type != NoteTargets.chapter && type != NoteTargets.technique)) {
          nSkip++;
          continue;
        }
        final updatedAt = _parseDate(raw['updatedAt']) ?? _clock();
        final body = (raw['body'] as String?) ?? '';
        final existing =
            await (db.select(db.localNotes)..where(
                  (t) =>
                      t.targetType.equals(type) & t.targetId.equals(targetId),
                ))
                .getSingleOrNull();
        final existingImages =
            await (db.select(db.localNoteImages)..where(
                  (t) =>
                      t.targetType.equals(type) & t.targetId.equals(targetId),
                ))
                .get();
        final hasLocal =
            (existing != null && existing.body.trim().isNotEmpty) ||
            existingImages.isNotEmpty;
        if (hasLocal &&
            (existing?.body.trim() == body.trim() ||
                (existing != null && !updatedAt.isAfter(existing.updatedAt)))) {
          // Same text, or our note is newer: keep ours.
          nSkip++;
          continue;
        }
        await db
            .into(db.localNotes)
            .insertOnConflictUpdate(
              LocalNotesCompanion.insert(
                targetType: type,
                targetId: targetId,
                body: Value(body),
                updatedAt: updatedAt,
              ),
            );
        final images = (raw['images'] as List?) ?? const [];
        if (images.isNotEmpty || hasLocal) {
          await (db.delete(db.localNoteImages)..where(
                (t) => t.targetType.equals(type) & t.targetId.equals(targetId),
              ))
              .go();
        }
        var order = 0;
        for (final img in images) {
          if (img is! Map || img['data'] is! String) continue;
          final Uint8List bytes;
          try {
            bytes = base64Decode(img['data'] as String);
          } on FormatException {
            continue;
          }
          await db
              .into(db.localNoteImages)
              .insertOnConflictUpdate(
                LocalNoteImagesCompanion.insert(
                  id: (img['id'] as String?) ?? _uuid.v4(),
                  targetType: type,
                  targetId: targetId,
                  bytes: bytes,
                  mimeType: Value((img['mimeType'] as String?) ?? 'image/jpeg'),
                  sortOrder: Value(
                    (img['sortOrder'] as num?)?.toInt() ?? order,
                  ),
                  createdAt: _parseDate(img['createdAt']) ?? updatedAt,
                ),
              );
          order++;
        }
        if (hasLocal) {
          nUpd++;
        } else {
          nAdd++;
        }
      }
      // Search index follows the import (incremental, no full rebuild).
      for (final id in touchedMasters) {
        await db.reindexOwnMaster(id);
      }
      for (final id in touchedChapters) {
        await db.reindexOwnChapter(id);
      }
    });
    return OwnImportResult(
      notesAdded: nAdd,
      notesUpdated: nUpd,
      notesSkipped: nSkip,
      mastersAdded: mAdd,
      mastersUpdated: mUpd,
      mastersSkipped: mSkip,
      chaptersAdded: cAdd,
      chaptersUpdated: cUpd,
      chaptersSkipped: cSkip,
    );
  }

  Future<UserMaster?> _masterByName(String name) async {
    final all = await listMasters();
    final key = name.trim().toLowerCase();
    for (final m in all) {
      if (m.name.trim().toLowerCase() == key) return m;
    }
    return null;
  }

  Future<bool> _hasChapterTwin({
    required String masterId,
    required String title,
    String? transcription,
  }) async {
    final rows = await listChapters(masterId: masterId);
    return rows.any(
      (c) =>
          c.title.trim().toLowerCase() == title.toLowerCase() &&
          (c.transcription ?? '').trim() == (transcription ?? '').trim(),
    );
  }

  static DateTime? _parseDate(Object? v) {
    if (v is! String) return null;
    return DateTime.tryParse(v)?.toUtc();
  }

  static String? _blankToNull(String? v) {
    if (v == null) return null;
    return v.trim().isEmpty ? null : v;
  }
}
