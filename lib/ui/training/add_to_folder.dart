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
    useRootNavigator: true,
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
                title: Text(f.path),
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
  List<TechniqueSnapshot> snaps, {
  bool passages = false,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  if (passages) {
    await repo.addPassageBlocks(folderId, snaps);
  } else {
    await repo.addTechniqueBlocks(folderId, snaps);
  }
  final folder = await repo.getFolder(folderId);
  ref.read(trainingSyncControllerProvider.notifier).sync();
  messenger.showSnackBar(
    SnackBar(
      content: Text(l10n.addedToFolder(snaps.length, folder?.name ?? '')),
      // A snack bar with an action stays until dismissed unless persist is
      // off; the hint should vanish by itself after a few seconds.
      persist: false,
      duration: const Duration(seconds: 5),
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

/// Plus on a passage card: this passage (page/section) as one block.
Future<void> addPassageToFolder(
  BuildContext context,
  WidgetRef ref,
  String passageId,
) async {
  final lang = ref.read(localeLangProvider);
  final snap = await ref
      .read(trainingRepositoryProvider)
      .snapshotForPassage(passageId, lang: lang);
  if (snap == null || !context.mounted) return;
  final folderId = await pickTargetFolder(context, ref);
  if (folderId == null || !context.mounted) return;
  await _addSnapshots(context, ref, folderId, [snap], passages: true);
}

/// Checklist with every entry checked (each can be unchecked); returns the
/// checked ids in list order, or null when cancelled.
Future<List<String>?> _confirmChecklist(
  BuildContext context, {
  required String title,
  required String hint,
  required List<(String id, String title, String? subtitle)> items,
  required String keyPrefix,
  String Function(int count)? confirmLabel,
}) async {
  final l10n = AppLocalizations.of(context);
  final checked = {for (final t in items) t.$1};
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        key: const Key('chapter-add-dialog'),
        title: Text(title),
        content: SizedBox(
          width: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(hint),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: items.length,
                  itemBuilder: (ctx, i) {
                    final t = items[i];
                    return CheckboxListTile(
                      key: Key('$keyPrefix-${t.$1}'),
                      value: checked.contains(t.$1),
                      onChanged: (v) => setState(
                        () => v == true
                            ? checked.add(t.$1)
                            : checked.remove(t.$1),
                      ),
                      title: Text(t.$2),
                      subtitle: t.$3 == null ? null : Text(t.$3!),
                      dense: true,
                      controlAffinity: ListTileControlAffinity.leading,
                    );
                  },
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
            child: Text(
              (confirmLabel ?? l10n.chapterAddConfirm)(checked.length),
            ),
          ),
        ],
      ),
    ),
  );
  if (ok != true) return null;
  return [
    for (final t in items)
      if (checked.contains(t.$1)) t.$1,
  ];
}

/// Checklist of units (all checked, each uncheckable) -> folder picker ->
/// one block per unit. Units are block references (passage, chapter, page).
Future<void> _addUnits(
  BuildContext context,
  WidgetRef ref, {
  required String title,
  required String hint,
  required List<ChapterPassage> units,
  required String Function(int count) confirmLabel,
  required String keyPrefix,
}) async {
  final lang = ref.read(localeLangProvider);
  final repo = ref.read(trainingRepositoryProvider);
  final ids = await _confirmChecklist(
    context,
    title: title,
    hint: hint,
    confirmLabel: confirmLabel,
    items: [for (final u in units) (u.id, u.label, u.folio)],
    keyPrefix: keyPrefix,
  );
  if (ids == null || !context.mounted) return;
  final folderId = await pickTargetFolder(context, ref);
  if (folderId == null || !context.mounted) return;
  final snaps = <TechniqueSnapshot>[];
  for (final id in ids) {
    final s = await repo.snapshotForRef(id, lang: lang);
    if (s != null) snaps.add(s);
  }
  if (!context.mounted) return;
  await _addSnapshots(context, ref, folderId, snaps, passages: true);
}

