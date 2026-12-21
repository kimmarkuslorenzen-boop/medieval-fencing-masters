import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:uuid/uuid.dart';

/// Discriminators for rows in [LocalNotes] / [LocalNoteImages].
abstract final class NoteTargets {
  static const chapter = 'chapter';
  static const technique = 'technique';
}

/// Local-only notes for one catalog item. Catalog sync never reads or writes these.
class LocalNoteBundle {
  const LocalNoteBundle({
    required this.targetType,
    required this.targetId,
    required this.body,
    required this.images,
    this.updatedAt,
  });

  final String targetType;
  final String targetId;
  final String body;
  final List<LocalNoteImage> images;
  final DateTime? updatedAt;

  bool get isEmpty => body.trim().isEmpty && images.isEmpty;
}

class NoteTarget {
  const NoteTarget(this.type, this.id);

  final String type;
  final String id;

  @override
  bool operator ==(Object other) =>
      other is NoteTarget && other.type == type && other.id == id;

  @override
  int get hashCode => Object.hash(type, id);
}

class LocalNotesRepository {
  LocalNotesRepository(this.db);

  final HemaDatabase db;
  static const _uuid = Uuid();

  Stream<LocalNoteBundle> watch(String targetType, String targetId) {
    final noteQuery = db.select(db.localNotes)
      ..where(
        (t) => t.targetType.equals(targetType) & t.targetId.equals(targetId),
      );
    final imagesQuery = db.select(db.localNoteImages)
      ..where(
        (t) => t.targetType.equals(targetType) & t.targetId.equals(targetId),
      )
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);

    // Re-emit when the note OR its pictures change (add, delete, edit).
    return db
        .customSelect(
          'SELECT 1',
          readsFrom: {db.localNotes, db.localNoteImages},
        )
        .watch()
        .asyncMap((_) async {
          final note = await noteQuery.getSingleOrNull();
          final images = await imagesQuery.get();
          return LocalNoteBundle(
            targetType: targetType,
            targetId: targetId,
            body: note?.body ?? '',
            images: images,
            updatedAt: note?.updatedAt,
          );
        });
  }

  Future<LocalNoteBundle> get(String targetType, String targetId) async {
    final note =
        await (db.select(db.localNotes)..where(
              (t) =>
                  t.targetType.equals(targetType) & t.targetId.equals(targetId),
            ))
            .getSingleOrNull();
    final images =
        await (db.select(db.localNoteImages)
              ..where(
                (t) =>
                    t.targetType.equals(targetType) &
                    t.targetId.equals(targetId),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    return LocalNoteBundle(
      targetType: targetType,
      targetId: targetId,
      body: note?.body ?? '',
      images: images,
      updatedAt: note?.updatedAt,
    );
  }

  Future<void> saveBody(String targetType, String targetId, String body) async {
    final now = DateTime.now().toUtc();
    await db
        .into(db.localNotes)
        .insertOnConflictUpdate(
          LocalNotesCompanion(
            targetType: Value(targetType),
            targetId: Value(targetId),
            body: Value(body),
            updatedAt: Value(now),
          ),
        );
  }

  /// Marks the note as changed without touching its text, creating an empty
  /// note if there is none. Image changes used to read the body and write
  /// it back, which could undo a text save that ran in between (H1).
  Future<void> touch(String targetType, String targetId) async {
    final now = DateTime.now().toUtc();
    await db
        .into(db.localNotes)
        .insert(
          LocalNotesCompanion(
            targetType: Value(targetType),
            targetId: Value(targetId),
            body: const Value(''),
            updatedAt: Value(now),
          ),
          onConflict: DoUpdate(
            (old) => LocalNotesCompanion(updatedAt: Value(now)),
          ),
        );
  }

  Future<LocalNoteImage> addImage({
    required String targetType,
    required String targetId,
    required Uint8List bytes,
    String mimeType = 'image/jpeg',
    String? localPath,
  }) async {
    final existing =
        await (db.select(db.localNoteImages)..where(
              (t) =>
                  t.targetType.equals(targetType) & t.targetId.equals(targetId),
            ))
            .get();
    final nextOrder = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    final row = LocalNoteImage(
      id: _uuid.v4(),
      targetType: targetType,
      targetId: targetId,
      localPath: localPath,
      bytes: bytes,
      mimeType: mimeType,
      sortOrder: nextOrder,
      createdAt: DateTime.now().toUtc(),
    );
    await db.into(db.localNoteImages).insert(row);
    // Touch the parent note so updatedAt reflects image changes even when
    // the text body is still empty.
    await touch(targetType, targetId);
    return row;
  }

  /// Replaces the bytes of exactly this picture (editing an existing pose).
  Future<bool> replaceImage(
    String imageId,
    Uint8List bytes, {
    String mimeType = 'image/png',
  }) async {
    final n =
        await (db.update(
          db.localNoteImages,
        )..where((t) => t.id.equals(imageId))).write(
          LocalNoteImagesCompanion(
            bytes: Value(bytes),
            mimeType: Value(mimeType),
          ),
        );
    return n > 0;
  }

  Future<void> deleteImage(String imageId) async {
    final row = await (db.select(
      db.localNoteImages,
    )..where((t) => t.id.equals(imageId))).getSingleOrNull();
    await (db.delete(
      db.localNoteImages,
    )..where((t) => t.id.equals(imageId))).go();
    if (row != null) {
      await touch(row.targetType, row.targetId);
    }
  }
}
