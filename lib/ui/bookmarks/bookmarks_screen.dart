import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/bookmarks_repository.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/bookmarks/bookmark_button.dart';

/// All bookmarks: the "continue reading" marks first, then the marked
/// passages, newest first.
class BookmarksScreen extends ConsumerWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(bookmarkListProvider);
    String t(String de, String en) => bookmarkText(context, de, en);
    return Scaffold(
      key: const Key('bookmarks-screen'),
      appBar: AppBar(title: Text(t('Lesezeichen', 'Bookmarks'))),
      body: list.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  t(
                    'Noch keine Lesezeichen. Tippe in einem Kapitel bei einer Stelle auf das Lesezeichen-Symbol.',
                    'No bookmarks yet. Tap the bookmark icon on a passage in a chapter.',
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          final resumes = items.where((b) => b.isResume).toList();
          final marks = items.where((b) => !b.isResume).toList();
          return ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              if (resumes.isNotEmpty) _header(context, t('Weiterlesen', 'Continue reading')),
              for (final b in resumes) _BookmarkTile(bookmark: b),
              if (marks.isNotEmpty) _header(context, t('Lesezeichen', 'Bookmarks')),
              for (final b in marks) _BookmarkTile(bookmark: b),
            ],
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
    child: Text(text, style: Theme.of(context).textTheme.titleSmall),
  );
}

class _BookmarkTile extends ConsumerWidget {
  const _BookmarkTile({required this.bookmark});

  final Bookmark bookmark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(trainingRepositoryProvider);
    final lang = Localizations.localeOf(context).languageCode;
    return FutureBuilder<TechniqueSnapshot?>(
      future: repo.snapshotForPassage(bookmark.passageId, lang: lang),
      builder: (context, snap) {
        final s = snap.data;
        final title = [
          if ((s?.masterName ?? '').isNotEmpty) s!.masterName!,
          if ((s?.workTitle ?? '').isNotEmpty) s!.workTitle!,
        ].join(' · ');
        final place = s?.name ?? '';
        final id = bookmark.isResume ? bookmark.workId : bookmark.passageId;
        return ListTile(
          key: Key('bookmark-tile-${bookmark.kind}-$id'),
          leading: Icon(
            bookmark.isResume ? Icons.bookmark_added : Icons.bookmark,
          ),
          title: Text(title.isEmpty ? place : title),
          subtitle: Text(
            [
              if (title.isNotEmpty && place.isNotEmpty) place,
              if (bookmark.note.isNotEmpty) bookmark.note,
            ].join('\n'),
          ),
          isThreeLine: bookmark.note.isNotEmpty && title.isNotEmpty,
          trailing: IconButton(
            key: Key('bookmark-delete-${bookmark.kind}-$id'),
            tooltip: bookmarkText(context, 'Entfernen', 'Remove'),
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              final r = ref.read(bookmarksRepositoryProvider);
              if (bookmark.isResume) {
                r.removeResume(bookmark.workId!);
              } else {
                r.removeMark(bookmark.passageId);
              }
            },
          ),
          onTap: () => _open(context, ref),
        );
      },
    );
  }

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final route = await ref
        .read(trainingRepositoryProvider)
        .readerRouteForPassage(bookmark.passageId);
    if (route == null || !context.mounted) return;
    // Same as the search page: leave the full-screen route first, then open
    // the reader from the tab-shell page below it.
    final router = GoRouter.of(context);
    if (router.canPop()) router.pop();
    WidgetsBinding.instance.addPostFrameCallback((_) => router.push(route));
  }
}
