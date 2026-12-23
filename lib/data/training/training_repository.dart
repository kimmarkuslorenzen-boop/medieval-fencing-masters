import 'package:collection/collection.dart';
import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/repositories/content_models.dart'
    show facsimileLicenseLabel;
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/data/repositories/folio_ranges.dart';
import 'package:hema_app/data/training/block_ref.dart';
import 'package:uuid/uuid.dart';

/// Where the technique of a block comes from.
abstract final class TechniqueOrigin {
  static const catalog = 'catalog';
  static const userMaster = 'user_master';
  static const missing = 'missing';
  static const none = 'none';

  /// Block references a catalog passage (page/section of a work).
  static const passage = 'passage';

  /// Passage block imported from a file whose passage is not in the local
  /// catalog: placeholder with the snapshot only.
  static const passageMissing = 'passage_missing';

  static bool isPassage(String origin) =>
      origin == passage || origin == passageMissing;
}

abstract final class FolderOrigin {
  static const own = 'own';
  static const imported = 'imported';
}

/// Name, identification and attribution of a technique, copied onto a block
/// so it stays visible offline, for placeholders and in exports.
class TechniqueSnapshot {
  const TechniqueSnapshot({
    required this.id,
    this.slug,
    this.name,
    this.originalName,
    this.masterName,
    this.chapterTitle,
    this.workTitle,
    this.folio,
    this.sourceName,
    this.sourceUrl,
    this.sourceAuthor,
    this.licenseCode,
    this.licenseUrl,
    this.lang,
    this.isAiGenerated = false,
    this.passageId,
  });

  /// Technique id; empty for passage blocks.
  final String id;
  final String? slug;
  final String? name;
  final String? originalName;
  final String? masterName;
  final String? chapterTitle;
  final String? workTitle;
  final String? folio;
  final String? sourceName;
  final String? sourceUrl;
  final String? sourceAuthor;
  final String? licenseCode;
  final String? licenseUrl;
  final String? lang;
  final bool isAiGenerated;

  /// Catalog passage id for passage blocks (no technique).
  final String? passageId;

  bool get isPassage => passageId != null && passageId!.isNotEmpty;

  factory TechniqueSnapshot.fromBlock(TrainingBlock b) => TechniqueSnapshot(
    id: b.techniqueId ?? '',
    slug: b.techniqueSlug,
    name: b.techniqueName,
    originalName: b.techniqueOriginalName,
    masterName: b.masterName,
    chapterTitle: b.chapterTitle,
    workTitle: b.workTitle,
    folio: b.folio,
    sourceName: b.sourceName,
    sourceUrl: b.sourceUrl,
    sourceAuthor: b.sourceAuthor,
    licenseCode: b.licenseCode,
    licenseUrl: b.licenseUrl,
    lang: b.lang,
    isAiGenerated: b.isAiGenerated,
    passageId: b.passageId,
  );

  /// Required attribution fields for an export (Scope v0.7, F31). Returns
  /// the names of the missing fields; empty when complete.
  List<String> missingAttribution() {
    bool blank(String? v) => v == null || v.trim().isEmpty;
    if (isPassage) {
      // Passage block: work, chapter, folio, source, licence and lang
      // (anonymous works have no master).
      return [
        if (blank(name)) 'name',
        if (blank(workTitle)) 'work',
        if (blank(chapterTitle)) 'chapter',
        // Chapter blocks without folio range in the title have no folio.
        if (blank(folio) &&
            BlockRef.parse(passageId!).kind == BlockRefKind.passage)
          'folio',
        if (blank(sourceName)) 'source',
        if (blank(licenseCode)) 'license',
        if (blank(lang)) 'lang',
      ];
    }
    return [
      if (id.trim().isEmpty) 'id',
      if (blank(slug)) 'stableId',
      if (blank(name)) 'name',
      if (blank(masterName)) 'master',
      if (blank(chapterTitle)) 'chapter',
      if (blank(sourceName)) 'source',
      if (blank(licenseCode)) 'license',
      if (blank(lang)) 'lang',
    ];
  }

  LocalTrainingBlocksCompanion applyTo(LocalTrainingBlocksCompanion c) =>
      c.copyWith(
        techniqueId: Value(id.isEmpty ? null : id),
        techniqueSlug: Value(slug),
        techniqueName: Value(name),
        techniqueOriginalName: Value(originalName),
        masterName: Value(masterName),
        chapterTitle: Value(chapterTitle),
        workTitle: Value(workTitle),
        folio: Value(folio),
        sourceName: Value(sourceName),
        sourceUrl: Value(sourceUrl),
        sourceAuthor: Value(sourceAuthor),
        licenseCode: Value(licenseCode),
        licenseUrl: Value(licenseUrl),
        lang: Value(lang),
        isAiGenerated: Value(isAiGenerated),
        passageId: Value(passageId),
      );
}

class FolderSummary {
  const FolderSummary({
    required this.folder,
    required this.blockCount,
    int? totalBlockCount,
    this.subfolderCount = 0,
    String? pathLabel,
  }) : totalBlockCount = totalBlockCount ?? blockCount,
       pathLabel = pathLabel ?? '';

  final TrainingFolder folder;

  /// Blocks directly in this folder.
  final int blockCount;

  /// Blocks in this folder and all its subfolders.
  final int totalBlockCount;

  /// Direct subfolders.
  final int subfolderCount;

  /// "Prüfung › Langes Schwert" (own name last); empty = [folder] name only.
  final String pathLabel;

  String get path => pathLabel.isEmpty ? folder.name : pathLabel;
  String? get parentId => folder.parentId;

  bool get isImported => folder.origin == FolderOrigin.imported;
}

class BlockWithImages {
  const BlockWithImages({required this.block, required this.images});

  final TrainingBlock block;
  final List<TrainingBlockImage> images;

  bool get isFree => block.techniqueOrigin == TechniqueOrigin.none;
  bool get isPlaceholder =>
      block.techniqueOrigin == TechniqueOrigin.missing ||
      block.techniqueOrigin == TechniqueOrigin.passageMissing;
  bool get isPassage => TechniqueOrigin.isPassage(block.techniqueOrigin);
}

/// The blocks of one descendant folder, shown at a parent level.
class NestedFolderBlocks {
  const NestedFolderBlocks({
    required this.folder,
    required this.path,
    required this.blocks,
    this.depth = 0,
  });

  final TrainingFolder folder;

  /// Path relative to the shown parent ("Langes Schwert › Zornhau"), or
  /// the full path in the overview.
  final String path;
  final List<BlockWithImages> blocks;
  final int depth;
}

class FolderDetail {
  const FolderDetail({
    required this.folder,
    required this.blocks,
    this.subfolders = const [],
    this.nested = const [],
    this.pathLabel = '',
  });

  final TrainingFolder folder;
  final List<BlockWithImages> blocks;

  /// Direct subfolders, in list order.
  final List<FolderSummary> subfolders;

  /// Blocks of all descendants that have any, grouped by subfolder.
  final List<NestedFolderBlocks> nested;

  /// Full path of this folder ("Eltern › Ordner"); empty = top level.
  final String pathLabel;

  bool get isImported => folder.origin == FolderOrigin.imported;
}

/// A passage (page/section) of a chapter, offered in the "Plus am Kapitel"
/// checklist when the chapter has no techniques.
class ChapterPassage {
  const ChapterPassage({required this.id, required this.label, this.folio});

  final String id;

  /// Folio (or chapter title) shown in the checklist.
  final String label;
  final String? folio;
}

/// A technique of a chapter, offered in the "Plus am Kapitel" checklist.
class ChapterTechnique {
  const ChapterTechnique({required this.id, required this.name, this.folio});

  final String id;
  final String name;
  final String? folio;
}

