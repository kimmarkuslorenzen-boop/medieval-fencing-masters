import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';

/// Row types in [LocalNotes] used for bookmarks (local only, never synced).
abstract final class BookmarkKinds {
  /// Any number of marked passages: target id = passage id, body = note.
  static const mark = 'bookmark';

  /// "Continue reading here", one per work: target id = work id,
  /// body = passage id.
  static const resume = 'resume';
}

class Bookmark {
  const Bookmark({
    required this.kind,
    required this.passageId,
    required this.updatedAt,
    this.workId,
    this.note = '',
  });

  final String kind;
  final String passageId;
  final String? workId;
  final String note;
  final DateTime updatedAt;

  bool get isResume => kind == BookmarkKinds.resume;
}

class BookmarksRepository {
  BookmarksRepository(this.db, {DateTime Function()? clock})
    : _clock = clock ?? (() => DateTime.now().toUtc());

  final HemaDatabase db;
  final DateTime Function() _clock;

  SimpleSelectStatement<$LocalNotesTable, LocalNote> _of(String kind) =>
      db.select(db.localNotes)..where((t) => t.targetType.equals(kind));

  Stream<List<Bookmark>> watchAll() {
    final q = db.select(db.localNotes)
      ..where(
        (t) =>
            t.targetType.equals(BookmarkKinds.mark) |
            t.targetType.equals(BookmarkKinds.resume),
      )
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    return q.watch().map((rows) => rows.map(_fromRow).toList());
  }

  Bookmark _fromRow(LocalNote r) {
    final resume = r.targetType == BookmarkKinds.resume;
    return Bookmark(
      kind: r.targetType,
      passageId: resume ? r.body : r.targetId,
      workId: resume ? r.targetId : null,
      note: resume ? '' : r.body,
      updatedAt: r.updatedAt,
    );
  }

  /// Marked passage ids -> note.
  Stream<Map<String, String>> watchMarks() {
    return _of(
      BookmarkKinds.mark,
    ).watch().map((rows) => {for (final r in rows) r.targetId: r.body});
  }

  /// Work id -> passage id of the "continue here" mark.
  Stream<Map<String, String>> watchResumes() {
    return _of(
      BookmarkKinds.resume,
    ).watch().map((rows) => {for (final r in rows) r.targetId: r.body});
  }

  Future<void> setMark(String passageId, {String note = ''}) {
    return db
        .into(db.localNotes)
        .insertOnConflictUpdate(
          LocalNotesCompanion.insert(
            targetType: BookmarkKinds.mark,
            targetId: passageId,
            body: Value(note.trim()),
            updatedAt: _clock(),
          ),
        );
  }

  Future<void> removeMark(String passageId) {
    return (db.delete(db.localNotes)..where(
          (t) =>
              t.targetType.equals(BookmarkKinds.mark) &
              t.targetId.equals(passageId),
        ))
        .go();
  }

  Future<void> setResume(String workId, String passageId) {
    return db
        .into(db.localNotes)
        .insertOnConflictUpdate(
          LocalNotesCompanion.insert(
            targetType: BookmarkKinds.resume,
            targetId: workId,
            body: Value(passageId),
            updatedAt: _clock(),
          ),
        );
  }

  Future<void> removeResume(String workId) {
    return (db.delete(db.localNotes)..where(
          (t) =>
              t.targetType.equals(BookmarkKinds.resume) &
              t.targetId.equals(workId),
        ))
        .go();
  }
}
