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
/// technique notes with images). v3 (1.0): optional `contents` (which parts
/// the user chose on export); any part may be missing. v1/v2 files still
/// import unchanged.
const kOwnSourcesFormatVersion = 3;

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

/// Parts of an own-content export/import (the checkboxes in the dialogs).
class OwnExportOptions {
  const OwnExportOptions({
    this.notes = true,
    this.images = true,
    this.ownMasters = true,
    this.additions = true,
  });

  /// Comment/note texts.
  final bool notes;

  /// Pictures (note images and chapter images).
  final bool images;

  /// New own masters with their chapters (and notes on those chapters).
  final bool ownMasters;

  /// Additions to catalog masters: own chapters under them and notes/images
  /// at catalog chapters and techniques.
  final bool additions;

  bool get any =>
      (notes || images || ownMasters || additions) && (ownMasters || additions);

  Map<String, bool> toJson() => {
    'notes': notes,
    'images': images,
    'ownMasters': ownMasters,
    'additions': additions,
  };
}

typedef OwnImportOptions = OwnExportOptions;

/// What a file (or a full local export) contains, for the overview.
class OwnFilePreview {
  const OwnFilePreview({
    required this.formatVersion,
    required this.ownMasterNames,
    required this.ownChapters,
    required this.additionChapters,
    required this.additionMasterNames,
    required this.notesWithText,
    required this.ownNotes,
    required this.additionNotes,
    required this.images,
  });

  factory OwnFilePreview.of(Map<String, dynamic> data) {
    final masters = ((data['masters'] as List?) ?? const []).whereType<Map>();
    final ownIds = {
      for (final m in masters)
        if (m['id'] is String) m['id'] as String,
    };
    bool isOwn(Map c) {
      final k = c['masterKind'];
      return k is String ? k == 'own' : ownIds.contains(c['masterId']);
    }

    final chapters = ((data['chapters'] as List?) ?? const [])
        .whereType<Map>()
        .toList();
    final ownChapterIds = {
      for (final c in chapters)
        if (isOwn(c)) c['id'],
    };
    final notes = ((data['notes'] as List?) ?? const [])
        .whereType<Map>()
        .toList();
    var images = 0;
    for (final c in chapters) {
      images += ((c['images'] as List?) ?? const []).length;
    }
    var ownNotes = 0, addNotes = 0, withText = 0;
    for (final n in notes) {
      images += ((n['images'] as List?) ?? const []).length;
      if (((n['body'] as String?) ?? '').trim().isNotEmpty) withText++;
      if (n['targetType'] == NoteTargets.chapter &&
          ownChapterIds.contains(n['targetId'])) {
        ownNotes++;
      } else {
        addNotes++;
      }
    }
    final addMasterNames = <String>{
      for (final c in chapters)
        if (!isOwn(c))
          ((c['masterName'] as String?) ?? (c['masterId'] as String? ?? '?')),
    }.toList()..sort();
    return OwnFilePreview(
      formatVersion: (data['formatVersion'] as num?)?.toInt() ?? 0,
      ownMasterNames: [
        for (final m in masters)
          if (m['name'] is String) (m['name'] as String).trim(),
      ]..sort(),
      ownChapters: chapters.where(isOwn).length,
      additionChapters: chapters.where((c) => !isOwn(c)).length,
      additionMasterNames: addMasterNames,
      notesWithText: withText,
      ownNotes: ownNotes,
      additionNotes: addNotes,
      images: images,
    );
  }

  final int formatVersion;
  final List<String> ownMasterNames;
  final int ownChapters;
  final int additionChapters;
  final List<String> additionMasterNames;
  final int notesWithText;
  final int ownNotes;
  final int additionNotes;
  final int images;

  bool get hasOwnMasters => ownMasterNames.isNotEmpty || ownChapters > 0;
  bool get hasAdditions => additionChapters > 0 || additionNotes > 0;
  bool get isEmpty => !hasOwnMasters && !hasAdditions;
}

