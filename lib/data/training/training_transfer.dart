import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/training/block_ref.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/ui/pose/pose_png.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

/// Portable training file, sibling of `hema-own-sources`.
const kTrainingFormat = 'hema-training';

/// v2: optional `contents` and per-folder `sessions`; v1 files still import.
const kTrainingFormatVersion = 2;

enum TransferFileKind { training, ownSources, unknown }

/// Decides how a picked/opened `.json` is handled. Never throws.
TransferFileKind detectTransferFile(String text) {
  try {
    final data = jsonDecode(text);
    if (data is! Map) return TransferFileKind.unknown;
    final format = data['format'];
    if (format == kTrainingFormat) return TransferFileKind.training;
    if (format == kOwnSourcesFormat) return TransferFileKind.ownSources;
  } catch (_) {}
  return TransferFileKind.unknown;
}

/// What the user picked for an export (mixed selection allowed).
class TrainingSelection {
  const TrainingSelection({
    this.folderIds = const {},
    this.blockIds = const {},
    this.techniqueIds = const {},
  });

  final Set<String> folderIds;
  final Set<String> blockIds;
  final Set<String> techniqueIds;

  bool get isEmpty =>
      folderIds.isEmpty && blockIds.isEmpty && techniqueIds.isEmpty;
  int get count => folderIds.length + blockIds.length + techniqueIds.length;

  TrainingSelection toggle({
    String? folderId,
    String? blockId,
    String? techniqueId,
  }) {
    Set<String> flip(Set<String> s, String? id) {
      if (id == null) return s;
      final n = {...s};
      if (!n.remove(id)) n.add(id);
      return n;
    }

    return TrainingSelection(
      folderIds: flip(folderIds, folderId),
      blockIds: flip(blockIds, blockId),
      techniqueIds: flip(techniqueIds, techniqueId),
    );
  }
}

/// A technique that is left out of the file because required attribution
/// is missing (never dropped silently: the confirm dialog lists it).
class ExcludedTechnique {
  const ExcludedTechnique({
    required this.name,
    required this.missing,
    this.folderName,
  });

  final String name;
  final List<String> missing;
  final String? folderName;
}

class TrainingExportPlan {
  const TrainingExportPlan({
    required this.folders,
    required this.looseBlocks,
    required this.looseTechniques,
    required this.excluded,
    required this.userImageCount,
    this.poseCount = 0,
    this.sessions = const {},
  });

  /// Pose drawings (PNG made in the pose editor): not photos of people or
  /// places, so they always travel with the block.
  final int poseCount;

  /// Sessions per exported folder id (only written with opt-in).
  final Map<String, List<(LocalTrainingSession, List<LocalSessionEntry>)>>
  sessions;
  int get sessionCount => sessions.values.fold(0, (n, l) => n + l.length);

  /// (folder, exportable blocks)
  final List<(TrainingFolder, List<BlockWithImages>)> folders;
  final List<BlockWithImages> looseBlocks;
  final List<TechniqueSnapshot> looseTechniques;
  final List<ExcludedTechnique> excluded;

  /// Own photos on the exported blocks (only written with opt-in).
  final int userImageCount;

  int get folderCount => folders.length;
  int get blockCount =>
      folders.fold(0, (n, f) => n + f.$2.length) + looseBlocks.length;
  int get techniqueCount => looseTechniques.length;
  bool get isEmpty =>
      folders.isEmpty && looseBlocks.isEmpty && looseTechniques.isEmpty;
}

class TrainingExporter {
  TrainingExporter(this._repo);

  final TrainingRepository _repo;

  bool _blockExportable(TrainingBlock b) =>
      b.techniqueOrigin == TechniqueOrigin.none ||
      TechniqueSnapshot.fromBlock(b).missingAttribution().isEmpty;

  ExcludedTechnique _excluded(TrainingBlock b, String? folder) =>
      ExcludedTechnique(
        name: b.techniqueName ?? b.techniqueSlug ?? b.techniqueId ?? '?',
        missing: TechniqueSnapshot.fromBlock(b).missingAttribution(),
        folderName: folder,
      );

