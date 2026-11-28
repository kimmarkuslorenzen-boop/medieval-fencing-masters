import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/repositories/content_models.dart';

/// Origin value used for user chapters inside [ChapterListItem].
const kOwnOrigin = 'own';

ChapterListItem ownChapterListItem(
  UserChapter c, {
  List<ChapterListItem> children = const [],
}) {
  return ChapterListItem(
    id: c.id,
    manuscriptId: kOwnWorkId,
    parentId: c.parentId,
    sortOrder: c.sortOrder,
    slug: c.id,
    title: c.title,
    origin: kOwnOrigin,
    children: children,
  );
}

/// Builds the same tree shape the catalog uses. Chapters whose parent is
/// missing (e.g. after a partial import) are shown at the top level.
List<ChapterListItem> buildOwnChapterTree(List<UserChapter> rows) {
  final ids = {for (final r in rows) r.id};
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
  final visiting = <String>{};
  List<ChapterListItem> build(String? parent) {
    return [
      for (final r in byParent[parent] ?? const <UserChapter>[])
        if (visiting.add(r.id)) ownChapterListItem(r, children: build(r.id)),
    ];
  }

  return build(null);
}

/// All ids in the subtree below [rootId] (excluding the root).
Set<String> ownDescendantIds(List<UserChapter> rows, String rootId) {
  final out = <String>{};
  void walk(String id) {
    for (final r in rows) {
      if (r.parentId == id && out.add(r.id)) walk(r.id);
    }
  }

  walk(rootId);
  return out;
}