/// Outcome of an import. Nothing is overwritten or dropped:
/// added = new rows, merged = existing entries that got appended note text
/// or extra images, duplicated = copies with a new id because the id was
/// taken by different content, skipped = already here unchanged (or
/// invalid).
class OwnImportResult {
  const OwnImportResult({
    this.mastersAdded = 0,
    this.mastersMerged = 0,
    this.mastersDuplicated = 0,
    this.mastersSkipped = 0,
    this.chaptersAdded = 0,
    this.chaptersMerged = 0,
    this.chaptersDuplicated = 0,
    this.chaptersSkipped = 0,
    this.notesAdded = 0,
    this.notesMerged = 0,
    this.notesSkipped = 0,
    this.imagesAdded = 0,
    this.imagesSkipped = 0,
  });

  final int mastersAdded;
  final int mastersMerged;
  final int mastersDuplicated;
  final int mastersSkipped;
  final int chaptersAdded;
  final int chaptersMerged;
  final int chaptersDuplicated;
  final int chaptersSkipped;
  final int notesAdded;
  final int notesMerged;
  final int notesSkipped;
  final int imagesAdded;

  /// Pictures in the file that could not be read (no image data, broken
  /// base64, unknown format). Reported instead of dropped silently (H2).
  final int imagesSkipped;

  int get added => mastersAdded + chaptersAdded + notesAdded;
  int get merged => mastersMerged + chaptersMerged + notesMerged;
  int get duplicated => mastersDuplicated + chaptersDuplicated;
  int get skipped => mastersSkipped + chaptersSkipped + notesSkipped;
}

class _ImportCounter {
  int mastersAdded = 0, mastersMerged = 0, mastersDuplicated = 0;
  int mastersSkipped = 0, chaptersAdded = 0, chaptersMerged = 0;
  int chaptersDuplicated = 0, chaptersSkipped = 0, notesAdded = 0;
  int notesMerged = 0, notesSkipped = 0, imagesAdded = 0;
  int imagesSkipped = 0;

  OwnImportResult result() => OwnImportResult(
    mastersAdded: mastersAdded,
    mastersMerged: mastersMerged,
    mastersDuplicated: mastersDuplicated,
    mastersSkipped: mastersSkipped,
    chaptersAdded: chaptersAdded,
    chaptersMerged: chaptersMerged,
    chaptersDuplicated: chaptersDuplicated,
    chaptersSkipped: chaptersSkipped,
    notesAdded: notesAdded,
    notesMerged: notesMerged,
    notesSkipped: notesSkipped,
    imagesAdded: imagesAdded,
    imagesSkipped: imagesSkipped,
  );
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