  Future<TrainingExportPlan> plan(
    TrainingSelection selection, {
    String lang = 'de',
  }) async {
    final folders = <(TrainingFolder, List<BlockWithImages>)>[];
    final excluded = <ExcludedTechnique>[];
    final coveredBlocks = <String>{};
    var images = 0;
    var poses = 0;
    void countImages(BlockWithImages b) {
      for (final i in b.images) {
        isPoseImage(i.bytes) ? poses++ : images++;
      }
    }

    // Selected folders plus everything below them, parents first.
    final folderOrder = <String>[];
    final sessions =
        <String, List<(LocalTrainingSession, List<LocalSessionEntry>)>>{};
    Future<void> addTree(String id) async {
      if (folderOrder.contains(id)) return;
      final d = await _repo.getFolderDetail(id);
      if (d == null) return;
      folderOrder.add(id);
      for (final sub in d.subfolders) {
        await addTree(sub.folder.id);
      }
    }

    for (final id in selection.folderIds) {
      await addTree(id);
    }
    for (final id in folderOrder) {
      final d = await _repo.getFolderDetail(id);
      if (d == null) continue;
      final ok = <BlockWithImages>[];
      for (final b in d.blocks) {
        coveredBlocks.add(b.block.id);
        if (_blockExportable(b.block)) {
          ok.add(b);
          countImages(b);
        } else {
          excluded.add(_excluded(b.block, d.folder.name));
        }
      }
      folders.add((d.folder, ok));
      final runs = await _repo.sessionsForFolder(id);
      if (runs.isNotEmpty) sessions[id] = runs;
    }
    final loose = <BlockWithImages>[];
    for (final id in selection.blockIds) {
      if (coveredBlocks.contains(id)) continue;
      final b = await _repo.getBlock(id);
      if (b == null) continue;
      if (_blockExportable(b.block)) {
        loose.add(b);
        countImages(b);
      } else {
        excluded.add(_excluded(b.block, null));
      }
    }
    final techniques = <TechniqueSnapshot>[];
    for (final id in selection.techniqueIds) {
      final s = await _repo.snapshotForTechnique(id, lang: lang);
      if (s == null) continue;
      final missing = s.missingAttribution();
      if (missing.isEmpty) {
        techniques.add(s);
      } else {
        excluded.add(ExcludedTechnique(name: s.name ?? s.id, missing: missing));
      }
    }
    return TrainingExportPlan(
      folders: folders,
      looseBlocks: loose,
      looseTechniques: techniques,
      excluded: excluded,
      userImageCount: images,
      poseCount: poses,
      sessions: sessions,
    );
  }

  static Map<String, dynamic> techniqueRef(TechniqueSnapshot s) => {
    'id': s.id,
    'stableId': s.slug,
    'origin': TechniqueOrigin.catalog,
    'name': s.name,
    if (s.originalName != null) 'originalName': s.originalName,
    'master': s.masterName,
    'chapter': s.chapterTitle,
    if (s.workTitle != null) 'work': s.workTitle,
    if (s.folio != null) 'folio': s.folio,
    'source': {
      'name': s.sourceName,
      if (s.sourceUrl != null) 'url': s.sourceUrl,
      if (s.sourceAuthor != null) 'author': s.sourceAuthor,
    },
    'license': {
      'code': s.licenseCode,
      if (s.licenseUrl != null) 'url': s.licenseUrl,
    },
    'lang': s.lang,
    'aiGenerated': s.isAiGenerated,
  };

  /// Passage reference: catalog id + snapshot/attribution, never the
  /// transcription, translation or scan.
  static Map<String, dynamic> passageRef(TechniqueSnapshot s) => {
    'id': s.passageId,
    'origin': TechniqueOrigin.passage,
    'name': s.name,
    if (s.masterName != null) 'master': s.masterName,
    'chapter': s.chapterTitle,
    'work': s.workTitle,
    'folio': s.folio,
    'source': {
      'name': s.sourceName,
      if (s.sourceUrl != null) 'url': s.sourceUrl,
      if (s.sourceAuthor != null) 'author': s.sourceAuthor,
    },
    'license': {
      'code': s.licenseCode,
      if (s.licenseUrl != null) 'url': s.licenseUrl,
    },
    'lang': s.lang,
    'aiGenerated': s.isAiGenerated,
  };

  /// A drawing saved by the pose editor: a PNG whose pose chunk holds a
  /// pose object. Anything else counts as an own photo.
  static bool isPoseImage(List<int> bytes) {
    final json = readPoseJson(bytes);
    if (json == null) return false;
    try {
      final data = jsonDecode(json);
      return data is Map && data['v'] is num;
    } on FormatException {
      return false;
    }
  }

