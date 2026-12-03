import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';

/// Asks for a folder name; null when cancelled.
Future<String?> askFolderName(
  BuildContext context, {
  String initial = '',
  String? title,
}) async {
  final name = await showDialog<String>(
    context: context,
    builder: (ctx) => _FolderNameDialog(initial: initial, title: title),
  );
  final trimmed = name?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

class _FolderNameDialog extends StatefulWidget {
  const _FolderNameDialog({required this.initial, this.title});

  final String initial;
  final String? title;

  @override
  State<_FolderNameDialog> createState() => _FolderNameDialogState();
}

class _FolderNameDialogState extends State<_FolderNameDialog> {
  late final _ctrl = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title ?? l10n.folderNew),
      content: TextField(
        key: const Key('folder-name-field'),
        controller: _ctrl,
        autofocus: true,
        decoration: InputDecoration(labelText: l10n.folderNameLabel),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('folder-name-save'),
          onPressed: () => Navigator.pop(context, _ctrl.text),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

/// Folder picker for "Plus": own folders, last used on top, plus "new".
Future<String?> pickTargetFolder(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  final folders = pickerFolders(await repo.listFolders());
  if (!context.mounted) return null;
  final choice = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * 0.7,
        ),
        child: ListView(
          key: const Key('folder-picker'),
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(
                l10n.addToFolderTitle,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
            ),
            ListTile(
              key: const Key('picker-new-folder'),
              leading: const Icon(Icons.create_new_folder_outlined),
              title: Text(l10n.folderNew),
              onTap: () => Navigator.pop(ctx, '__new__'),
            ),
            const Divider(height: 1),
            for (final f in folders)
              ListTile(
                key: Key('picker-folder-${f.folder.id}'),
                leading: const Icon(Icons.folder_outlined),
                title: Text(f.folder.name),
                subtitle: Text(l10n.folderBlockCount(f.blockCount)),
                onTap: () => Navigator.pop(ctx, f.folder.id),
              ),
          ],
        ),
      ),
    ),
  );
  if (choice != '__new__' || !context.mounted) return choice;
  final name = await askFolderName(context);
  if (name == null) return null;
  final folder = await repo.createFolder(await repo.uniqueFolderName(name));
  return folder.id;
}

Future<void> _addSnapshots(
  BuildContext context,
  WidgetRef ref,
  String folderId,
  List<TechniqueSnapshot> snaps,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  await repo.addTechniqueBlocks(folderId, snaps);
  final folder = await repo.getFolder(folderId);
  ref.read(trainingSyncControllerProvider.notifier).sync();
  messenger.showSnackBar(
    SnackBar(
      content: Text(l10n.addedToFolder(snaps.length, folder?.name ?? '')),
      action: SnackBarAction(
        label: l10n.addedToFolderOpen,
        onPressed: () => router.go('/training/folders/$folderId'),
      ),
    ),
  );
}

/// Plus on a technique: exactly this technique as one block.
Future<void> addTechniqueToFolder(
  BuildContext context,
  WidgetRef ref,
  String techniqueId,
) async {
  final lang = ref.read(localeLangProvider);
  final snap = await ref
      .read(trainingRepositoryProvider)
      .snapshotForTechnique(techniqueId, lang: lang);
  if (snap == null || !context.mounted) return;
  final folderId = await pickTargetFolder(context, ref);
  if (folderId == null || !context.mounted) return;
  await _addSnapshots(context, ref, folderId, [snap]);
}

/// Plus on a chapter: the chapter's techniques as single blocks, after a
/// confirmation with every technique checked (uncheckable).
Future<void> addChapterToFolder(
  BuildContext context,
  WidgetRef ref, {
  required String chapterId,
  required String chapterTitle,
}) async {
  final l10n = AppLocalizations.of(context);
  final lang = ref.read(localeLangProvider);
  final repo = ref.read(trainingRepositoryProvider);
  final techniques = await repo.techniquesForChapter(chapterId, lang: lang);
  if (!context.mounted) return;
  if (techniques.isEmpty) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.chapterAddNone)));
    return;
  }
  final checked = {for (final t in techniques) t.id};
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        key: const Key('chapter-add-dialog'),
        title: Text(l10n.chapterAddTitle(chapterTitle)),
        content: SizedBox(
          width: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.chapterAddHint),
              const SizedBox(height: 8),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final t in techniques)
                      CheckboxListTile(
                        key: Key('chapter-technique-${t.id}'),
                        value: checked.contains(t.id),
                        onChanged: (v) => setState(
                          () => v == true
                              ? checked.add(t.id)
                              : checked.remove(t.id),
                        ),
                        title: Text(t.name),
                        subtitle: t.folio == null ? null : Text(t.folio!),
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('chapter-add-confirm'),
            onPressed: checked.isEmpty ? null : () => Navigator.pop(ctx, true),
            child: Text(l10n.chapterAddConfirm(checked.length)),
          ),
        ],
      ),
    ),
  );
  if (ok != true || !context.mounted) return;
  final folderId = await pickTargetFolder(context, ref);
  if (folderId == null || !context.mounted) return;
  final snaps = <TechniqueSnapshot>[];
  for (final t in techniques) {
    if (!checked.contains(t.id)) continue;
    final s = await repo.snapshotForTechnique(t.id, lang: lang);
    if (s != null) snaps.add(s);
  }
  if (!context.mounted) return;
  await _addSnapshots(context, ref, folderId, snaps);
}

/// The plus button used on technique tiles and the technique detail.
class AddToFolderButton extends ConsumerWidget {
  const AddToFolderButton({super.key, required this.techniqueId});

  final String techniqueId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      key: Key('add-to-folder-$techniqueId'),
      tooltip: AppLocalizations.of(context).addToFolder,
      icon: const Icon(Icons.add_circle_outline),
      onPressed: () => addTechniqueToFolder(context, ref, techniqueId),
    );
  }
}