void _nothingToAdd(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(AppLocalizations.of(context).trainingAddNone)),
  );
}

/// Plus on a chapter, the one rule for every book: the chapter's techniques
/// as single blocks; without techniques its pages/sections (passages); then
/// its facsimile pages; if there is none of that, the chapter itself as one
/// block. Always after a checklist with everything checked (uncheckable).
Future<void> addChapterToFolder(
  BuildContext context,
  WidgetRef ref, {
  required String chapterId,
  required String chapterTitle,
}) async {
  final l10n = AppLocalizations.of(context);
  final lang = ref.read(localeLangProvider);
  final repo = ref.read(trainingRepositoryProvider);
  // Own chapter: the chapter and its own sub-chapters, one block each.
  final ownUnits = await repo.ownChapterUnitsForChapter(chapterId);
  if (!context.mounted) return;
  if (ownUnits.length == 1) {
    final folderId = await pickTargetFolder(context, ref);
    if (folderId == null || !context.mounted) return;
    final snap = await repo.snapshotForChapter(chapterId, lang: lang);
    if (snap == null || !context.mounted) return;
    await _addSnapshots(context, ref, folderId, [snap], passages: true);
    return;
  }
  if (ownUnits.length > 1) {
    return _addUnits(
      context,
      ref,
      title: l10n.addWorkTitle(chapterTitle),
      hint: l10n.addWorkHint,
      units: ownUnits,
      confirmLabel: l10n.addWorkConfirm,
      keyPrefix: 'own-chapter-unit',
    );
  }
  final techniques = await repo.techniquesForChapter(chapterId, lang: lang);
  if (!context.mounted) return;
  if (techniques.isEmpty) {
    var units = await repo.passagesForChapter(chapterId);
    if (units.isEmpty) {
      units = await repo.facsimilePagesForChapter(chapterId, lang: lang);
    }
    if (!context.mounted) return;
    if (units.isEmpty) {
      // Nothing smaller than the chapter: the chapter is the unit.
      final folderId = await pickTargetFolder(context, ref);
      if (folderId == null || !context.mounted) return;
      final snap = await repo.snapshotForChapter(chapterId, lang: lang);
      if (snap == null || !context.mounted) return;
      await _addSnapshots(context, ref, folderId, [snap], passages: true);
      return;
    }
    await _addUnits(
      context,
      ref,
      title: l10n.chapterAddPassagesTitle(chapterTitle),
      hint: l10n.chapterAddPassagesHint,
      units: units,
      confirmLabel: l10n.chapterAddPassagesConfirm,
      keyPrefix: 'chapter-passage',
    );
    return;
  }
  final ids = await _confirmChecklist(
    context,
    title: l10n.chapterAddTitle(chapterTitle),
    hint: l10n.chapterAddHint,
    items: [for (final t in techniques) (t.id, t.name, t.folio)],
    keyPrefix: 'chapter-technique',
  );
  if (ids == null || !context.mounted) return;
  final folderId = await pickTargetFolder(context, ref);
  if (folderId == null || !context.mounted) return;
  final snaps = <TechniqueSnapshot>[];
  for (final id in ids) {
    final s = await repo.snapshotForTechnique(id, lang: lang);
    if (s != null) snaps.add(s);
  }
  if (!context.mounted) return;
  await _addSnapshots(context, ref, folderId, snaps);
}