  static Map<String, dynamic> _block(
    BlockWithImages b,
    int position, {
    required bool includeImages,
    required bool includePoses,
  }) {
    // S1: photos and pose drawings each need their own consent; a pose
    // marker no longer lets a picture past "include own images".
    bool exported(List<int> bytes) =>
        isPoseImage(bytes) ? includePoses : includeImages;
    final isFree = b.block.techniqueOrigin == TechniqueOrigin.none;
    final isPassage = b.isPassage;
    return {
      'id': b.block.id,
      'position': position,
      'kind': isFree
          ? 'free'
          : isPassage
          ? 'passage'
          : 'technique',
      if (isPassage)
        'passage': passageRef(TechniqueSnapshot.fromBlock(b.block))
      else if (!isFree)
        'technique': techniqueRef(TechniqueSnapshot.fromBlock(b.block)),
      if (b.block.note != null) 'note': b.block.note,
      if (b.images.any((i) => exported(i.bytes)))
        'userImages': [
          for (final img in b.images)
            if (exported(img.bytes))
              {'mimeType': img.mimeType, 'data': base64Encode(img.bytes)},
        ],
    };
  }

  /// The file content. Catalog transcription, translation and archive
  /// scans are never embedded; technique and passage refs carry id +
  /// attribution only.
  static Map<String, dynamic> buildJson(
    TrainingExportPlan plan, {
    required bool includeUserImages,
    bool includePoses = false,
    bool includeSessions = false,
    String? exportedBy,
    DateTime? now,
  }) {
    final at = (now ?? DateTime.now()).toUtc();
    final exportedIds = {for (final (f, _) in plan.folders) f.id};
    List<Map<String, dynamic>> sessionsOf(
      TrainingFolder f,
      List<BlockWithImages> blocks,
    ) {
      final index = {for (final (i, b) in blocks.indexed) b.block.id: i};
      return [
        for (final (ses, entries)
            in plan.sessions[f.id] ??
                const <(LocalTrainingSession, List<LocalSessionEntry>)>[])
          {
            'title': ses.title,
            'startedAt': ses.startedAt.toUtc().toIso8601String(),
            if (ses.endedAt != null)
              'endedAt': ses.endedAt!.toUtc().toIso8601String(),
            if (ses.notes != null) 'notes': ses.notes,
            'entries': [
              for (final e in entries)
                {
                  if (index[e.blockId] != null) 'block': index[e.blockId],
                  if (e.techniqueId != null) 'techniqueId': e.techniqueId,
                  if (e.durationSeconds != null)
                    'durationSeconds': e.durationSeconds,
                  if (e.notes != null) 'notes': e.notes,
                  'sortOrder': e.sortOrder,
                },
            ],
          },
      ];
    }

    return {
      'format': kTrainingFormat,
      'formatVersion': kTrainingFormatVersion,
      'exportedAt': at.toIso8601String(),
      if (exportedBy != null && exportedBy.trim().isNotEmpty)
        'exportedBy': exportedBy.trim(),
      'policy': {
        'catalogText': 'id-and-attribution-only',
        'archiveScans': 'not-included',
        'userImages': includeUserImages ? 'included-opt-in' : 'not-included',
        'poses': includePoses ? 'included-opt-in' : 'not-included',
      },
      'contents': {
        'folders': plan.folderCount,
        'blocks': plan.blockCount,
        'userImages': includeUserImages,
        'poses': includePoses ? plan.poseCount : 0,
        'sessions': includeSessions && plan.sessionCount > 0,
      },
      'folders': [
        for (final (f, blocks) in plan.folders)
          {
            'id': f.id,
            // Nesting: only when the parent is part of the file as well.
            if (f.parentId != null && exportedIds.contains(f.parentId))
              'parent': f.parentId,
            'name': f.name,
            if (f.notes != null) 'notes': f.notes,
            'blocks': [
              for (final (i, b) in blocks.indexed)
                _block(
                  b,
                  i,
                  includeImages: includeUserImages,
                  includePoses: includePoses,
                ),
            ],
            if (includeSessions && (plan.sessions[f.id]?.isNotEmpty ?? false))
              'sessions': sessionsOf(f, blocks),
          },
      ],
      'blocks': [
        for (final (i, b) in plan.looseBlocks.indexed)
          _block(
            b,
            i,
            includeImages: includeUserImages,
            includePoses: includePoses,
          ),
      ],
      'techniques': [for (final t in plan.looseTechniques) techniqueRef(t)],
    };
  }