/// Local CRUD for training folders, blocks, block photos, progress and
/// folder-based sessions. Every write marks the row for the user sync.
class TrainingRepository {
  TrainingRepository(this._db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final HemaDatabase _db;
  final Uuid _uuid;

  DateTime _now() => DateTime.now().toUtc();

  // ---------------------------------------------------------------- folders

  Stream<List<FolderSummary>> watchFolders() {
    // Block changes alter the counts, folder changes the tree.
    return _db
        .customSelect(
          'SELECT 1',
          readsFrom: {_db.localTrainingFolders, _db.localTrainingBlocks},
        )
        .watch()
        .asyncMap((_) => listFolders());
  }

  Future<List<FolderSummary>> listFolders() async {
    final rows = await (_db.select(
      _db.localTrainingFolders,
    )..where((t) => t.pendingRemoteDelete.equals(false))).get();
    final counts = await _blockCounts();
    return summarize(rows, counts);
  }

  /// Builds summaries (own/total counts, subfolder count, path label) from
  /// the flat folder rows. Cycles (broken sync data) are cut, orphans
  /// (parent unknown) count as top level.
  static List<FolderSummary> summarize(
    List<TrainingFolder> rows,
    Map<String, int> counts,
  ) {
    final byId = {for (final f in rows) f.id: f};
    String? parentOf(TrainingFolder f) =>
        f.parentId != null && byId.containsKey(f.parentId) ? f.parentId : null;
    final children = <String, List<TrainingFolder>>{};
    for (final f in rows) {
      final p = parentOf(f);
      if (p != null) (children[p] ??= []).add(f);
    }
    int total(String id, Set<String> seen) {
      if (!seen.add(id)) return 0;
      var n = counts[id] ?? 0;
      for (final c in children[id] ?? const <TrainingFolder>[]) {
        n += total(c.id, seen);
      }
      return n;
    }

    String pathOf(TrainingFolder f) {
      final names = <String>[f.name];
      final seen = {f.id};
      var p = parentOf(f);
      while (p != null && seen.add(p)) {
        names.insert(0, byId[p]!.name);
        p = parentOf(byId[p]!);
      }
      return names.join(' › ');
    }

    final list = [
      for (final f in rows)
        FolderSummary(
          folder: f,
          blockCount: counts[f.id] ?? 0,
          totalBlockCount: total(f.id, {}),
          subfolderCount: children[f.id]?.length ?? 0,
          pathLabel: pathOf(f),
        ),
    ];
    list.sort(compareFoldersManual);
    return list;
  }

  /// Ids of all folders below [id] (not [id] itself), cycle-safe.
  Future<Set<String>> descendantFolderIds(String id) async {
    final rows = await (_db.select(
      _db.localTrainingFolders,
    )..where((t) => t.pendingRemoteDelete.equals(false))).get();
    final children = <String, List<String>>{};
    for (final f in rows) {
      final p = f.parentId;
      if (p != null) (children[p] ??= []).add(f.id);
    }
    final out = <String>{};
    final queue = [id];
    while (queue.isNotEmpty) {
      for (final c in children[queue.removeLast()] ?? const <String>[]) {
        if (c != id && out.add(c)) queue.add(c);
      }
    }
    return out;
  }

  /// Last used first, then newest, then name. Used by the list and picker.
  static int compareFoldersForList(FolderSummary a, FolderSummary b) {
    final ua = a.folder.lastUsedAt ?? a.folder.createdAt;
    final ub = b.folder.lastUsedAt ?? b.folder.createdAt;
    final c = ub.compareTo(ua);
    if (c != 0) return c;
    return a.folder.name.toLowerCase().compareTo(b.folder.name.toLowerCase());
  }

  /// List order: folders ordered by hand (⋮ → Nach oben/unten) by their
  /// position; folders never ordered (new ones) come first by recency.
  static int compareFoldersManual(FolderSummary a, FolderSummary b) {
    final pa = a.folder.position;
    final pb = b.folder.position;
    if (pa == null && pb == null) return compareFoldersForList(a, b);
    if (pa == null) return -1;
    if (pb == null) return 1;
    final c = pa.compareTo(pb);
    return c != 0 ? c : compareFoldersForList(a, b);
  }

  /// The visible siblings of [id] (same parent; orphans count as top level)
  /// in list order, [id] included.
  Future<List<FolderSummary>> folderSiblings(String id) async {
    final all = await listFolders();
    final ids = {for (final f in all) f.folder.id};
    String? parentKey(FolderSummary f) =>
        f.parentId != null && ids.contains(f.parentId) ? f.parentId : null;
    final self = all.firstWhereOrNull((f) => f.folder.id == id);
    if (self == null) return const [];
    final key = parentKey(self);
    return [
      for (final f in all)
        if (parentKey(f) == key) f,
    ];
  }

  /// ⋮ → Nach oben (-1) / Nach unten (+1) among the siblings. The order is
  /// stored on this device only.
  Future<void> moveFolderBy(String id, int delta) async {
    final sibs = await folderSiblings(id);
    final ids = [for (final f in sibs) f.folder.id];
    final i = ids.indexOf(id);
    final j = i + delta;
    if (i < 0 || j < 0 || j >= ids.length) return;
    ids.insert(j, ids.removeAt(i));
    await _db.transaction(() async {
      for (var k = 0; k < ids.length; k++) {
        await (_db.update(_db.localTrainingFolders)
              ..where((t) => t.id.equals(ids[k])))
            .write(LocalTrainingFoldersCompanion(position: Value(k)));
      }
    });
  }

  Future<Map<String, int>> _blockCounts() async {
    final rows = await _db
        .customSelect(
          'SELECT folder_id, COUNT(*) AS n FROM local_training_blocks '
          'WHERE pending_remote_delete = 0 GROUP BY folder_id',
          readsFrom: {_db.localTrainingBlocks},
        )
        .get();
    return {
      for (final r in rows) r.read<String>('folder_id'): r.read<int>('n'),
    };
  }

  Future<TrainingFolder?> getFolder(String id) => (_db.select(
    _db.localTrainingFolders,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Stream<FolderDetail?> watchFolder(String id) {
    final q = _db.select(_db.localTrainingFolders)
      ..where((t) => t.id.equals(id) & t.pendingRemoteDelete.equals(false));
    // Re-emit on folder, block or image changes.
    return _db
        .customSelect(
          'SELECT 1',
          readsFrom: {
            _db.localTrainingFolders,
            _db.localTrainingBlocks,
            _db.localTrainingBlockImages,
          },
        )
        .watch()
        .asyncMap((_) async {
          final folder = await q.getSingleOrNull();
          if (folder == null) return null;
          return _detail(folder);
        });
  }

  Future<FolderDetail?> getFolderDetail(String id) async {
    final folder = await getFolder(id);
    if (folder == null || folder.pendingRemoteDelete) return null;
    return _detail(folder);
  }

  Future<FolderDetail> _detail(TrainingFolder folder) async {
    final all = await listFolders();
    final self = all.firstWhereOrNull((f) => f.folder.id == folder.id);
    final subs = all.where((f) => f.parentId == folder.id).toList();
    final descendants = await descendantFolderIds(folder.id);
    final nested = <NestedFolderBlocks>[];
    // Depth-first in list order, so the groups follow the folder tree.
    Future<void> walk(String parent, String prefix, int depth) async {
      for (final c in all.where((f) => f.parentId == parent)) {
        if (!descendants.contains(c.folder.id)) continue;
        final path = prefix.isEmpty
            ? c.folder.name
            : '$prefix › ${c.folder.name}';
        final blocks = await listBlocks(c.folder.id);
        if (blocks.isNotEmpty) {
          nested.add(
            NestedFolderBlocks(
              folder: c.folder,
              path: path,
              blocks: blocks,
              depth: depth,
            ),
          );
        }
        await walk(c.folder.id, path, depth + 1);
      }
    }

    await walk(folder.id, '', 0);
    return FolderDetail(
      folder: folder,
      blocks: await listBlocks(folder.id),
      subfolders: subs,
      nested: nested,
      pathLabel: self?.pathLabel == folder.name ? '' : (self?.pathLabel ?? ''),
    );
  }

  /// Every folder with blocks (tree order) and its blocks, for the
  /// "Alle Blöcke" overview. Paths are full paths.
  Future<List<NestedFolderBlocks>> listAllBlocksGrouped() async {
    final all = await listFolders();
    final out = <NestedFolderBlocks>[];
    final seen = <String>{};
    Future<void> walk(String? parent, int depth) async {
      final ids = all.map((f) => f.folder.id).toSet();
      for (final f in all.where(
        (f) =>
            f.parentId == parent ||
            (parent == null && f.parentId != null && !ids.contains(f.parentId)),
      )) {
        if (!seen.add(f.folder.id)) continue;
        final blocks = await listBlocks(f.folder.id);
        if (blocks.isNotEmpty) {
          out.add(
            NestedFolderBlocks(
              folder: f.folder,
              path: f.path,
              blocks: blocks,
              depth: depth,
            ),
          );
        }
        await walk(f.folder.id, depth + 1);
      }
    }

    await walk(null, 0);
    return out;
  }

  Stream<List<NestedFolderBlocks>> watchAllBlocksGrouped() => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          _db.localTrainingFolders,
          _db.localTrainingBlocks,
          _db.localTrainingBlockImages,
        },
      )
      .watch()
      .asyncMap((_) => listAllBlocksGrouped());

  Future<List<BlockWithImages>> listBlocks(String folderId) async {
    final blocks =
        await (_db.select(_db.localTrainingBlocks)
              ..where(
                (t) =>
                    t.folderId.equals(folderId) &
                    t.pendingRemoteDelete.equals(false),
              )
              ..orderBy([
                (t) => OrderingTerm.asc(t.position),
                (t) => OrderingTerm.asc(t.createdAt),
              ]))
            .get();
    if (blocks.isEmpty) return const [];
    final images =
        await (_db.select(_db.localTrainingBlockImages)
              ..where(
                (t) =>
                    t.blockId.isIn(blocks.map((b) => b.id)) &
                    t.pendingRemoteDelete.equals(false),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    final byBlock = groupBy(images, (TrainingBlockImage i) => i.blockId);
    return [
      for (final b in blocks)
        BlockWithImages(block: b, images: byBlock[b.id] ?? const []),
    ];
  }

  Future<BlockWithImages?> getBlock(String id) async {
    final b = await (_db.select(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (b == null || b.pendingRemoteDelete) return null;
    final images =
        await (_db.select(_db.localTrainingBlockImages)
              ..where(
                (t) =>
                    t.blockId.equals(id) & t.pendingRemoteDelete.equals(false),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    return BlockWithImages(block: b, images: images);
  }

  /// Names already used by visible sibling folders (same [parentId];
  /// case-insensitive).
  Future<Set<String>> _folderNames(String? parentId, {String? exceptId}) async {
    final rows = await (_db.select(
      _db.localTrainingFolders,
    )..where((t) => t.pendingRemoteDelete.equals(false))).get();
    return {
      for (final r in rows)
        if (r.parentId == parentId && r.id != exceptId)
          r.name.trim().toLowerCase(),
    };
  }

  /// [base] if free among the siblings, otherwise "[base] (2)", "[base] (3)"
  /// ... so a name collision is visible and never merges silently.
  Future<String> uniqueFolderName(
    String base, {
    String? parentId,
    String? exceptId,
  }) async {
    final names = await _folderNames(parentId, exceptId: exceptId);
    final trimmed = base.trim();
    if (!names.contains(trimmed.toLowerCase())) return trimmed;
    // "Montag (2)" taken again -> "Montag (3)", not "Montag (2) (2)".
    final m = RegExp(r'^(.*\S) \((\d{1,3})\)$').firstMatch(trimmed);
    final stem = m == null ? trimmed : m.group(1)!;
    final start = m == null ? 2 : int.parse(m.group(2)!) + 1;
    for (var i = start; ; i++) {
      final candidate = '$stem ($i)';
      if (!names.contains(candidate.toLowerCase())) return candidate;
    }
  }

  Future<TrainingFolder> createFolder(
    String name, {
    String? notes,
    String origin = FolderOrigin.own,
    String? importedFrom,
    DateTime? importedAt,
    String? id,
    String? parentId,
  }) async {
    final now = _now();
    final folderId = id ?? _uuid.v4();
    await _db
        .into(_db.localTrainingFolders)
        .insert(
          LocalTrainingFoldersCompanion.insert(
            id: folderId,
            parentId: Value(parentId),
            name: name.trim(),
            notes: Value(notes),
            origin: Value(origin),
            importedFrom: Value(importedFrom),
            importedAt: Value(importedAt?.toUtc()),
            lastUsedAt: Value(now),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return (await getFolder(folderId))!;
  }

  Future<void> renameFolder(String id, String name) async {
    await _touchFolder(id, name: name.trim());
  }

  Future<void> _touchFolder(
    String id, {
    String? name,
    bool used = false,
  }) async {
    final now = _now();
    await (_db.update(
      _db.localTrainingFolders,
    )..where((t) => t.id.equals(id))).write(
      LocalTrainingFoldersCompanion(
        name: name == null ? const Value.absent() : Value(name),
        lastUsedAt: used ? Value(now) : const Value.absent(),
        updatedAt: Value(now),
        pendingRemoteSync: const Value(true),
      ),
    );
  }

  /// What a delete would remove, for the confirmation dialog.
  Future<FolderDeleteInfo> deleteInfo(String id) async {
    final all = await listFolders();
    final self = all.firstWhereOrNull((f) => f.folder.id == id);
    return FolderDeleteInfo(
      blocks: self?.blockCount ?? 0,
      subfolders: (await descendantFolderIds(id)).length,
      totalBlocks: self?.totalBlockCount ?? 0,
      parentId: self?.parentId,
    );
  }

  /// Deletes the folder, its blocks and all subfolders with their blocks.
  /// Catalog, favourites and technique progress stay. Synced folders become
  /// a tombstone until the next sync (the remote cascade removes blocks and
  /// photo rows).
  Future<void> deleteFolder(String id) async {
    final folder = await getFolder(id);
    if (folder == null) return;
    final below = (await descendantFolderIds(id)).toList();
    await _db.transaction(() async {
      for (final d in below) {
        await _deleteSingleFolder(d);
      }
      await _deleteSingleFolder(id);
    });
  }

  /// Deletes only the folder: its blocks go to [targetFolderId] (default:
  /// the parent) and its subfolders move to the parent (top level if none).
  /// Throws a [StateError] when blocks would have no target.
  Future<void> deleteFolderKeepContents(
    String id, {
    String? targetFolderId,
  }) async {
    final folder = await getFolder(id);
    if (folder == null) return;
    final target = targetFolderId ?? folder.parentId;
    final blocks = await listBlocks(id);
    if (blocks.isNotEmpty) {
      if (target == null) throw StateError('target folder required');
      if (target == id || (await descendantFolderIds(id)).contains(target)) {
        throw StateError('target inside the deleted folder');
      }
      final t = await getFolder(target);
      if (t == null || t.pendingRemoteDelete) {
        throw StateError('target folder not found');
      }
    }
    await _db.transaction(() async {
      final now = _now();
      if (blocks.isNotEmpty) {
        var pos = await _nextPosition(target!);
        for (final b in blocks) {
          await (_db.update(
            _db.localTrainingBlocks,
          )..where((t) => t.id.equals(b.block.id))).write(
            LocalTrainingBlocksCompanion(
              folderId: Value(target),
              position: Value(pos++),
              updatedAt: Value(now),
              pendingRemoteSync: const Value(true),
            ),
          );
        }
        await _touchFolder(target, used: true);
      }
      final kids = await (_db.select(
        _db.localTrainingFolders,
      )..where((t) => t.parentId.equals(id))).get();
      for (final k in kids) {
        final name = await uniqueFolderName(
          k.name,
          parentId: folder.parentId,
          exceptId: k.id,
        );
        await (_db.update(
          _db.localTrainingFolders,
        )..where((t) => t.id.equals(k.id))).write(
          LocalTrainingFoldersCompanion(
            parentId: Value(folder.parentId),
            name: Value(name),
            updatedAt: Value(now),
            pendingRemoteSync: const Value(true),
          ),
        );
      }
      await _deleteSingleFolder(id);
    });
  }

  Future<void> _deleteSingleFolder(String id) async {
    final folder = await getFolder(id);
    if (folder == null) return;
    final blocks = await (_db.select(
      _db.localTrainingBlocks,
    )..where((t) => t.folderId.equals(id))).get();
    final blockIds = blocks.map((b) => b.id).toList();
    if (blockIds.isNotEmpty) {
      await (_db.delete(
        _db.localTrainingBlockImages,
      )..where((t) => t.blockId.isIn(blockIds))).go();
    }
    await (_db.delete(
      _db.localTrainingBlocks,
    )..where((t) => t.folderId.equals(id))).go();
    if (folder.remoteId == null) {
      await (_db.delete(
        _db.localTrainingFolders,
      )..where((t) => t.id.equals(id))).go();
    } else {
      await (_db.update(
        _db.localTrainingFolders,
      )..where((t) => t.id.equals(id))).write(
        LocalTrainingFoldersCompanion(
          pendingRemoteDelete: const Value(true),
          pendingRemoteSync: const Value(false),
          updatedAt: Value(_now()),
        ),
      );
    }
  }

  /// Moves a folder (with everything below it) under [newParentId]
  /// (null = top level). Cycles and imported targets are rejected.
  Future<void> moveFolder(String id, String? newParentId) async {
    final folder = await getFolder(id);
    if (folder == null || folder.parentId == newParentId) return;
    if (newParentId != null) {
      if (newParentId == id ||
          (await descendantFolderIds(id)).contains(newParentId)) {
        throw StateError('cannot move a folder into itself');
      }
      final t = await getFolder(newParentId);
      if (t == null || t.pendingRemoteDelete) {
        throw StateError('target folder not found');
      }
      if (t.origin == FolderOrigin.imported) {
        throw StateError('target is read-only');
      }
    }
    final name = await uniqueFolderName(
      folder.name,
      parentId: newParentId,
      exceptId: id,
    );
    await (_db.update(
      _db.localTrainingFolders,
    )..where((t) => t.id.equals(id))).write(
      LocalTrainingFoldersCompanion(
        parentId: Value(newParentId),
        position: const Value(null),
        name: Value(name),
        updatedAt: Value(_now()),
        pendingRemoteSync: const Value(true),
      ),
    );
  }

  // ----------------------------------------------------------------- blocks

  Future<int> _nextPosition(String folderId) async {
    final row = await _db
        .customSelect(
          'SELECT COALESCE(MAX(position), -1) AS p FROM local_training_blocks '
          'WHERE folder_id = ? AND pending_remote_delete = 0',
          variables: [Variable.withString(folderId)],
        )
        .getSingle();
    return row.read<int>('p') + 1;
  }

  /// Appends one block per snapshot (Plus on a technique: one snapshot;
  /// Plus on a chapter: the checked techniques, in order).
  Future<List<String>> addTechniqueBlocks(
    String folderId,
    List<TechniqueSnapshot> techniques, {
    String origin = TechniqueOrigin.catalog,
  }) async {
    final ids = <String>[];
    await _db.transaction(() async {
      var pos = await _nextPosition(folderId);
      final now = _now();
      for (final t in techniques) {
        final id = _uuid.v4();
        await _db
            .into(_db.localTrainingBlocks)
            .insert(
              t.applyTo(
                LocalTrainingBlocksCompanion.insert(
                  id: id,
                  folderId: folderId,
                  position: Value(pos++),
                  techniqueOrigin: Value(origin),
                  createdAt: now,
                  updatedAt: now,
                ),
              ),
            );
        ids.add(id);
      }
      await _touchFolder(folderId, used: true);
    });
    return ids;
  }

  /// A block without technique: note and optional own photo only.
  Future<String> addFreeBlock(String folderId, {String? note}) async {
    final id = _uuid.v4();
    final now = _now();
    await _db.transaction(() async {
      await _db
          .into(_db.localTrainingBlocks)
          .insert(
            LocalTrainingBlocksCompanion.insert(
              id: id,
              folderId: folderId,
              position: Value(await _nextPosition(folderId)),
              techniqueOrigin: const Value(TechniqueOrigin.none),
              note: Value(note),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await _touchFolder(folderId, used: true);
    });
    return id;
  }

  Future<void> updateBlockNote(String blockId, String? note) async {
    final trimmed = note?.trim();
    await (_db.update(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(blockId))).write(
      LocalTrainingBlocksCompanion(
        note: Value(trimmed == null || trimmed.isEmpty ? null : trimmed),
        updatedAt: Value(_now()),
        pendingRemoteSync: const Value(true),
      ),
    );
  }

  /// Deletes exactly this block instance (other blocks with the same
  /// technique, the catalog and the star stay).
  Future<void> deleteBlock(String blockId) async {
    final b = await (_db.select(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(blockId))).getSingleOrNull();
    if (b == null) return;
    await _db.transaction(() async {
      final images = await (_db.select(
        _db.localTrainingBlockImages,
      )..where((t) => t.blockId.equals(blockId))).get();
      for (final img in images) {
        await _deleteImageRow(img);
      }
      if (b.remoteId == null) {
        await (_db.delete(
          _db.localTrainingBlocks,
        )..where((t) => t.id.equals(blockId))).go();
      } else {
        await (_db.update(
          _db.localTrainingBlocks,
        )..where((t) => t.id.equals(blockId))).write(
          LocalTrainingBlocksCompanion(
            pendingRemoteDelete: const Value(true),
            pendingRemoteSync: const Value(false),
            updatedAt: Value(_now()),
          ),
        );
      }
    });
  }

  /// ⋮ → Umbenennen: the displayed block name. Source and licence of the
  /// block are unchanged.
  Future<void> renameBlock(String blockId, String name) async {
    final n = name.trim();
    if (n.isEmpty) return;
    await (_db.update(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(blockId))).write(
      LocalTrainingBlocksCompanion(
        techniqueName: Value(n),
        updatedAt: Value(_now()),
        pendingRemoteSync: const Value(true),
      ),
    );
  }

  /// Saves a manual order. [orderedIds] is the full visible order.
  Future<void> reorderBlocks(String folderId, List<String> orderedIds) async {
    final now = _now();
    await _db.transaction(() async {
      final current = {
        for (final b in await listBlocks(folderId)) b.block.id: b.block,
      };
      for (var i = 0; i < orderedIds.length; i++) {
        final b = current[orderedIds[i]];
        if (b == null || b.position == i) continue;
        await (_db.update(
          _db.localTrainingBlocks,
        )..where((t) => t.id.equals(b.id))).write(
          LocalTrainingBlocksCompanion(
            position: Value(i),
            updatedAt: Value(now),
            pendingRemoteSync: const Value(true),
          ),
        );
      }
      await _touchFolder(folderId);
    });
  }

  /// Moves one block one step up (-1) or down (+1) within its folder.
  Future<void> moveBlockBy(String blockId, int delta) async {
    final b = await (_db.select(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(blockId))).getSingleOrNull();
    if (b == null) return;
    final ids = [for (final x in await listBlocks(b.folderId)) x.block.id];
    final i = ids.indexOf(blockId);
    final j = i + delta;
    if (i < 0 || j < 0 || j >= ids.length) return;
    ids.removeAt(i);
    ids.insert(j, blockId);
    await reorderBlocks(b.folderId, ids);
  }

  /// Moves a block (with its photos) to the end of another own folder.
  Future<void> moveBlock(String blockId, String targetFolderId) async {
    final b = await (_db.select(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(blockId))).getSingleOrNull();
    if (b == null || b.folderId == targetFolderId) return;
    final t = await getFolder(targetFolderId);
    if (t == null || t.pendingRemoteDelete) {
      throw StateError('target folder not found');
    }
    if (t.origin == FolderOrigin.imported) {
      throw StateError('target is read-only');
    }
    await _db.transaction(() async {
      final pos = await _nextPosition(targetFolderId);
      await (_db.update(
        _db.localTrainingBlocks,
      )..where((t) => t.id.equals(blockId))).write(
        LocalTrainingBlocksCompanion(
          folderId: Value(targetFolderId),
          position: Value(pos),
          updatedAt: Value(_now()),
          pendingRemoteSync: const Value(true),
        ),
      );
      await _touchFolder(b.folderId);
      await _touchFolder(targetFolderId, used: true);
    });
  }

  /// One-time sort (after the user confirmed). Free blocks keep their
  /// relative order at the end. Stable for equal keys.
  Future<void> sortBlocksOnce(String folderId, BlockSort sort) async {
    final blocks = await listBlocks(folderId);
    final sorted = sortBlocks(blocks.map((b) => b.block).toList(), sort);
    await reorderBlocks(folderId, sorted.map((b) => b.id).toList());
  }

  static List<TrainingBlock> sortBlocks(
    List<TrainingBlock> blocks,
    BlockSort sort,
  ) {
    String key(TrainingBlock b) => switch (sort) {
      BlockSort.name => (b.techniqueName ?? '').toLowerCase(),
      BlockSort.master =>
        '${(b.masterName ?? '').toLowerCase()}\u0000'
            '${(b.techniqueName ?? '').toLowerCase()}',
    };
    final withTech = blocks
        .where((b) => b.techniqueOrigin != TechniqueOrigin.none)
        .toList();
    final free = blocks
        .where((b) => b.techniqueOrigin == TechniqueOrigin.none)
        .toList();
    final indexed = withTech.indexed.toList()
      ..sort((a, b) {
        final c = key(a.$2).compareTo(key(b.$2));
        return c != 0 ? c : a.$1.compareTo(b.$1);
      });
    return [for (final e in indexed) e.$2, ...free];
  }

  // ----------------------------------------------------------- block photos

  /// Adds a NEW private picture to the block and returns its id. Never
  /// touches existing pictures.
  Future<String> addBlockImage(
    String blockId,
    Uint8List bytes, {
    String mimeType = 'image/jpeg',
  }) async {
    final now = _now();
    final newId = _uuid.v4();
    final row = await _db
        .customSelect(
          'SELECT COALESCE(MAX(sort_order), -1) AS p '
          'FROM local_training_block_images WHERE block_id = ?',
          variables: [Variable.withString(blockId)],
        )
        .getSingle();
    await _db
        .into(_db.localTrainingBlockImages)
        .insert(
          LocalTrainingBlockImagesCompanion.insert(
            id: newId,
            blockId: blockId,
            bytes: bytes,
            mimeType: Value(mimeType),
            sortOrder: Value(row.read<int>('p') + 1),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await (_db.update(_db.localTrainingBlocks)
          ..where((t) => t.id.equals(blockId)))
        .write(LocalTrainingBlocksCompanion(updatedAt: Value(now)));
    return newId;
  }

  /// Replaces the bytes of exactly this picture (editing an existing pose).
  /// Other pictures of the block are untouched.
  Future<bool> replaceBlockImage(
    String imageId,
    Uint8List bytes, {
    String mimeType = 'image/png',
  }) async {
    final n =
        await (_db.update(_db.localTrainingBlockImages)..where(
              (t) => t.id.equals(imageId) & t.pendingRemoteDelete.equals(false),
            ))
            .write(
              LocalTrainingBlockImagesCompanion(
                bytes: Value(bytes),
                mimeType: Value(mimeType),
                pendingRemoteSync: const Value(true),
                updatedAt: Value(_now()),
              ),
            );
    return n > 0;
  }

  Future<void> deleteBlockImage(String imageId) async {
    final img = await (_db.select(
      _db.localTrainingBlockImages,
    )..where((t) => t.id.equals(imageId))).getSingleOrNull();
    if (img != null) await _deleteImageRow(img);
  }

  Future<void> _deleteImageRow(TrainingBlockImage img) async {
    if (img.remoteId == null) {
      await (_db.delete(
        _db.localTrainingBlockImages,
      )..where((t) => t.id.equals(img.id))).go();
    } else {
      await (_db.update(
        _db.localTrainingBlockImages,
      )..where((t) => t.id.equals(img.id))).write(
        LocalTrainingBlockImagesCompanion(
          pendingRemoteDelete: const Value(true),
          pendingRemoteSync: const Value(false),
          updatedAt: Value(_now()),
        ),
      );
    }
  }

  // --------------------------------------------------- catalog -> snapshot

  T? _pick<T>(List<T> rows, String Function(T) langOf, String lang) =>
      rows.firstWhereOrNull((r) => langOf(r) == lang) ??
      rows.firstWhereOrNull((r) => langOf(r) == 'de') ??
      rows.firstWhereOrNull((r) => langOf(r) == 'en') ??
      rows.firstOrNull;

  /// Builds the block snapshot for a catalog technique from the local DB.
  Future<TechniqueSnapshot?> snapshotForTechnique(
    String techniqueId, {
    String lang = 'de',
  }) async {
    final t = await (_db.select(
      _db.techniques,
    )..where((x) => x.id.equals(techniqueId))).getSingleOrNull();
    if (t == null) return null;
    final trans = await (_db.select(
      _db.techniqueTranslations,
    )..where((x) => x.techniqueId.equals(t.id))).get();
    final tr = _pick(trans, (r) => r.lang, lang);
    final sources = await (_db.select(
      _db.techniqueSources,
    )..where((s) => s.techniqueId.equals(t.id))).get();
    const roleOrder = {'definition': 0, 'application': 1, 'mention': 2};
    sources.sort(
      (a, b) => (roleOrder[a.role] ?? 9).compareTo(roleOrder[b.role] ?? 9),
    );
    String? master;
    String? chapter;
    String? work;
    String? folio;
    for (final s in sources) {
      if (s.passageId == null) continue;
      final p = await (_db.select(
        _db.textPassages,
      )..where((x) => x.id.equals(s.passageId!))).getSingleOrNull();
      if (p == null) continue;
      folio = p.folioStart == null
          ? null
          : (p.folioEnd != null && p.folioEnd != p.folioStart
                ? '${p.folioStart}–${p.folioEnd}'
                : p.folioStart);
      final m = await (_db.select(
        _db.manuscripts,
      )..where((x) => x.id.equals(p.manuscriptId))).getSingleOrNull();
      if (m != null) {
        final mtr = await (_db.select(
          _db.manuscriptTranslations,
        )..where((x) => x.manuscriptId.equals(m.id))).get();
        work = _pick(mtr, (r) => r.lang, lang)?.title ?? m.title;
        if (m.masterId != null) {
          master = (await (_db.select(
            _db.masters,
          )..where((x) => x.id.equals(m.masterId!))).getSingleOrNull())?.name;
        }
      }
      if (p.chapterId != null) {
        final ch = await (_db.select(
          _db.chapters,
        )..where((x) => x.id.equals(p.chapterId!))).getSingleOrNull();
        if (ch != null) {
          final ctr = await (_db.select(
            _db.chapterTranslations,
          )..where((x) => x.chapterId.equals(ch.id))).get();
          chapter =
              _pick(ctr, (r) => r.lang, lang)?.title ??
              ch.titleSource ??
              ch.slug;
        }
      }
      break;
    }
    final attributionId = t.attributionId ?? tr?.attributionId;
    final attr = attributionId == null
        ? null
        : await (_db.select(
            _db.attributions,
          )..where((x) => x.id.equals(attributionId))).getSingleOrNull();
    return TechniqueSnapshot(
      id: t.id,
      slug: t.slug,
      name: tr?.name ?? t.originalName ?? t.slug,
      originalName: t.originalName,
      masterName: master,
      chapterTitle: chapter,
      workTitle: work,
      folio: folio,
      sourceName: attr?.sourceName,
      sourceUrl: attr?.sourceUrl,
      sourceAuthor: attr?.author,
      licenseCode: attr?.licenseCode,
      licenseUrl: attr?.licenseUrl,
      lang: tr?.lang ?? lang,
      isAiGenerated: tr?.isAiGenerated ?? false,
    );
  }

  static final _splitChild = RegExp(r'--p\d{3}$');

  String _folioLabel(String? start, String? end) {
    if (start == null) return '';
    return end != null && end != start ? '$start–$end' : start;
  }

  /// Builds the block snapshot for a catalog passage: work, master,
  /// chapter (group title for page children), folio, source, licence,
  /// lang, AI flag. Never the passage text.
  Future<TechniqueSnapshot?> snapshotForPassage(
    String passageId, {
    String lang = 'de',
  }) async {
    final p = await (_db.select(
      _db.textPassages,
    )..where((x) => x.id.equals(passageId))).getSingleOrNull();
    if (p == null) return null;
    final folio = _folioLabel(p.folioStart, p.folioEnd);
    String? work;
    String? master;
    final m = await (_db.select(
      _db.manuscripts,
    )..where((x) => x.id.equals(p.manuscriptId))).getSingleOrNull();
    if (m != null) {
      final mtr = await (_db.select(
        _db.manuscriptTranslations,
      )..where((x) => x.manuscriptId.equals(m.id))).get();
      work = _pick(mtr, (r) => r.lang, lang)?.title ?? m.title;
      if (m.masterId != null) {
        master = (await (_db.select(
          _db.masters,
        )..where((x) => x.id.equals(m.masterId!))).getSingleOrNull())?.name;
      }
    }
    Future<String?> chapterTitle(String id) async {
      final ch = await (_db.select(
        _db.chapters,
      )..where((x) => x.id.equals(id))).getSingleOrNull();
      if (ch == null) return null;
      final ctr = await (_db.select(
        _db.chapterTranslations,
      )..where((x) => x.chapterId.equals(ch.id))).get();
      return _pick(ctr, (r) => r.lang, lang)?.title ??
          ch.titleSource ??
          ch.slug;
    }

    String? chapter;
    String? pageTitle;
    if (p.chapterId != null) {
      final ch = await (_db.select(
        _db.chapters,
      )..where((x) => x.id.equals(p.chapterId!))).getSingleOrNull();
      if (ch != null) {
        final own = await chapterTitle(ch.id);
        final isPage =
            ch.parentId != null &&
            (_splitChild.hasMatch(ch.slug) ||
                (folio.isNotEmpty && (own ?? '').contains(folio)));
        if (isPage) {
          // Page entry of a group ("97r", "fol. 2r / Tafel 1"): the
          // chapter is the group; a descriptive page title is kept.
          chapter = await chapterTitle(ch.parentId!);
          if (!_splitChild.hasMatch(ch.slug)) pageTitle = own;
        } else {
          chapter = own;
        }
      }
    }
    final ptr = await (_db.select(
      _db.passageTranslations,
    )..where((x) => x.passageId.equals(p.id))).get();
    final tr = _pick(ptr, (r) => r.lang, lang);
    final hasOriginal = (p.transcription ?? p.originalText ?? '')
        .trim()
        .isNotEmpty;
    final attributionId = p.attributionId ?? tr?.attributionId;
    final attr = attributionId == null
        ? null
        : await (_db.select(
            _db.attributions,
          )..where((x) => x.id.equals(attributionId))).getSingleOrNull();
    final name =
        pageTitle ??
        [
          if (folio.isNotEmpty) folio,
          if (chapter != null && chapter != folio) chapter,
        ].join(' · ');
    return TechniqueSnapshot(
      id: '',
      passageId: p.id,
      name: name.isEmpty ? (work ?? p.id) : name,
      masterName: master,
      chapterTitle: chapter,
      workTitle: work,
      folio: folio.isEmpty ? null : folio,
      sourceName: attr?.sourceName,
      sourceUrl: attr?.sourceUrl,
      sourceAuthor: attr?.author,
      licenseCode: attr?.licenseCode,
      licenseUrl: attr?.licenseUrl,
      // Language of the titles/translation the block was made from.
      lang: tr?.lang ?? lang,
      isAiGenerated: !hasOriginal && (tr?.isAiGenerated ?? false),
    );
  }

  String? _title(List<ChapterTranslation> tr, Chapter ch, String lang) =>
      _pick(tr, (r) => r.lang, lang)?.title ?? ch.titleSource ?? ch.slug;

  /// "9r – 18v, 38r – 38v" from a title like "Dolch (9r – 18v, 38r – 38v)".
  static String? folioRangeText(String? title) {
    final m = RegExp(r'\(([^()]*)\)\s*$').firstMatch((title ?? '').trim());
    final t = m?.group(1)?.trim();
    return t == null || t.isEmpty || parseFolioRanges(title).isEmpty ? null : t;
  }

  Future<(String? work, String? master)> _workAndMaster(
    String manuscriptId,
    String lang,
  ) async {
    final m = await (_db.select(
      _db.manuscripts,
    )..where((x) => x.id.equals(manuscriptId))).getSingleOrNull();
    if (m == null) return (null, null);
    final mtr = await (_db.select(
      _db.manuscriptTranslations,
    )..where((x) => x.manuscriptId.equals(m.id))).get();
    final work = _pick(mtr, (r) => r.lang, lang)?.title ?? m.title;
    String? master;
    if (m.masterId != null) {
      master = (await (_db.select(
        _db.masters,
      )..where((x) => x.id.equals(m.masterId!))).getSingleOrNull())?.name;
    }
    return (work, master);
  }

  Future<Attribution?> _attribution(String? id) async => id == null
      ? null
      : await (_db.select(
          _db.attributions,
        )..where((x) => x.id.equals(id))).getSingleOrNull();

  /// Snapshot for any block reference (passage, chapter or facsimile page).
  Future<TechniqueSnapshot?> snapshotForRef(String raw, {String lang = 'de'}) {
    final ref = BlockRef.parse(raw);
    return switch (ref.kind) {
      BlockRefKind.passage => snapshotForPassage(ref.id, lang: lang),
      BlockRefKind.chapter => snapshotForChapter(ref.id, lang: lang),
      BlockRefKind.page => snapshotForFacsimilePage(ref.id, lang: lang),
    };
  }

  /// A chapter as one training unit (for chapters without passages or
  /// techniques, and for "Plus" on a work or master).
  Future<TechniqueSnapshot?> snapshotForChapter(
    String chapterId, {
    String lang = 'de',
  }) async {
    final ch = await (_db.select(
      _db.chapters,
    )..where((x) => x.id.equals(chapterId))).getSingleOrNull();
    if (ch == null) return _snapshotForOwnChapter(chapterId);
    final ctr = await (_db.select(
      _db.chapterTranslations,
    )..where((x) => x.chapterId.equals(ch.id))).get();
    final title = _title(ctr, ch, lang);
    final (work, master) = await _workAndMaster(ch.manuscriptId, lang);
    final attr = await _attribution(ch.attributionId);
    return TechniqueSnapshot(
      id: '',
      passageId: BlockRef.chapter(ch.id),
      name: title,
      masterName: master,
      chapterTitle: title,
      workTitle: work,
      folio: folioRangeText(title) ?? folioRangeText(ch.titleSource),
      sourceName: attr?.sourceName,
      sourceUrl: attr?.sourceUrl,
      sourceAuthor: attr?.author,
      licenseCode: attr?.licenseCode,
      licenseUrl: attr?.licenseUrl,
      lang: _pick(ctr, (r) => r.lang, lang)?.lang ?? lang,
    );
  }

  /// An own chapter ("Eigene Quelle") as one training unit; null when
  /// [chapterId] is not an own chapter either.
  Future<TechniqueSnapshot?> _snapshotForOwnChapter(String chapterId) async {
    final ch = await (_db.select(
      _db.userChapters,
    )..where((x) => x.id.equals(chapterId))).getSingleOrNull();
    if (ch == null) return null;
    return TechniqueSnapshot(
      id: '',
      passageId: BlockRef.chapter(ch.id),
      name: ch.title,
      masterName: await _masterNameAny(ch.masterId),
      chapterTitle: ch.title,
      folio: folioRangeText(ch.title),
    );
  }

  /// Name of a catalog master or an own master.
  Future<String?> _masterNameAny(String masterId) async {
    final own = await (_db.select(
      _db.userMasters,
    )..where((x) => x.id.equals(masterId))).getSingleOrNull();
    if (own != null) return own.name;
    final m = await (_db.select(
      _db.masters,
    )..where((x) => x.id.equals(masterId))).getSingleOrNull();
    return m?.name;
  }

  /// The own chapters of [masterId] (catalog or own master) in tree order,
  /// each addable as one chapter block; sub-chapters show their parent as
  /// subtitle. Empty when the master has no own chapters.
  Future<List<ChapterPassage>> ownChapterUnitsForMaster(
    String masterId, {
    String? onlyUnder,
  }) async {
    final rows = await (_db.select(
      _db.userChapters,
    )..where((c) => c.masterId.equals(masterId))).get();
    return _ownTreeUnits(rows, onlyUnder: onlyUnder);
  }

  /// An own chapter followed by all its own sub-chapters (tree order);
  /// empty when [chapterId] is not an own chapter.
  Future<List<ChapterPassage>> ownChapterUnitsForChapter(
    String chapterId,
  ) async {
    final root = await (_db.select(
      _db.userChapters,
    )..where((x) => x.id.equals(chapterId))).getSingleOrNull();
    if (root == null) return const [];
    final rows = await (_db.select(
      _db.userChapters,
    )..where((c) => c.masterId.equals(root.masterId))).get();
    return _ownTreeUnits(rows, onlyUnder: chapterId, includeRoot: true);
  }

  List<ChapterPassage> _ownTreeUnits(
    List<UserChapter> rows, {
    String? onlyUnder,
    bool includeRoot = false,
  }) {
    final ids = {for (final r in rows) r.id};
    final byId = {for (final r in rows) r.id: r};
    final byParent = <String?, List<UserChapter>>{};
    for (final r in rows) {
      final parent = (r.parentId != null && ids.contains(r.parentId))
          ? r.parentId
          : null;
      byParent.putIfAbsent(parent, () => []).add(r);
    }
    for (final list in byParent.values) {
      list.sort((a, b) {
        final o = a.sortOrder.compareTo(b.sortOrder);
        return o != 0 ? o : a.createdAt.compareTo(b.createdAt);
      });
    }
    final out = <ChapterPassage>[];
    void walk(UserChapter c) {
      final parent = c.parentId == null ? null : byId[c.parentId];
      out.add(
        ChapterPassage(
          id: BlockRef.chapter(c.id),
          label: c.title,
          folio: parent?.title,
        ),
      );
      for (final k in byParent[c.id] ?? const <UserChapter>[]) {
        walk(k);
      }
    }

    if (onlyUnder == null) {
      for (final c in byParent[null] ?? const <UserChapter>[]) {
        walk(c);
      }
    } else {
      final root = byId[onlyUnder];
      if (root == null) return const [];
      if (includeRoot) {
        walk(root);
      } else {
        for (final k in byParent[root.id] ?? const <UserChapter>[]) {
          walk(k);
        }
      }
    }
    return out;
  }

  /// The chapter of [manuscriptId] whose title lists [key] in its folio
  /// ranges (first match in sort order), with its localized title.
  Future<(Chapter, String)?> _chapterForFolio(
    String manuscriptId,
    FolioKey key,
    String lang,
  ) async {
    final chapters =
        await (_db.select(_db.chapters)
              ..where((c) => c.manuscriptId.equals(manuscriptId))
              ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
            .get();
    for (final ch in chapters) {
      final ctr = await (_db.select(
        _db.chapterTranslations,
      )..where((x) => x.chapterId.equals(ch.id))).get();
      final title = _title(ctr, ch, lang) ?? '';
      final ranges = [
        ...parseFolioRanges(title),
        ...parseFolioRanges(ch.titleSource),
      ];
      if (ranges.any((r) => r.contains(key))) return (ch, title);
    }
    return null;
  }

  /// One published facsimile page (e.g. a Getty folio) as a training unit.
  /// Source and licence are those of the image; never the image itself.
  Future<TechniqueSnapshot?> snapshotForFacsimilePage(
    String imageId, {
    String lang = 'de',
  }) async {
    final img = await (_db.select(
      _db.sourceImages,
    )..where((x) => x.id.equals(imageId))).getSingleOrNull();
    if (img == null) return null;
    final work = await (_db.select(
      _db.sourceWorks,
    )..where((x) => x.workId.equals(img.workId))).getSingleOrNull();
    final key = FolioKey.tryParse(img.matchKey ?? img.folio);
    final folio = key?.toString() ?? (img.folio ?? '').trim();
    String? chapter;
    String? workTitle;
    String? master;
    if (work?.manuscriptId != null) {
      (workTitle, master) = await _workAndMaster(work!.manuscriptId!, lang);
      if (key != null) {
        chapter = (await _chapterForFolio(work.manuscriptId!, key, lang))?.$2;
      }
    }
    final licenseUrl = img.license ?? work?.license;
    final name = [
      if (folio.isNotEmpty) folio,
      if (chapter != null) chapter,
    ].join(' · ');
    return TechniqueSnapshot(
      id: '',
      passageId: BlockRef.page(img.id),
      name: name.isEmpty ? (work?.title ?? img.id) : name,
      masterName: master,
      chapterTitle: chapter ?? work?.title,
      workTitle: workTitle ?? work?.title,
      folio: folio.isEmpty ? null : folio,
      sourceName: work?.institution ?? work?.title,
      sourceUrl: img.institutionObjectUrl ?? img.sourceObjectUrl,
      licenseCode: facsimileLicenseLabel(licenseUrl),
      licenseUrl: licenseUrl,
      lang: lang,
    );
  }

  /// Facsimile pages that belong to a chapter (by the folio ranges in its
  /// title), for "Plus am Kapitel" when it has neither techniques nor
  /// passages. Ids are page block references.
  Future<List<ChapterPassage>> facsimilePagesForChapter(
    String chapterId, {
    String lang = 'de',
  }) async {
    final ch = await (_db.select(
      _db.chapters,
    )..where((x) => x.id.equals(chapterId))).getSingleOrNull();
    if (ch == null) return const [];
    final ctr = await (_db.select(
      _db.chapterTranslations,
    )..where((x) => x.chapterId.equals(ch.id))).get();
    final content = ContentRepository(_db);
    for (final title in [_title(ctr, ch, lang), ch.titleSource]) {
      final info = await content.facsimileForManuscript(
        ch.manuscriptId,
        chapterTitle: title,
      );
      if (info != null && info.pages.isNotEmpty) {
        return [
          for (final p in info.pages)
            ChapterPassage(
              id: BlockRef.page(p.id),
              label: p.folio,
              folio: p.folio,
            ),
        ];
      }
    }
    return const [];
  }

  /// Top-level chapters of a work, each addable as one chapter block.
  Future<List<ChapterPassage>> chapterUnitsForWork(
    String manuscriptId, {
    String lang = 'de',
    String? subtitle,
  }) async {
    final all =
        await (_db.select(_db.chapters)
              ..where((c) => c.manuscriptId.equals(manuscriptId))
              ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]))
            .get();
    final ids = {for (final c in all) c.id};
    final out = <ChapterPassage>[];
    for (final ch in all) {
      if (ch.parentId != null && ids.contains(ch.parentId)) continue;
      final ctr = await (_db.select(
        _db.chapterTranslations,
      )..where((x) => x.chapterId.equals(ch.id))).get();
      out.add(
        ChapterPassage(
          id: BlockRef.chapter(ch.id),
          label: _title(ctr, ch, lang) ?? ch.slug,
          folio: subtitle,
        ),
      );
    }
    return out;
  }

  /// Chapter units of every work of a master (subtitle = work title).
  Future<List<ChapterPassage>> chapterUnitsForMaster(
    String masterId, {
    String lang = 'de',
  }) async {
    final works =
        await (_db.select(_db.manuscripts)
              ..where((m) => m.masterId.equals(masterId))
              ..orderBy([(m) => OrderingTerm.asc(m.title)]))
            .get();
    final out = <ChapterPassage>[];
    for (final m in works) {
      final (title, _) = await _workAndMaster(m.id, lang);
      out.addAll(await chapterUnitsForWork(m.id, lang: lang, subtitle: title));
    }
    return out;
  }

  /// Passages directly under a work (no chapter), in reading order.
  Future<List<ChapterPassage>> loosePassagesForWork(String manuscriptId) async {
    final rows =
        await (_db.select(_db.textPassages)
              ..where(
                (p) =>
                    p.manuscriptId.equals(manuscriptId) & p.chapterId.isNull(),
              )
              ..orderBy([(p) => OrderingTerm.asc(p.sortOrder)]))
            .get();
    return [
      for (final p in rows)
        ChapterPassage(
          id: p.id,
          label: _folioLabel(p.folioStart, p.folioEnd).isEmpty
              ? '#${p.sortOrder}'
              : _folioLabel(p.folioStart, p.folioEnd),
          folio: p.folioStart,
        ),
    ];
  }

  /// Reader route of a catalog passage (chapter page with the passage
  /// focused, or the work's unchaptered list); null when not local.
  Future<String?> readerRouteForPassage(String passageId) async {
    final ref = BlockRef.parse(passageId);
    if (ref.kind == BlockRefKind.chapter) {
      final ch = await (_db.select(
        _db.chapters,
      )..where((x) => x.id.equals(ref.id))).getSingleOrNull();
      if (ch != null) {
        return '/sources/works/${ch.manuscriptId}/chapters/${ch.id}';
      }
      final own = await (_db.select(
        _db.userChapters,
      )..where((x) => x.id.equals(ref.id))).getSingleOrNull();
      return own == null ? null : '/sources/works/own/chapters/${own.id}';
    }
    if (ref.kind == BlockRefKind.page) {
      final img = await (_db.select(
        _db.sourceImages,
      )..where((x) => x.id.equals(ref.id))).getSingleOrNull();
      if (img == null) return null;
      final work = await (_db.select(
        _db.sourceWorks,
      )..where((x) => x.workId.equals(img.workId))).getSingleOrNull();
      final ms = work?.manuscriptId;
      if (ms == null) return null;
      final key = FolioKey.tryParse(img.matchKey ?? img.folio);
      final hit = key == null ? null : await _chapterForFolio(ms, key, 'de');
      return hit == null
          ? '/sources/works/$ms'
          : '/sources/works/$ms/chapters/${hit.$1.id}';
    }
    final p = await (_db.select(
      _db.textPassages,
    )..where((x) => x.id.equals(ref.id))).getSingleOrNull();
    if (p == null) return null;
    if (p.chapterId == null) return '/sources/works/${p.manuscriptId}/passages';
    return '/sources/works/${p.manuscriptId}/chapters/${p.chapterId}'
        '?passage=${p.id}';
  }

  /// Passages of a chapter and all its sub-chapters, in reading order
  /// (for "Plus am Kapitel" when the chapter has no techniques).
  Future<List<ChapterPassage>> passagesForChapter(String chapterId) async {
    final ordered = await _chapterSubtree(chapterId);
    if (ordered.isEmpty) return const [];
    final rows =
        await (_db.select(_db.textPassages)
              ..where((p) => p.chapterId.isIn(ordered))
              ..orderBy([(p) => OrderingTerm.asc(p.sortOrder)]))
            .get();
    final rank = {for (final (i, c) in ordered.indexed) c: i};
    rows.sort((a, b) {
      final c = (rank[a.chapterId] ?? 0).compareTo(rank[b.chapterId] ?? 0);
      return c != 0 ? c : a.sortOrder.compareTo(b.sortOrder);
    });
    return [
      for (final p in rows)
        ChapterPassage(
          id: p.id,
          label: _folioLabel(p.folioStart, p.folioEnd).isEmpty
              ? '#${p.sortOrder}'
              : _folioLabel(p.folioStart, p.folioEnd),
          folio: p.folioStart,
        ),
    ];
  }

  /// [chapterId] followed by all descendants, depth-first, siblings by
  /// sort order.
  Future<List<String>> _chapterSubtree(String chapterId) async {
    final root = await (_db.select(
      _db.chapters,
    )..where((c) => c.id.equals(chapterId))).getSingleOrNull();
    if (root == null) return const [];
    final all = await (_db.select(
      _db.chapters,
    )..where((c) => c.manuscriptId.equals(root.manuscriptId))).get();
    final byParent = groupBy(all, (Chapter c) => c.parentId);
    final out = <String>[];
    void walk(String id) {
      out.add(id);
      final kids = [...?byParent[id]]
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      for (final k in kids) {
        walk(k.id);
      }
    }

    walk(chapterId);
    return out;
  }

  /// Appends one passage block per snapshot (Plus on a passage card: one;
  /// Plus on a chapter without techniques: the checked passages).
  Future<List<String>> addPassageBlocks(
    String folderId,
    List<TechniqueSnapshot> passages,
  ) => addTechniqueBlocks(folderId, passages, origin: TechniqueOrigin.passage);

  /// Techniques linked to a catalog chapter (and its sub-chapters) via
  /// technique_sources.passage_id -> text_passages.chapter_id, in reading
  /// order, each technique once.
  Future<List<ChapterTechnique>> techniquesForChapter(
    String chapterId, {
    String lang = 'de',
  }) async {
    final chapterIds = await _chapterSubtree(chapterId);
    if (chapterIds.isEmpty) return const [];
    final rows = await _db
        .customSelect(
          'SELECT ts.technique_id AS tid, p.folio_start AS folio, '
          'p.sort_order AS so, p.chapter_id AS cid '
          'FROM technique_sources ts '
          'JOIN text_passages p ON p.id = ts.passage_id '
          'WHERE p.chapter_id IN (${List.filled(chapterIds.length, '?').join(',')})',
          variables: [for (final c in chapterIds) Variable.withString(c)],
          readsFrom: {_db.techniqueSources, _db.textPassages},
        )
        .get();
    final chapterRank = {for (final (i, c) in chapterIds.indexed) c: i};
    rows.sort((a, b) {
      final ca = chapterRank[a.read<String>('cid')] ?? 0;
      final cb = chapterRank[b.read<String>('cid')] ?? 0;
      if (ca != cb) return ca.compareTo(cb);
      return a.read<int>('so').compareTo(b.read<int>('so'));
    });
    final seen = <String>{};
    final result = <ChapterTechnique>[];
    for (final r in rows) {
      final tid = r.read<String>('tid');
      if (!seen.add(tid)) continue;
      final t = await (_db.select(
        _db.techniques,
      )..where((x) => x.id.equals(tid))).getSingleOrNull();
      if (t == null) continue;
      final trans = await (_db.select(
        _db.techniqueTranslations,
      )..where((x) => x.techniqueId.equals(tid))).get();
      result.add(
        ChapterTechnique(
          id: tid,
          name:
              _pick(trans, (x) => x.lang, lang)?.name ??
              t.originalName ??
              t.slug,
          folio: r.readNullable<String>('folio'),
        ),
      );
    }
    return result;
  }

  // ------------------------------------------------------- adopt (copy)

  /// "Übernehmen in meine Ordner": an own, editable copy of an imported
  /// folder. The imported view stays until the user deletes it.
  Future<TrainingFolder> adoptFolder(
    String importedFolderId, {
    String? intoParentId,
  }) async {
    final source = await getFolderDetail(importedFolderId);
    if (source == null) throw StateError('folder not found');
    late TrainingFolder copy;
    await _db.transaction(() async {
      copy = await createFolder(
        await uniqueFolderName(source.folder.name, parentId: intoParentId),
        notes: source.folder.notes,
        parentId: intoParentId,
      );
      final now = _now();
      for (final (i, b) in source.blocks.indexed) {
        final id = _uuid.v4();
        await _db
            .into(_db.localTrainingBlocks)
            .insert(
              b.block
                  .toCompanion(true)
                  .copyWith(
                    id: Value(id),
                    folderId: Value(copy.id),
                    position: Value(i),
                    remoteId: const Value(null),
                    pendingRemoteSync: const Value(true),
                    pendingRemoteDelete: const Value(false),
                    createdAt: Value(now),
                    updatedAt: Value(now),
                  ),
            );
        for (final img in b.images) {
          await _db
              .into(_db.localTrainingBlockImages)
              .insert(
                LocalTrainingBlockImagesCompanion.insert(
                  id: _uuid.v4(),
                  blockId: id,
                  bytes: img.bytes,
                  mimeType: Value(img.mimeType),
                  sortOrder: Value(img.sortOrder),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }
      // Subfolders are copied along (own, editable).
      for (final sub in source.subfolders) {
        await adoptFolder(sub.folder.id, intoParentId: copy.id);
      }
    });
    return copy;
  }

  // ------------------------------------------------- sessions & progress

  /// Starts a session from a folder: one entry per block in saved order.
  Future<String> startSession(String folderId) async {
    final detail = await getFolderDetail(folderId);
    if (detail == null) throw StateError('folder not found');
    final id = _uuid.v4();
    final now = _now();
    await _db.transaction(() async {
      await _db
          .into(_db.localTrainingSessions)
          .insert(
            LocalTrainingSessionsCompanion.insert(
              id: id,
              title: detail.folder.name,
              startedAt: now,
              folderId: Value(folderId),
              pendingRemoteSync: const Value(true),
              createdAt: now,
              updatedAt: now,
            ),
          );
      for (final (i, b) in detail.blocks.indexed) {
        await _db
            .into(_db.localSessionEntries)
            .insert(
              LocalSessionEntriesCompanion.insert(
                id: _uuid.v4(),
                sessionId: id,
                techniqueId: Value(
                  b.block.techniqueOrigin == TechniqueOrigin.catalog
                      ? b.block.techniqueId
                      : null,
                ),
                blockId: Value(b.block.id),
                notes: Value(b.block.note),
                sortOrder: Value(i),
                pendingRemoteSync: const Value(true),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
      await _touchFolder(folderId, used: true);
    });
    return id;
  }

  /// Sessions started from [folderId] with their entries, oldest first
  /// (training export, opt-in).
  Future<List<(LocalTrainingSession, List<LocalSessionEntry>)>>
  sessionsForFolder(String folderId) async {
    final sessions =
        await (_db.select(_db.localTrainingSessions)
              ..where(
                (t) =>
                    t.folderId.equals(folderId) &
                    t.pendingRemoteDelete.equals(false),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.startedAt)]))
            .get();
    return [
      for (final ses in sessions)
        (
          ses,
          (await sessionEntries(ses.id))
              .where((e) => !e.pendingRemoteDelete)
              .toList(),
        ),
    ];
  }

  Future<LocalTrainingSession?> getSession(String id) => (_db.select(
    _db.localTrainingSessions,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<LocalSessionEntry>> sessionEntries(String sessionId) =>
      (_db.select(_db.localSessionEntries)
            ..where((t) => t.sessionId.equals(sessionId))
            ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
          .get();

  /// Ends a session. Every technique in [doneTechniqueIds] gets +1 and
  /// last_trained_at = now (progress is on the technique, not the block).
  Future<void> finishSession(
    String sessionId, {
    required Iterable<String> doneTechniqueIds,
  }) async {
    final now = _now();
    await _db.transaction(() async {
      await (_db.update(
        _db.localTrainingSessions,
      )..where((t) => t.id.equals(sessionId))).write(
        LocalTrainingSessionsCompanion(
          endedAt: Value(now),
          updatedAt: Value(now),
          pendingRemoteSync: const Value(true),
        ),
      );
      for (final tid in doneTechniqueIds.toSet()) {
        final p = await (_db.select(
          _db.localTechniqueProgress,
        )..where((t) => t.techniqueId.equals(tid))).getSingleOrNull();
        await _db
            .into(_db.localTechniqueProgress)
            .insertOnConflictUpdate(
              LocalTechniqueProgressCompanion.insert(
                techniqueId: tid,
                lastTrainedAt: Value(now),
                timesTrained: Value((p?.timesTrained ?? 0) + 1),
                pendingRemoteSync: const Value(true),
                updatedAt: now,
              ),
            );
      }
    });
  }

  Future<TechniqueProgress?> progressFor(String techniqueId) => (_db.select(
    _db.localTechniqueProgress,
  )..where((t) => t.techniqueId.equals(techniqueId))).getSingleOrNull();

  Stream<Map<String, TechniqueProgress>> watchProgress() => _db
      .select(_db.localTechniqueProgress)
      .watch()
      .map((rows) => {for (final r in rows) r.techniqueId: r});

  /// Which technique ids exist in the local catalog.
  Future<Set<String>> existingTechniqueIds(Iterable<String> ids) async {
    final list = ids.toSet().toList();
    if (list.isEmpty) return {};
    final rows = await (_db.select(
      _db.techniques,
    )..where((t) => t.id.isIn(list))).get();
    return {for (final r in rows) r.id};
  }
}

enum BlockSort { name, master }

/// What deleting a folder would remove (confirmation dialog).
class FolderDeleteInfo {
  const FolderDeleteInfo({
    required this.blocks,
    required this.subfolders,
    required this.totalBlocks,
    this.parentId,
  });

  /// Blocks directly in the folder.
  final int blocks;

  /// Folders below it (all levels).
  final int subfolders;

  /// Blocks in it and below.
  final int totalBlocks;
  final String? parentId;

  bool get isEmpty => totalBlocks == 0 && subfolders == 0;
}