  /// Exports own content (images as base64). [options] picks the parts:
  /// note texts, images, own masters with their chapters, and additions to
  /// catalog masters (own chapters under them, notes/images at catalog
  /// chapters and techniques). [officialMasterNames] gives readable names
  /// for chapters under catalog masters.
  Future<Map<String, Object?>> exportJson({
    Map<String, String> officialMasterNames = const {},
    OwnExportOptions options = const OwnExportOptions(),
  }) async {
    final masters = await listMasters();
    final chapters = await listChapters();
    final ownIds = {for (final m in masters) m.id};
    final ownChapterIds = {
      for (final c in chapters)
        if (ownIds.contains(c.masterId)) c.id,
    };
    final chapterJson = <Map<String, Object?>>[];
    for (final c in chapters) {
      final own = ownIds.contains(c.masterId);
      if (own ? !options.ownMasters : !options.additions) continue;
      final images = options.images
          ? await imagesFor(c.id)
          : const <UserChapterImage>[];
      chapterJson.add({
        'id': c.id,
        'masterId': c.masterId,
        'masterKind': own ? 'own' : 'official',
        if (!own && officialMasterNames[c.masterId] != null)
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
            _imageJson(i.id, i.mimeType, i.sortOrder, i.createdAt, i.bytes),
        ],
      });
    }
    final notes = <Map<String, Object?>>[];
    for (final n in await _exportNotes()) {
      final own =
          n['targetType'] == NoteTargets.chapter &&
          ownChapterIds.contains(n['targetId']);
      if (own ? !options.ownMasters : !options.additions) continue;
      final body = options.notes ? n['body'] as String : '';
      final images = options.images ? n['images'] as List : const [];
      if (body.trim().isEmpty && images.isEmpty) continue;
      notes.add({...n, 'body': body, 'images': images});
    }
    return {
      'format': kOwnSourcesFormat,
      'formatVersion': kOwnSourcesFormatVersion,
      'exportedAt': _clock().toIso8601String(),
      'source': 'Eigene Quelle (Nutzer)',
      'contents': options.toJson(),
      'masters': options.ownMasters
          ? [
              for (final m in masters)
                {
                  'id': m.id,
                  'name': m.name,
                  'bio': m.bio,
                  'createdAt': m.createdAt.toUtc().toIso8601String(),
                  'updatedAt': m.updatedAt.toUtc().toIso8601String(),
                },
            ]
          : const [],
      'chapters': chapterJson,
      'notes': notes,
    };
  }

  static Map<String, Object?> _imageJson(
    String id,
    String mimeType,
    int sortOrder,
    DateTime createdAt,
    Uint8List bytes,
  ) => {
    'id': id,
    'mimeType': mimeType,
    'sortOrder': sortOrder,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'data': base64Encode(bytes),
  };

  /// Number of local notes (chapter and technique) with text or images.
  Future<int> countNotes() async => (await _exportNotes()).length;

  /// What an export with everything would contain (for the export dialog).
  Future<OwnFilePreview> previewLocal({
    Map<String, String> officialMasterNames = const {},
  }) async {
    final data = await exportJson(officialMasterNames: officialMasterNames);
    return OwnFilePreview.of(data);
  }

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
            _imageJson(i.id, i.mimeType, i.sortOrder, i.createdAt, i.bytes),
        ],
      });
    }
    return out;
  }

  Future<String> exportJsonString({
    Map<String, String> officialMasterNames = const {},
    OwnExportOptions options = const OwnExportOptions(),
  }) async {
    final data = await exportJson(
      officialMasterNames: officialMasterNames,
      options: options,
    );
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  /// Decodes and validates a file (any supported format version).
  static Map<String, dynamic> parseFile(String raw) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException catch (e) {
      throw OwnSourcesFormatException('Invalid JSON: ${e.message}');
    }
    if (decoded is! Map<String, dynamic>) {
      throw OwnSourcesFormatException('Expected a JSON object');
    }
    _checkFormat(decoded);
    return decoded;
  }

  static void _checkFormat(Map<String, dynamic> data) {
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
  }

  Future<OwnImportResult> importJsonString(
    String raw, {
    OwnImportOptions options = const OwnImportOptions(),
  }) => importJson(parseFile(raw), options: options);

  /// Imports a file without overwriting or dropping anything:
  /// - entries that are already here unchanged (same id or same master
  ///   name / same chapter title and text) stay as they are; missing images
  ///   are added to them;
  /// - an entry whose id exists with different content is added again as a
  ///   copy with a new id (in doubt: twice rather than lost);
  /// - a note on an item that already has a note gets the imported text
  ///   appended below a dated divider; images are added.
  /// [options] limits the import to the chosen parts.
  Future<OwnImportResult> importJson(
    Map<String, dynamic> data, {
    OwnImportOptions options = const OwnImportOptions(),
  }) async {
    _checkFormat(data);
    final masters = options.ownMasters
        ? ((data['masters'] as List?) ?? const [])
        : const [];
    final fileOwnMasterIds = {
      for (final m in (data['masters'] as List?) ?? const [])
        if (m is Map && m['id'] is String) m['id'] as String,
    };
    bool chapterIsOwn(Map raw) {
      final kind = raw['masterKind'];
      if (kind is String) return kind == 'own';
      return fileOwnMasterIds.contains(raw['masterId']);
    }

    final allChapters = ((data['chapters'] as List?) ?? const [])
        .whereType<Map>()
        .toList();
    final fileOwnChapterIds = {
      for (final c in allChapters)
        if (chapterIsOwn(c) && c['id'] is String) c['id'] as String,
    };
    final chapters = [
      for (final c in allChapters)
        if (chapterIsOwn(c) ? options.ownMasters : options.additions) c,
    ];
    final notes = [
      for (final n in ((data['notes'] as List?) ?? const []).whereType<Map>())
        if ((n['targetType'] == NoteTargets.chapter &&
                fileOwnChapterIds.contains(n['targetId']))
            ? options.ownMasters
            : options.additions)
          n,
    ];

    final r = _ImportCounter();
    final masterIdMap = <String, String>{};
    final chapterIdMap = <String, String>{};
    final touchedMasters = <String>{};
    final touchedChapters = <String>{};
    await db.transaction(() async {
      for (final raw in masters) {
        if (raw is! Map) continue;
        final id = raw['id'];
        final name = raw['name'];
        if (id is! String || name is! String || name.trim().isEmpty) {
          r.mastersSkipped++;
          continue;
        }
        final updatedAt = _parseDate(raw['updatedAt']) ?? _clock();
        final bio = _blankToNull(raw['bio'] as String?);
        final byId = await getMaster(id);
        final same = byId != null && _sameName(byId.name, name)
            ? byId
            : (byId == null ? await _masterByName(name) : null);
        if (same != null) {
          masterIdMap[id] = same.id;
          final localBio = (same.bio ?? '').trim();
          String? newBio;
          if (bio != null && localBio.isEmpty) {
            // Filling an empty field is not overwriting.
            newBio = bio;
          } else if (bio != null && !localBio.contains(bio.trim())) {
            // H2: a different biography used to be dropped. It is appended
            // below the local one, like note text.
            newBio =
                '${same.bio!.trimRight()}\n\n${_importStamp()}\n'
                '${bio.trim()}';
          }
          if (newBio != null) {
            await (db.update(db.userMasters)
                  ..where((t) => t.id.equals(same.id)))
                .write(UserMastersCompanion(bio: Value(newBio)));
            touchedMasters.add(same.id);
            r.mastersMerged++;
          } else {
            r.mastersSkipped++;
          }
          continue;
        }
        // New master, or the id is taken by another master: new copy.
        final newId = byId == null ? id : _uuid.v4();
        if (byId != null) r.mastersDuplicated++;
        await db
            .into(db.userMasters)
            .insert(
              UserMaster(
                id: newId,
                name: name.trim(),
                bio: bio,
                createdAt: _parseDate(raw['createdAt']) ?? updatedAt,
                updatedAt: updatedAt,
              ),
            );
        masterIdMap[id] = newId;
        touchedMasters.add(newId);
        if (byId == null) r.mastersAdded++;
      }

      // Pass 1: rows (parents fixed in pass 2, ids may change).
      final inserted = <String, String?>{}; // local id -> file parentId
      for (final raw in chapters) {
        final id = raw['id'];
        final masterId = raw['masterId'];
        final title = raw['title'];
        if (id is! String ||
            masterId is! String ||
            title is! String ||
            title.trim().isEmpty) {
          r.chaptersSkipped++;
          continue;
        }
        if (chapterIsOwn(raw) && !masterIdMap.containsKey(masterId)) {
          // Own master not in this import (deselected or invalid) and not
          // known here: keep the chapter under its master id only if that
          // master exists locally.
          if (await getMaster(masterId) == null) {
            r.chaptersSkipped++;
            continue;
          }
        }
        final targetMaster = masterIdMap[masterId] ?? masterId;
        final updatedAt = _parseDate(raw['updatedAt']) ?? _clock();
        final draft = UserChapter(
          id: id,
          masterId: targetMaster,
          parentId: null,
          sortOrder: (raw['sortOrder'] as num?)?.toInt() ?? 0,
          title: title.trim(),
          originalText: _blankToNull(raw['originalText'] as String?),
          transcription: _blankToNull(raw['transcription'] as String?),
          translation: _blankToNull(raw['translation'] as String?),
          createdAt: _parseDate(raw['createdAt']) ?? updatedAt,
          updatedAt: updatedAt,
        );
        final byId = await getChapter(id);
        UserChapter? same;
        if (byId != null && _mergeable(byId, draft)) {
          same = byId;
        } else if (byId == null) {
          same = await _chapterTwin(draft);
        }
        final images = options.images
            ? ((raw['images'] as List?) ?? const [])
            : const [];
        if (same != null) {
          chapterIdMap[id] = same.id;
          // H2: texts that are empty here are filled from the file. Texts
          // that differ on both sides never meet here (_mergeable): such a
          // chapter is imported as its own row instead of being dropped.
          final filled = await _fillEmptyTexts(same, draft);
          final added = await _addChapterImages(same.id, images, updatedAt, r);
          if (filled) touchedChapters.add(same.id);
          if (added > 0 || filled) {
            r.chaptersMerged++;
            r.imagesAdded += added;
            touchedChapters.add(same.id);
          } else {
            r.chaptersSkipped++;
          }
          continue;
        }
        final newId = byId == null ? id : _uuid.v4();
        await db.into(db.userChapters).insert(draft.copyWith(id: newId));
        chapterIdMap[id] = newId;
        inserted[newId] = raw['parentId'] as String?;
        touchedChapters.add(newId);
        r.imagesAdded += await _addChapterImages(newId, images, updatedAt, r);
        if (byId == null) {
          r.chaptersAdded++;
        } else {
          r.chaptersDuplicated++;
        }
      }
      // Pass 2: parents of the new rows (mapped ids; unknown -> top level).
      for (final e in inserted.entries) {
        final fileParent = e.value;
        if (fileParent == null) continue;
        final parent =
            chapterIdMap[fileParent] ??
            ((await getChapter(fileParent)) != null ? fileParent : null);
        if (parent == null || parent == e.key) continue;
        await (db.update(db.userChapters)..where((t) => t.id.equals(e.key)))
            .write(UserChaptersCompanion(parentId: Value(parent)));
      }

      final stamp = _importStamp();
      for (final raw in notes) {
        final type = raw['targetType'];
        final fileTarget = raw['targetId'];
        if (type is! String ||
            fileTarget is! String ||
            (type != NoteTargets.chapter && type != NoteTargets.technique)) {
          r.notesSkipped++;
          continue;
        }
        final targetId = type == NoteTargets.chapter
            ? (chapterIdMap[fileTarget] ?? fileTarget)
            : fileTarget;
        final updatedAt = _parseDate(raw['updatedAt']) ?? _clock();
        final body = options.notes ? ((raw['body'] as String?) ?? '') : '';
        final images = options.images
            ? ((raw['images'] as List?) ?? const [])
            : const [];
        final existing =
            await (db.select(db.localNotes)..where(
                  (t) =>
                      t.targetType.equals(type) & t.targetId.equals(targetId),
                ))
                .getSingleOrNull();
        final local = existing?.body ?? '';
        final incoming = body.trim();
        var changed = false;
        String? newBody;
        if (incoming.isNotEmpty && !local.contains(incoming)) {
          newBody = local.trim().isEmpty
              ? body
              : '${local.trimRight()}\n\n$stamp\n$incoming';
        }
        final hadAnything =
            local.trim().isNotEmpty ||
            await _noteImageCount(type, targetId) > 0;
        if (newBody != null) {
          await db
              .into(db.localNotes)
              .insertOnConflictUpdate(
                LocalNotesCompanion.insert(
                  targetType: type,
                  targetId: targetId,
                  body: Value(newBody),
                  updatedAt: hadAnything ? _clock() : updatedAt,
                ),
              );
          changed = true;
        }
        final addedImages = await _addNoteImages(
          type,
          targetId,
          images,
          updatedAt,
          r,
        );
        if (addedImages > 0) {
          r.imagesAdded += addedImages;
          if (newBody == null) {
            // Touch/create the note row so the images have a parent.
            await db
                .into(db.localNotes)
                .insertOnConflictUpdate(
                  LocalNotesCompanion.insert(
                    targetType: type,
                    targetId: targetId,
                    body: Value(local),
                    updatedAt: hadAnything ? _clock() : updatedAt,
                  ),
                );
          }
          changed = true;
        }
        if (!changed) {
          r.notesSkipped++;
        } else if (hadAnything) {
          r.notesMerged++;
        } else {
          r.notesAdded++;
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
    return r.result();
  }

  String _importStamp() {
    final d = _clock().toLocal();
    String two(int v) => v.toString().padLeft(2, '0');
    return '——— Import ${two(d.day)}.${two(d.month)}.${d.year} '
        '${two(d.hour)}:${two(d.minute)} ———';
  }

  Future<int> _noteImageCount(String type, String targetId) async =>
      (await (db.select(db.localNoteImages)..where(
                (t) => t.targetType.equals(type) & t.targetId.equals(targetId),
              ))
              .get())
          .length;

  /// Readable pictures from a file, with the MIME type taken from the
  /// bytes (not the file's label). Everything else is counted in
  /// [r.imagesSkipped] (H2).
  static List<(Uint8List bytes, String mimeType, Map img)> _decodeImages(
    List images,
    _ImportCounter r,
  ) {
    final out = <(Uint8List, String, Map)>[];
    for (final img in images) {
      if (img is! Map || img['data'] is! String) {
        r.imagesSkipped++;
        continue;
      }
      final Uint8List bytes;
      try {
        bytes = base64Decode(img['data'] as String);
      } on FormatException {
        r.imagesSkipped++;
        continue;
      }
      final mime = sniffImageMime(bytes);
      if (mime == null) {
        r.imagesSkipped++;
        continue;
      }
      out.add((bytes, mime, img));
    }
    return out;
  }

  /// MIME type of common picture formats by their first bytes, or null
  /// when the bytes are not a picture the app can show.
  static String? sniffImageMime(Uint8List b) {
    bool at(int offset, List<int> sig) {
      if (b.length < offset + sig.length) return false;
      for (var i = 0; i < sig.length; i++) {
        if (b[offset + i] != sig[i]) return false;
      }
      return true;
    }

    if (at(0, const [0xFF, 0xD8, 0xFF])) return 'image/jpeg';
    if (at(0, const [0x89, 0x50, 0x4E, 0x47])) return 'image/png';
    if (at(0, 'GIF8'.codeUnits)) return 'image/gif';
    if (at(0, 'RIFF'.codeUnits) && at(8, 'WEBP'.codeUnits)) {
      return 'image/webp';
    }
    if (at(0, 'BM'.codeUnits)) return 'image/bmp';
    if (at(4, 'ftyp'.codeUnits)) {
      for (final brand in const ['heic', 'heix', 'heif', 'mif1', 'msf1']) {
        if (at(8, brand.codeUnits)) return 'image/heic';
      }
    }
    return null;
  }

  static bool _sameBytes(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Adds images that are not already on the chapter (same bytes = same
  /// image). Returns how many were added.
  Future<int> _addChapterImages(
    String chapterId,
    List images,
    DateTime fallbackDate,
    _ImportCounter r,
  ) async {
    if (images.isEmpty) return 0;
    final existing = await imagesFor(chapterId);
    var order = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    var added = 0;
    for (final (bytes, mime, img) in _decodeImages(images, r)) {
      if (existing.any((e) => _sameBytes(e.bytes, bytes))) continue;
      final wanted = img['id'] as String?;
      final taken =
          wanted == null ||
          await (db.select(
                db.userChapterImages,
              )..where((t) => t.id.equals(wanted))).getSingleOrNull() !=
              null;
      await db
          .into(db.userChapterImages)
          .insert(
            UserChapterImage(
              id: taken ? _uuid.v4() : wanted,
              chapterId: chapterId,
              bytes: bytes,
              mimeType: mime,
              sortOrder: order++,
              createdAt: _parseDate(img['createdAt']) ?? fallbackDate,
            ),
          );
      added++;
    }
    return added;
  }

  Future<int> _addNoteImages(
    String type,
    String targetId,
    List images,
    DateTime fallbackDate,
    _ImportCounter r,
  ) async {
    if (images.isEmpty) return 0;
    final existing =
        await (db.select(db.localNoteImages)..where(
              (t) => t.targetType.equals(type) & t.targetId.equals(targetId),
            ))
            .get();
    var order = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    var added = 0;
    for (final (bytes, mime, img) in _decodeImages(images, r)) {
      if (existing.any((e) => _sameBytes(e.bytes, bytes))) continue;
      final wanted = img['id'] as String?;
      final taken =
          wanted == null ||
          await (db.select(
                db.localNoteImages,
              )..where((t) => t.id.equals(wanted))).getSingleOrNull() !=
              null;
      await db
          .into(db.localNoteImages)
          .insert(
            LocalNoteImagesCompanion.insert(
              id: taken ? _uuid.v4() : wanted,
              targetType: type,
              targetId: targetId,
              bytes: bytes,
              mimeType: Value(mime),
              sortOrder: Value(order++),
              createdAt: _parseDate(img['createdAt']) ?? fallbackDate,
            ),
          );
      added++;
    }
    return added;
  }

  static bool _sameName(String a, String b) =>
      a.trim().toLowerCase() == b.trim().toLowerCase();

  static String _norm(String? v) => (v ?? '').trim();

  Future<UserMaster?> _masterByName(String name) async {
    final all = await listMasters();
    for (final m in all) {
      if (_sameName(m.name, name)) return m;
    }
    return null;
  }

  /// True when [incoming] is the same chapter as [local] apart from texts
  /// that one side leaves empty: same master and title, and every text is
  /// equal or empty on one side. A text that differs on both sides makes
  /// it a different chapter (H2: the file's version is kept as its own row
  /// instead of being dropped).
  static bool _mergeable(UserChapter local, UserChapter incoming) {
    bool fits(String? a, String? b) =>
        _norm(a).isEmpty || _norm(b).isEmpty || _norm(a) == _norm(b);
    return local.masterId == incoming.masterId &&
        _sameName(local.title, incoming.title) &&
        fits(local.originalText, incoming.originalText) &&
        fits(local.transcription, incoming.transcription) &&
        fits(local.translation, incoming.translation);
  }

  /// Copies texts that are empty in [local] from [incoming]. Never replaces
  /// a text. Returns whether anything was written.
  Future<bool> _fillEmptyTexts(UserChapter local, UserChapter incoming) async {
    String? fill(String? mine, String? theirs) =>
        _norm(mine).isEmpty && _norm(theirs).isNotEmpty ? theirs : null;
    final original = fill(local.originalText, incoming.originalText);
    final transcription = fill(local.transcription, incoming.transcription);
    final translation = fill(local.translation, incoming.translation);
    if (original == null && transcription == null && translation == null) {
      return false;
    }
    await (db.update(
      db.userChapters,
    )..where((t) => t.id.equals(local.id))).write(
      UserChaptersCompanion(
        originalText: original == null ? const Value.absent() : Value(original),
        transcription: transcription == null
            ? const Value.absent()
            : Value(transcription),
        translation: translation == null
            ? const Value.absent()
            : Value(translation),
        updatedAt: Value(_clock()),
      ),
    );
    return true;
  }

  /// The same chapter created elsewhere (other id): same master, title and
  /// transcription, and no text that differs on both sides.
  Future<UserChapter?> _chapterTwin(UserChapter c) async {
    final rows = await listChapters(masterId: c.masterId);
    for (final r in rows) {
      if (_sameName(r.title, c.title) &&
          _norm(r.transcription) == _norm(c.transcription) &&
          _mergeable(r, c)) {
        return r;
      }
    }
    return null;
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