  static String fileName(DateTime now) {
    String two(int v) => v.toString().padLeft(2, '0');
    return 'hema-training-${now.year}${two(now.month)}${two(now.day)}'
        '-${two(now.hour)}${two(now.minute)}.json';
  }
}

// ------------------------------------------------------------------ import

class ImportedBlock {
  const ImportedBlock({
    this.technique,
    this.passage,
    this.note,
    this.images = const [],
  });

  /// Technique ref; null for free and passage blocks.
  final TechniqueSnapshot? technique;

  /// Passage ref (snapshot with passageId); null otherwise.
  final TechniqueSnapshot? passage;
  final String? note;
  final List<(Uint8List, String)> images;

  bool get isFree => technique == null && passage == null;
}

class ImportedSessionEntry {
  const ImportedSessionEntry({
    this.blockIndex,
    this.techniqueId,
    this.durationSeconds,
    this.notes,
    this.sortOrder = 0,
  });

  /// Index of the block inside the same folder in the file.
  final int? blockIndex;
  final String? techniqueId;
  final int? durationSeconds;
  final String? notes;
  final int sortOrder;
}

/// One run of a folder (training history), optional since format v2.
class ImportedSession {
  const ImportedSession({
    required this.title,
    required this.startedAt,
    this.endedAt,
    this.notes,
    this.entries = const [],
  });

  final String title;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? notes;
  final List<ImportedSessionEntry> entries;
}

class ImportedFolder {
  const ImportedFolder({
    required this.name,
    this.notes,
    required this.blocks,
    this.id,
    this.parentId,
    this.sessions = const [],
  });

  final List<ImportedSession> sessions;

  /// Id inside the file and the id of its parent folder in the same file
  /// (nesting); both null for files without hierarchy.
  final String? id;
  final String? parentId;
  final String name;
  final String? notes;
  final List<ImportedBlock> blocks;
}

/// A validated file, before anything is written.
class TrainingImportPreview {
  const TrainingImportPreview({
    required this.folders,
    required this.looseBlocks,
    this.exportedBy,
    this.exportedAt,
    this.photosNotIncluded = false,
  });

  /// The exporter left the photos out (policy `not-included`).
  final bool photosNotIncluded;

  final List<ImportedFolder> folders;

  /// Loose blocks and loose techniques (as technique blocks), in file order.
  final List<ImportedBlock> looseBlocks;
  final String? exportedBy;
  final DateTime? exportedAt;

  int get blockCount =>
      folders.fold(0, (n, f) => n + f.blocks.length) + looseBlocks.length;

  int get sessionCount => folders.fold(0, (n, f) => n + f.sessions.length);

  int get imageCount => [
    for (final f in folders) ...f.blocks,
    ...looseBlocks,
  ].fold(0, (n, b) => n + b.images.length);
}

/// What the user ticked in the import overview. Nothing is ever merged
/// into or overwritten in an existing folder: each imported folder is a new
/// folder (suffix on a name clash), loose blocks are appended.
class TrainingImportSelection {
  const TrainingImportSelection({
    this.folderIndexes,
    this.looseBlocks = true,
    this.images = true,
    this.sessions = true,
  });

  /// Indexes into [TrainingImportPreview.folders]; null = all.
  final Set<int>? folderIndexes;
  final bool looseBlocks;
  final bool images;
  final bool sessions;

  bool takesFolder(int i) => folderIndexes?.contains(i) ?? true;

  bool isEmptyFor(TrainingImportPreview p) =>
      !(looseBlocks && p.looseBlocks.isNotEmpty) &&
      !List.generate(p.folders.length, takesFolder).contains(true);
}

class TrainingImportResult {
  const TrainingImportResult({
    required this.folderIds,
    required this.blocks,
    required this.placeholders,
    this.looseTargetFolderId,
    this.sessions = 0,
  });

  final int sessions;

  final List<String> folderIds;
  final int blocks;
  final int placeholders;
  final String? looseTargetFolderId;
}

/// Thrown for unreadable or foreign files: rejected as a whole.
class TrainingFileException implements Exception {
  const TrainingFileException(this.reason);

  /// `not-json`, `wrong-format`, `newer-version`, `invalid:<detail>`.
  final String reason;

