import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:uuid/uuid.dart';

/// Local-only notes for one chapter. Catalog sync never reads or writes these.
class ChapterNoteBundle {
  const ChapterNoteBundle({
    required this.chapterId,
    required this.body,
    required this.images,
    this.updatedAt,
  });

  final String chapterId;
  final String body;
  final List<ChapterNoteImage> images;
  final DateTime? updatedAt;

  bool get isEmpty => body.trim().isEmpty && images.isEmpty;
}

class ChapterNotesRepository {
  ChapterNotesRepository(this.db);

  final HemaDatabase db;
  static const _uuid = Uuid();

  Stream<ChapterNoteBundle> watch(String chapterId) {
    final noteQuery = db.select(db.chapterNotes)
      ..where((t) => t.chapterId.equals(chapterId));
    final imagesQuery = db.select(db.chapterNoteImages)
      ..where((t) => t.chapterId.equals(chapterId))
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);

    return db.select(db.chapterNotes).watch().asyncMap((_) async {
      final note = await noteQuery.getSingleOrNull();
      final images = await imagesQuery.get();
      return ChapterNoteBundle(
        chapterId: chapterId,
        body: note?.body ?? '',
        images: images,
        updatedAt: note?.updatedAt,
      );
    });
  }

  Future<ChapterNoteBundle> get(String chapterId) async {
    final note = await (db.select(db.chapterNotes)
          ..where((t) => t.chapterId.equals(chapterId)))
        .getSingleOrNull();
    final images = await (db.select(db.chapterNoteImages)
          ..where((t) => t.chapterId.equals(chapterId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return ChapterNoteBundle(
      chapterId: chapterId,
      body: note?.body ?? '',
      images: images,
      updatedAt: note?.updatedAt,
    );
  }

  Future<void> saveBody(String chapterId, String body) async {
    final now = DateTime.now().toUtc();
    await db
        .into(db.chapterNotes)
        .insertOnConflictUpdate(
          ChapterNotesCompanion(
            chapterId: Value(chapterId),
            body: Value(body),
            updatedAt: Value(now),
          ),
        );
  }

  Future<ChapterNoteImage> addImage({
    required String chapterId,
    required Uint8List bytes,
    String mimeType = 'image/jpeg',
    String? localPath,
  }) async {
    final existing = await (db.select(db.chapterNoteImages)
          ..where((t) => t.chapterId.equals(chapterId)))
        .get();
    final nextOrder = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    final row = ChapterNoteImage(
      id: _uuid.v4(),
      chapterId: chapterId,
      localPath: localPath,
      bytes: bytes,
      mimeType: mimeType,
      sortOrder: nextOrder,
      createdAt: DateTime.now().toUtc(),
    );
    await db.into(db.chapterNoteImages).insert(row);
    // Touch the parent note so updatedAt reflects image changes even when
    // the text body is still empty.
    final current = await get(chapterId);
    await saveBody(chapterId, current.body);
    return row;
  }

  Future<void> deleteImage(String imageId) async {
    final row = await (db.select(db.chapterNoteImages)
          ..where((t) => t.id.equals(imageId)))
        .getSingleOrNull();
    await (db.delete(db.chapterNoteImages)..where((t) => t.id.equals(imageId)))
        .go();
    if (row != null) {
      final current = await get(row.chapterId);
      await saveBody(row.chapterId, current.body);
    }
  }
}
