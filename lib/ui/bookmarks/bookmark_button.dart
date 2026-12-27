import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/providers/training_providers.dart';

String bookmarkText(BuildContext context, String de, String en) =>
    Localizations.localeOf(context).languageCode == 'de' ? de : en;

/// Bookmark button of one passage: mark it as interesting (any number, with
/// an optional note) or set the single "continue reading here" mark of the
/// work.
class PassageBookmarkButton extends ConsumerWidget {
  const PassageBookmarkButton({
    super.key,
    required this.passageId,
    required this.workId,
  });

  final String passageId;
  final String workId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marked = ref.watch(bookmarkMarksProvider).value?.containsKey(
          passageId,
        ) ??
        false;
    final isResume = ref.watch(bookmarkResumesProvider).value?[workId] ==
        passageId;
    return IconButton(
      key: Key('bookmark-$passageId'),
      tooltip: bookmarkText(context, 'Lesezeichen', 'Bookmark'),
      icon: Icon(
        isResume
            ? Icons.bookmark_added
            : (marked ? Icons.bookmark : Icons.bookmark_border),
      ),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => _BookmarkSheet(passageId: passageId, workId: workId),
      ),
    );
  }
}

class _BookmarkSheet extends ConsumerStatefulWidget {
  const _BookmarkSheet({required this.passageId, required this.workId});

  final String passageId;
  final String workId;

  @override
  ConsumerState<_BookmarkSheet> createState() => _BookmarkSheetState();
}

class _BookmarkSheetState extends ConsumerState<_BookmarkSheet> {
  late final TextEditingController _note;

  @override
  void initState() {
    super.initState();
    final existing = ref.read(bookmarkMarksProvider).value?[widget.passageId];
    _note = TextEditingController(text: existing ?? '');
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.read(bookmarksRepositoryProvider);
    final marked =
        ref.watch(bookmarkMarksProvider).value?.containsKey(widget.passageId) ??
        false;
    final isResume =
        ref.watch(bookmarkResumesProvider).value?[widget.workId] ==
        widget.passageId;
    String t(String de, String en) => bookmarkText(context, de, en);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            key: const Key('bookmark-note'),
            controller: _note,
            minLines: 1,
            maxLines: 3,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            decoration: InputDecoration(
              labelText: t('Notiz (optional)', 'Note (optional)'),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const Key('bookmark-save'),
            icon: const Icon(Icons.bookmark),
            label: Text(
              marked
                  ? t('Lesezeichen aktualisieren', 'Update bookmark')
                  : t('Lesezeichen setzen', 'Add bookmark'),
            ),
            onPressed: () async {
              await repo.setMark(widget.passageId, note: _note.text);
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
          if (marked)
            TextButton(
              key: const Key('bookmark-remove'),
              onPressed: () async {
                await repo.removeMark(widget.passageId);
                if (context.mounted) Navigator.of(context).pop();
              },
              child: Text(t('Lesezeichen entfernen', 'Remove bookmark')),
            ),
          const SizedBox(height: 4),
          OutlinedButton.icon(
            key: const Key('bookmark-resume'),
            icon: const Icon(Icons.bookmark_added),
            label: Text(
              isResume
                  ? t('Weiterlesen-Marke entfernen', 'Remove continue mark')
                  : t(
                      'Hier weiterlesen (für dieses Buch)',
                      'Continue reading here (this book)',
                    ),
            ),
            onPressed: () async {
              if (isResume) {
                await repo.removeResume(widget.workId);
              } else {
                await repo.setResume(widget.workId, widget.passageId);
              }
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