  @override
  String toString() => 'TrainingFileException($reason)';
}

class TrainingImporter {
  TrainingImporter(this._db, this._repo, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final HemaDatabase _db;
  final TrainingRepository _repo;
  final Uuid _uuid;

  static String? _str(Object? v, String field) {
    if (v == null) return null;
    if (v is String) return v;
    throw TrainingFileException('invalid:$field');
  }

  static Map<String, dynamic> _map(Object? v, String field) {
    if (v is Map) return Map<String, dynamic>.from(v);
    throw TrainingFileException('invalid:$field');
  }

  static List<Object?> _list(Object? v, String field) {
    if (v == null) return const [];
    if (v is List) return v;
    throw TrainingFileException('invalid:$field');
  }

  static TechniqueSnapshot _ref(Object? raw, String where) {
    final m = _map(raw, where);
    final id = _str(m['id'], '$where.id');
    final name = _str(m['name'], '$where.name');
    if ((id == null || id.isEmpty) && (name == null || name.isEmpty)) {
      throw TrainingFileException('invalid:$where');
    }
    final source = m['source'] == null
        ? const {}
        : _map(m['source'], '$where.source');
    final license = m['license'] == null
        ? const {}
        : _map(m['license'], '$where.license');
    return TechniqueSnapshot(
      id: id ?? '',
      slug: _str(m['stableId'], '$where.stableId'),
      name: name,
      originalName: _str(m['originalName'], '$where.originalName'),
      masterName: _str(m['master'], '$where.master'),
      chapterTitle: _str(m['chapter'], '$where.chapter'),
      workTitle: _str(m['work'], '$where.work'),
      folio: _str(m['folio'], '$where.folio'),
      sourceName: _str(source['name'], '$where.source.name'),
      sourceUrl: _str(source['url'], '$where.source.url'),
      sourceAuthor: _str(source['author'], '$where.source.author'),
      licenseCode: _str(license['code'], '$where.license.code'),
      licenseUrl: _str(license['url'], '$where.license.url'),
      lang: _str(m['lang'], '$where.lang'),
      isAiGenerated: m['aiGenerated'] == true,
    );
  }

  static TechniqueSnapshot _passageRef(Object? raw, String where) {
    final m = _map(raw, where);
    final id = _str(m['id'], '$where.id');
    if (id == null || id.isEmpty) {
      throw TrainingFileException('invalid:$where.id');
    }
    final source = m['source'] == null
        ? const {}
        : _map(m['source'], '$where.source');
    final license = m['license'] == null
        ? const {}
        : _map(m['license'], '$where.license');
    return TechniqueSnapshot(
      id: '',
      passageId: id,
      name: _str(m['name'], '$where.name'),
      masterName: _str(m['master'], '$where.master'),
      chapterTitle: _str(m['chapter'], '$where.chapter'),
      workTitle: _str(m['work'], '$where.work'),
      folio: _str(m['folio'], '$where.folio'),
      sourceName: _str(source['name'], '$where.source.name'),
      sourceUrl: _str(source['url'], '$where.source.url'),
      sourceAuthor: _str(source['author'], '$where.source.author'),
      licenseCode: _str(license['code'], '$where.license.code'),
      licenseUrl: _str(license['url'], '$where.license.url'),
      lang: _str(m['lang'], '$where.lang'),
      isAiGenerated: m['aiGenerated'] == true,
    );
  }

  static ImportedBlock _block(Object? raw, String where) {
    final m = _map(raw, where);
    final kind = _str(m['kind'], '$where.kind') ?? 'technique';
    if (kind != 'free' && kind != 'technique' && kind != 'passage') {
      throw TrainingFileException('invalid:$where.kind');
    }
    final images = <(Uint8List, String)>[];
    for (final (i, img) in _list(
      m['userImages'],
      '$where.userImages',
    ).indexed) {
      final im = _map(img, '$where.userImages[$i]');
      final data = _str(im['data'], '$where.userImages[$i].data');
      if (data == null) {
        throw TrainingFileException('invalid:$where.userImages');
      }
      try {
        images.add((
          base64Decode(data),
          _str(im['mimeType'], 'mimeType') ?? 'image/jpeg',
        ));
      } on FormatException {
        throw TrainingFileException('invalid:$where.userImages[$i]');
      }
    }
    return ImportedBlock(
      technique: kind == 'technique'
          ? _ref(m['technique'], '$where.technique')
          : null,
      passage: kind == 'passage'
          ? _passageRef(m['passage'], '$where.passage')
          : null,
      note: _str(m['note'], '$where.note'),
      images: images,
    );
  }

  /// Validates the whole file first; throws [TrainingFileException].
  static TrainingImportPreview parse(String text) {
    Object? data;
    try {
      data = jsonDecode(text);
    } catch (_) {
      throw const TrainingFileException('not-json');
    }
    if (data is! Map || data['format'] != kTrainingFormat) {
      throw const TrainingFileException('wrong-format');
    }
    final version = data['formatVersion'];
    if (version is! int || version < 1) {
      throw const TrainingFileException('invalid:formatVersion');
    }
    if (version > kTrainingFormatVersion) {
      throw const TrainingFileException('newer-version');
    }
    final folders = <ImportedFolder>[];
    for (final (i, raw) in _list(data['folders'], 'folders').indexed) {
      final f = _map(raw, 'folders[$i]');
      final name = _str(f['name'], 'folders[$i].name');
      if (name == null || name.trim().isEmpty) {
        throw TrainingFileException('invalid:folders[$i].name');
      }
      final blocks = _list(f['blocks'], 'folders[$i].blocks').indexed
          .map((e) => _block(e.$2, 'folders[$i].blocks[${e.$1}]'))
          .toList();
      final sessions = <ImportedSession>[];
      for (final (j, rawS) in _list(
        f['sessions'],
        'folders[$i].sessions',
      ).indexed) {
        final where = 'folders[$i].sessions[$j]';
        final m = _map(rawS, where);
        final started = DateTime.tryParse(
          _str(m['startedAt'], '$where.startedAt') ?? '',
        );
        if (started == null) {
          throw TrainingFileException('invalid:$where.startedAt');
        }
        final ended = _str(m['endedAt'], '$where.endedAt');
        sessions.add(
          ImportedSession(
            title: _str(m['title'], '$where.title') ?? name.trim(),
            startedAt: started,
            endedAt: ended == null ? null : DateTime.tryParse(ended),
            notes: _str(m['notes'], '$where.notes'),
            entries: [
              for (final (k, rawE) in _list(
                m['entries'],
                '$where.entries',
              ).indexed)
                () {
                  final e = _map(rawE, '$where.entries[$k]');
                  int? intOf(Object? v) => v is int ? v : null;
                  return ImportedSessionEntry(
                    blockIndex: intOf(e['block']),
                    techniqueId: _str(e['techniqueId'], '$where.techniqueId'),
                    durationSeconds: intOf(e['durationSeconds']),
                    notes: _str(e['notes'], '$where.entries[$k].notes'),
                    sortOrder: intOf(e['sortOrder']) ?? k,
                  );
                }(),
            ],
          ),
        );
      }
      folders.add(
        ImportedFolder(
          sessions: sessions,
          id: _str(f['id'], 'folders[$i].id'),
          parentId: _str(f['parent'], 'folders[$i].parent'),
          name: name.trim(),
          notes: _str(f['notes'], 'folders[$i].notes'),
          blocks: blocks,
        ),
      );
    }
    final loose = <ImportedBlock>[
      for (final (i, raw) in _list(data['blocks'], 'blocks').indexed)
        _block(raw, 'blocks[$i]'),
      for (final (i, raw) in _list(data['techniques'], 'techniques').indexed)
        ImportedBlock(technique: _ref(raw, 'techniques[$i]')),
    ];
    if (folders.isEmpty && loose.isEmpty) {
      throw const TrainingFileException('invalid:empty');
    }
    final exportedAt = _str(data['exportedAt'], 'exportedAt');
    return TrainingImportPreview(
      folders: folders,
      looseBlocks: loose,
      exportedBy: _str(data['exportedBy'], 'exportedBy'),
      exportedAt: exportedAt == null ? null : DateTime.tryParse(exportedAt),
      photosNotIncluded:
          data['policy'] is Map &&
          (data['policy'] as Map)['userImages'] == 'not-included',
    );
  }

  /// Resolves a ref against the local catalog only (offline): by id, then
  /// by stable id (slug). Unknown -> placeholder, never dropped.
  /// Is the passage/chapter/page a block refers to in the local catalog?
  Future<bool> _passageRefExists(String raw) async {
    final ref = BlockRef.parse(raw);
    return switch (ref.kind) {
      BlockRefKind.passage =>
        await (_db.select(
              _db.textPassages,
            )..where((t) => t.id.equals(ref.id))).getSingleOrNull() !=
            null,
      BlockRefKind.chapter =>
        await (_db.select(
              _db.chapters,
            )..where((t) => t.id.equals(ref.id))).getSingleOrNull() !=
            null,
      BlockRefKind.page =>
        await (_db.select(
              _db.sourceImages,
            )..where((t) => t.id.equals(ref.id))).getSingleOrNull() !=
            null,
    };
  }

  Future<(String origin, TechniqueSnapshot snap)> _resolve(
    TechniqueSnapshot ref,
  ) async {
    Technique? hit;
    if (ref.id.isNotEmpty) {
      hit = await (_db.select(
        _db.techniques,
      )..where((t) => t.id.equals(ref.id))).getSingleOrNull();
    }
    if (hit == null && ref.slug != null && ref.slug!.isNotEmpty) {
      hit =
          await (_db.select(_db.techniques)
                ..where((t) => t.slug.equals(ref.slug!))
                ..limit(1))
              .getSingleOrNull();
    }
    if (hit == null) return (TechniqueOrigin.missing, ref);
    return (
      TechniqueOrigin.catalog,
      TechniqueSnapshot(
        id: hit.id,
        slug: ref.slug ?? hit.slug,
        name: ref.name,
        originalName: ref.originalName,
        masterName: ref.masterName,
        chapterTitle: ref.chapterTitle,
        workTitle: ref.workTitle,
        folio: ref.folio,
        sourceName: ref.sourceName,
        sourceUrl: ref.sourceUrl,
        sourceAuthor: ref.sourceAuthor,
        licenseCode: ref.licenseCode,
        licenseUrl: ref.licenseUrl,
        lang: ref.lang,
        isAiGenerated: ref.isAiGenerated,
      ),
    );
  }

  Future<(int, int, List<String>)> _writeBlocks(
    String folderId,
    List<ImportedBlock> blocks,
    int startPosition, {
    bool images = true,
  }) async {
    var placeholders = 0;
    final ids = <String>[];
    final now = DateTime.now().toUtc();
    for (final (i, b) in blocks.indexed) {
      final id = _uuid.v4();
      ids.add(id);
      var companion = LocalTrainingBlocksCompanion.insert(
        id: id,
        folderId: folderId,
        position: Value(startPosition + i),
        techniqueOrigin: const Value(TechniqueOrigin.none),
        note: Value(b.note),
        createdAt: now,
        updatedAt: now,
      );
      if (b.technique != null) {
        final (origin, snap) = await _resolve(b.technique!);
        if (origin == TechniqueOrigin.missing) placeholders++;
        companion = snap.applyTo(
          companion.copyWith(techniqueOrigin: Value(origin)),
        );
      } else if (b.passage != null) {
        // Resolved by id in the local catalog only (offline); unknown ->
        // placeholder with the file's snapshot.
        final hit = await _passageRefExists(b.passage!.passageId!);
        final origin = !hit
            ? TechniqueOrigin.passageMissing
            : TechniqueOrigin.passage;
        if (!hit) placeholders++;
        companion = b.passage!.applyTo(
          companion.copyWith(techniqueOrigin: Value(origin)),
        );
      }
      await _db.into(_db.localTrainingBlocks).insert(companion);
      for (final (j, img) in (images ? b.images : const []).indexed) {
        await _db
            .into(_db.localTrainingBlockImages)
            .insert(
              LocalTrainingBlockImagesCompanion.insert(
                id: _uuid.v4(),
                blockId: id,
                bytes: img.$1,
                mimeType: Value(img.$2),
                sortOrder: Value(j),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    }
    return (blocks.length, placeholders, ids);
  }

  /// Sessions of an imported folder: new ids, linked to the new blocks.
  Future<void> _writeSessions(
    String folderId,
    List<ImportedSession> sessions,
    List<String> blockIds,
  ) async {
    final now = DateTime.now().toUtc();
    for (final ses in sessions) {
      final id = _uuid.v4();
      await _db
          .into(_db.localTrainingSessions)
          .insert(
            LocalTrainingSessionsCompanion.insert(
              id: id,
              title: ses.title,
              startedAt: ses.startedAt,
              endedAt: Value(ses.endedAt),
              notes: Value(ses.notes),
              folderId: Value(folderId),
              pendingRemoteSync: const Value(true),
              createdAt: now,
              updatedAt: now,
            ),
          );
      for (final e in ses.entries) {
        final i = e.blockIndex;
        await _db
            .into(_db.localSessionEntries)
            .insert(
              LocalSessionEntriesCompanion.insert(
                id: _uuid.v4(),
                sessionId: id,
                blockId: Value(
                  i != null && i >= 0 && i < blockIds.length
                      ? blockIds[i]
                      : null,
                ),
                techniqueId: Value(e.techniqueId),
                durationSeconds: Value(e.durationSeconds),
                notes: Value(e.notes),
                sortOrder: Value(e.sortOrder),
                pendingRemoteSync: const Value(true),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    }
  }

  /// Writes the preview: every folder becomes a new folder marked imported
  /// (visible suffix on a name collision, no silent merge). Loose blocks go
  /// to [looseTargetFolderId] or a new folder "[looseFolderBaseName]".
  Future<TrainingImportResult> apply(
    TrainingImportPreview preview, {
    required String importedFrom,
    required String looseFolderBaseName,
    String? looseTargetFolderId,
    DateTime? now,
    TrainingImportSelection selection = const TrainingImportSelection(),
  }) async {
    final at = (now ?? DateTime.now()).toUtc();
    final folderIds = <String>[];
    var blocks = 0;
    var placeholders = 0;
    var sessionCount = 0;
    final chosen = [
      for (final (i, f) in preview.folders.indexed)
        if (selection.takesFolder(i)) f,
    ];
    String? looseTarget;
    await _db.transaction(() async {
      // Parents first; an unknown parent or a cycle imports as top level.
      final fileIds = {
        for (final f in chosen)
          if (f.id != null) f.id!,
      };
      final created = <String, String>{};
      var pending = [...chosen];
      while (pending.isNotEmpty) {
        final ready = pending.where((f) {
          final p = f.parentId;
          return p == null ||
              p == f.id ||
              !fileIds.contains(p) ||
              created.containsKey(p);
        }).toList();
        // Cycle: no folder is ready -> break it by importing the rest flat.
        final batch = ready.isEmpty ? pending : ready;
        for (final f in batch) {
          final parent = f.parentId == null ? null : created[f.parentId];
          final folder = await _repo.createFolder(
            await _repo.uniqueFolderName(f.name, parentId: parent),
            notes: f.notes,
            origin: FolderOrigin.imported,
            importedFrom: importedFrom,
            importedAt: at,
            parentId: parent,
          );
          if (f.id != null) created[f.id!] = folder.id;
          folderIds.add(folder.id);
          final (n, p, ids) = await _writeBlocks(
            folder.id,
            f.blocks,
            0,
            images: selection.images,
          );
          blocks += n;
          placeholders += p;
          if (selection.sessions && f.sessions.isNotEmpty) {
            await _writeSessions(folder.id, f.sessions, ids);
            sessionCount += f.sessions.length;
          }
        }
        pending = pending.where((f) => !batch.contains(f)).toList();
      }
      if (selection.looseBlocks && preview.looseBlocks.isNotEmpty) {
        var start = 0;
        if (looseTargetFolderId != null &&
            await _repo.getFolder(looseTargetFolderId) != null) {
          looseTarget = looseTargetFolderId;
          final existing = await _repo.listBlocks(looseTargetFolderId);
          start = existing.isEmpty
              ? 0
              : existing
                        .map((b) => b.block.position)
                        .reduce((a, b) => a > b ? a : b) +
                    1;
        } else {
          final folder = await _repo.createFolder(
            await _repo.uniqueFolderName(looseFolderBaseName),
            origin: FolderOrigin.imported,
            importedFrom: importedFrom,
            importedAt: at,
          );
          looseTarget = folder.id;
          folderIds.add(folder.id);
        }
        final (n, p, _) = await _writeBlocks(
          looseTarget!,
          preview.looseBlocks,
          start,
          images: selection.images,
        );
        blocks += n;
        placeholders += p;
      }
    });
    return TrainingImportResult(
      folderIds: folderIds,
      blocks: blocks,
      placeholders: placeholders,
      looseTargetFolderId: looseTarget,
      sessions: sessionCount,
    );
  }

  static String looseFolderName(DateTime date, String Function(String) label) =>
      label(DateFormat('dd.MM.yyyy').format(date.toLocal()));
}