/// Plus on a work: its chapters as single blocks (a work without chapters
/// offers its loose passages). [loosePassagesOnly] is for the page list of
/// a work's passages without chapter.
Future<void> addWorkToFolder(
  BuildContext context,
  WidgetRef ref, {
  required String workId,
  required String workTitle,
  bool loosePassagesOnly = false,
}) async {
  final l10n = AppLocalizations.of(context);
  final lang = ref.read(localeLangProvider);
  final repo = ref.read(trainingRepositoryProvider);
  final chapters = loosePassagesOnly
      ? const <ChapterPassage>[]
      : await repo.chapterUnitsForWork(workId, lang: lang);
  if (chapters.isNotEmpty) {
    if (!context.mounted) return;
    return _addUnits(
      context,
      ref,
      title: l10n.addWorkTitle(workTitle),
      hint: l10n.addWorkHint,
      units: chapters,
      confirmLabel: l10n.addWorkConfirm,
      keyPrefix: 'work-chapter',
    );
  }
  final loose = await repo.loosePassagesForWork(workId);
  if (!context.mounted) return;
  if (loose.isEmpty) return _nothingToAdd(context);
  await _addUnits(
    context,
    ref,
    title: l10n.chapterAddPassagesTitle(workTitle),
    hint: l10n.chapterAddPassagesHint,
    units: loose,
    confirmLabel: l10n.chapterAddPassagesConfirm,
    keyPrefix: 'work-passage',
  );
}

/// Plus on a master: the chapters of all his works, each as one block.
Future<void> addMasterToFolder(
  BuildContext context,
  WidgetRef ref, {
  required String masterId,
  required String masterName,
}) async {
  final l10n = AppLocalizations.of(context);
  final lang = ref.read(localeLangProvider);
  final repo = ref.read(trainingRepositoryProvider);
  final units = [
    ...await repo.chapterUnitsForMaster(masterId, lang: lang),
    // Own chapters (own master, or additions under a catalog master).
    ...await repo.ownChapterUnitsForMaster(masterId),
  ];
  if (!context.mounted) return;
  if (units.isEmpty) return _nothingToAdd(context);
  await _addUnits(
    context,
    ref,
    title: l10n.addMasterTitle(masterName),
    hint: l10n.addWorkHint,
    units: units,
    confirmLabel: l10n.addWorkConfirm,
    keyPrefix: 'master-chapter',
  );
}

/// The one "Zum Training hinzufügen" action for the top bar of every detail
/// page that has something to train (technique, chapter, work, master, page
/// list). Same icon, key, tooltip and place everywhere; the page only says
/// what it adds. Always first in the AppBar actions.
class TrainingAddAction extends ConsumerWidget {
  const TrainingAddAction({super.key, required this.onAdd});

  /// Technique page.
  TrainingAddAction.technique({super.key, required String techniqueId})
    : onAdd = ((context, ref) =>
          addTechniqueToFolder(context, ref, techniqueId));

  /// Chapter page.
  TrainingAddAction.chapter({
    super.key,
    required String chapterId,
    required String chapterTitle,
  }) : onAdd = ((context, ref) => addChapterToFolder(
         context,
         ref,
         chapterId: chapterId,
         chapterTitle: chapterTitle,
       ));

  /// Work page, or the page list of a work's loose passages.
  TrainingAddAction.work({
    super.key,
    required String workId,
    required String workTitle,
    bool loosePassagesOnly = false,
  }) : onAdd = ((context, ref) => addWorkToFolder(
         context,
         ref,
         workId: workId,
         workTitle: workTitle,
         loosePassagesOnly: loosePassagesOnly,
       ));

  /// Master page.
  TrainingAddAction.master({
    super.key,
    required String masterId,
    required String masterName,
  }) : onAdd = ((context, ref) => addMasterToFolder(
         context,
         ref,
         masterId: masterId,
         masterName: masterName,
       ));

  final Future<void> Function(BuildContext context, WidgetRef ref) onAdd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      key: const Key('training-add'),
      tooltip: AppLocalizations.of(context).addToFolder,
      icon: const Icon(Icons.add_circle_outline),
      onPressed: () => onAdd(context, ref),
    );
  }
}

/// Plus on a passage card in the chapter reader.
class AddPassageToFolderButton extends ConsumerWidget {
  const AddPassageToFolderButton({super.key, required this.passageId});

  final String passageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      key: Key('add-passage-to-folder-$passageId'),
      tooltip: AppLocalizations.of(context).addPassageToFolder,
      icon: const Icon(Icons.add_circle_outline),
      onPressed: () => addPassageToFolder(context, ref, passageId),
    );
  }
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
