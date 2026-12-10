import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/local/database.dart' show TrainingFolder;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/training/entry_menu.dart';

/// Result of [pickFolderTarget]: [folderId] null = top level.
typedef FolderPick = ({String? folderId});

/// Bottom sheet with own folders (full paths). [exclude] hides folders (a
/// moved folder and everything below it). [allowTop] adds "Oberste Ebene".
/// Null = cancelled or nothing to pick.
Future<FolderPick?> pickFolderTarget(
  BuildContext context,
  WidgetRef ref, {
  required String title,
  Set<String> exclude = const {},
  bool allowTop = false,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  final folders =
      (await repo.listFolders())
          .where((f) => !f.isImported && !exclude.contains(f.folder.id))
          .toList()
        ..sort((a, b) => a.path.toLowerCase().compareTo(b.path.toLowerCase()));
  if (!context.mounted) return null;
  if (folders.isEmpty && !allowTop) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.folderNoTarget)));
    return null;
  }
  return showModalBottomSheet<FolderPick>(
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
          key: const Key('folder-target-picker'),
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(title, style: Theme.of(ctx).textTheme.titleLarge),
            ),
            if (allowTop)
              ListTile(
                key: const Key('target-top'),
                leading: const Icon(Icons.home_outlined),
                title: Text(l10n.folderMoveTop),
                onTap: () => Navigator.pop(ctx, (folderId: null)),
              ),
            for (final f in folders)
              ListTile(
                key: Key('target-folder-${f.folder.id}'),
                leading: const Icon(Icons.folder_outlined),
                title: Text(f.path),
                subtitle: Text(l10n.folderBlockCount(f.blockCount)),
                onTap: () => Navigator.pop(ctx, (folderId: f.folder.id)),
              ),
          ],
        ),
      ),
    ),
  );
}

void _sync(WidgetRef ref) =>
    ref.read(trainingSyncControllerProvider.notifier).sync();

/// "Umbenennen": name dialog, then saved (a collision among the siblings
/// gets a visible " (2)" suffix). Returns true when renamed.
Future<bool> renameFolderFlow(
  BuildContext context,
  WidgetRef ref,
  TrainingFolder folder,
) async {
  final l10n = AppLocalizations.of(context);
  final name = await askFolderName(
    context,
    initial: folder.name,
    title: l10n.folderRenameTitle,
  );
  if (name == null || name == folder.name) return false;
  final repo = ref.read(trainingRepositoryProvider);
  await repo.renameFolder(
    folder.id,
    await repo.uniqueFolderName(
      name,
      parentId: folder.parentId,
      exceptId: folder.id,
    ),
  );
  _sync(ref);
  return true;
}

/// "Neuer Unterordner": returns the new folder id or null.
Future<String?> newSubfolderFlow(
  BuildContext context,
  WidgetRef ref,
  String parentId,
) async {
  final l10n = AppLocalizations.of(context);
  final name = await askFolderName(context, title: l10n.folderNewSub);
  if (name == null) return null;
  final repo = ref.read(trainingRepositoryProvider);
  final f = await repo.createFolder(
    await repo.uniqueFolderName(name, parentId: parentId),
    parentId: parentId,
  );
  _sync(ref);
  return f.id;
}

/// "Ordner verschieben …": pick a new parent (or top level).
Future<bool> moveFolderFlow(
  BuildContext context,
  WidgetRef ref,
  TrainingFolder folder,
) async {
  final l10n = AppLocalizations.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  final exclude = {folder.id, ...await repo.descendantFolderIds(folder.id)};
  if (!context.mounted) return false;
  final pick = await pickFolderTarget(
    context,
    ref,
    title: l10n.folderMoveTitle,
    exclude: exclude,
    allowTop: true,
  );
  if (pick == null) return false;
  await repo.moveFolder(folder.id, pick.folderId);
  _sync(ref);
  if (context.mounted) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.folderMovedDone)));
  }
  return true;
}

enum _DeleteChoice { all, move }

/// Delete with confirmation. An empty folder gets the plain confirm; a
/// folder with content offers "Alles löschen" or "Inhalt verschieben".
/// Returns true when the folder is gone.
Future<bool> deleteFolderFlow(
  BuildContext context,
  WidgetRef ref,
  TrainingFolder folder,
) async {
  final l10n = AppLocalizations.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  final info = await repo.deleteInfo(folder.id);
  if (!context.mounted) return false;
  final messenger = ScaffoldMessenger.of(context);

  if (info.isEmpty) {
    final ok =
        await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            key: const Key('folder-delete-dialog'),
            title: Text(l10n.folderDelete),
            content: Text(l10n.folderDeleteConfirm(folder.name)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                key: const Key('confirm-ok'),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.folderDelete),
              ),
            ],
          ),
        ) ??
        false;
    if (!ok) return false;
    await repo.deleteFolder(folder.id);
    _sync(ref);
    messenger.showSnackBar(SnackBar(content: Text(l10n.folderDeletedDone)));
    return true;
  }

  final parent = info.parentId == null
      ? null
      : await repo.getFolder(info.parentId!);
  if (!context.mounted) return false;
  final String moveLabel;
  if (parent != null) {
    moveLabel = l10n.folderDeleteMoveToParent(parent.name);
  } else if (info.blocks > 0) {
    moveLabel = l10n.folderDeleteMoveTo;
  } else {
    moveLabel = l10n.folderDeleteMoveUp;
  }
  final scheme = Theme.of(context).colorScheme;
  final choice = await showDialog<_DeleteChoice>(
    context: context,
    builder: (ctx) => AlertDialog(
      key: const Key('folder-delete-dialog'),
      title: Text(l10n.folderDelete),
      content: Text(
        info.subfolders == 0
            ? l10n.folderDeleteNonEmptyFlat(folder.name, info.blocks)
            : l10n.folderDeleteNonEmpty(
                folder.name,
                info.blocks,
                info.subfolders,
                info.totalBlocks,
              ),
      ),
      actionsOverflowDirection: VerticalDirection.down,
      actions: [
        TextButton(
          key: const Key('folder-delete-cancel'),
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.cancel),
        ),
        OutlinedButton(
          key: const Key('folder-delete-move'),
          onPressed: () => Navigator.pop(ctx, _DeleteChoice.move),
          child: Text(moveLabel),
        ),
        FilledButton(
          key: const Key('folder-delete-all'),
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: () => Navigator.pop(ctx, _DeleteChoice.all),
          child: Text(l10n.folderDeleteAll),
        ),
      ],
    ),
  );
  if (choice == null || !context.mounted) return false;

  if (choice == _DeleteChoice.all) {
    await repo.deleteFolder(folder.id);
    _sync(ref);
    messenger.showSnackBar(SnackBar(content: Text(l10n.folderDeletedDone)));
    return true;
  }
  String? target = parent?.id;
  if (target == null && info.blocks > 0) {
    final exclude = {folder.id, ...await repo.descendantFolderIds(folder.id)};
    if (!context.mounted) return false;
    final pick = await pickFolderTarget(
      context,
      ref,
      title: l10n.folderDeleteTargetTitle,
      exclude: exclude,
    );
    if (pick?.folderId == null) return false;
    target = pick!.folderId;
  }
  await repo.deleteFolderKeepContents(folder.id, targetFolderId: target);
  _sync(ref);
  messenger.showSnackBar(SnackBar(content: Text(l10n.folderDeletedMoved)));
  return true;
}

/// Block -> another own folder (picker), with a confirmation snackbar.
Future<void> moveBlockFlow(
  BuildContext context,
  WidgetRef ref,
  String blockId,
  String currentFolderId,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final pick = await pickFolderTarget(
    context,
    ref,
    title: l10n.blockMoveTitle,
    exclude: {currentFolderId},
  );
  if (pick?.folderId == null) return;
  final repo = ref.read(trainingRepositoryProvider);
  await repo.moveBlock(blockId, pick!.folderId!);
  _sync(ref);
  final f = await repo.getFolder(pick.folderId!);
  messenger.showSnackBar(
    SnackBar(content: Text(l10n.blockMovedTo(f?.name ?? ''))),
  );
}

/// "Umbenennen" of a block: the displayed name (source and licence stay).
Future<bool> renameBlockFlow(
  BuildContext context,
  WidgetRef ref,
  String blockId,
  String currentName,
) async {
  final l10n = AppLocalizations.of(context);
  final name = await askFolderName(
    context,
    initial: currentName,
    title: l10n.blockRenameTitle,
  );
  if (name == null || name == currentName) return false;
  await ref.read(trainingRepositoryProvider).renameBlock(blockId, name);
  _sync(ref);
  return true;
}

/// Delete a technique/block after a confirmation. True when deleted.
Future<bool> deleteBlockFlow(
  BuildContext context,
  WidgetRef ref,
  String blockId,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final ok =
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          key: const Key('block-delete-dialog'),
          title: Text(l10n.blockDelete),
          content: Text(l10n.blockDeleteConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              key: const Key('confirm-ok'),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.blockDelete),
            ),
          ],
        ),
      ) ??
      false;
  if (!ok) return false;
  await ref.read(trainingRepositoryProvider).deleteBlock(blockId);
  _sync(ref);
  messenger.showSnackBar(SnackBar(content: Text(l10n.blockDeleted)));
  return true;
}

/// ⋮ menu of a block (technique, passage, chapter, free block): the same
/// entry menu as for folders. [index]/[count] are its place in its folder.
class BlockMenuButton extends ConsumerWidget {
  const BlockMenuButton({
    super.key,
    required this.blockId,
    required this.folderId,
    required this.name,
    required this.index,
    required this.count,
    this.onDeleted,
  });

  final VoidCallback? onDeleted;
  final String blockId;
  final String folderId;
  final String name;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return EntryMenuButton(
      kind: 'block',
      id: blockId,
      canMoveUp: index > 0,
      canMoveDown: index < count - 1,
      onAction: (a) async {
        final repo = ref.read(trainingRepositoryProvider);
        switch (a) {
          case EntryAction.rename:
            await renameBlockFlow(context, ref, blockId, name);
          case EntryAction.delete:
            if (await deleteBlockFlow(context, ref, blockId)) onDeleted?.call();
          case EntryAction.up:
            await repo.moveBlockBy(blockId, -1);
            _sync(ref);
          case EntryAction.down:
            await repo.moveBlockBy(blockId, 1);
            _sync(ref);
          case EntryAction.move:
            await moveBlockFlow(context, ref, blockId, folderId);
          case EntryAction.freeBlock ||
              EntryAction.sortName ||
              EntryAction.sortMaster ||
              EntryAction.newSubfolder:
            break;
        }
      },
    );
  }
}

/// ⋮ menu of one folder (overview rows, subfolder rows): the same entry menu
/// as for blocks. Up/down order the folder among its siblings; "verschieben"
/// changes the parent (never into itself or below itself).
/// [onDeleted] runs after a delete (e.g. leave the screen).
class FolderMenuButton extends ConsumerWidget {
  const FolderMenuButton({
    super.key,
    required this.folder,
    this.onDeleted,
    this.onRenamed,
    this.extras = const [],
    this.onExtra,
  });

  final TrainingFolder folder;
  final VoidCallback? onDeleted;
  final VoidCallback? onRenamed;

  /// Extra items for a folder's own top-bar menu, and their handler.
  final List<EntryExtra> extras;
  final void Function(EntryAction action)? onExtra;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = folder.id;
    final all = ref.watch(trainingFoldersProvider).asData?.value ?? const [];
    final ids = {for (final f in all) f.folder.id};
    String? parentKey(String? p) => p != null && ids.contains(p) ? p : null;
    final key = parentKey(folder.parentId);
    final sibs = [
      for (final f in all)
        if (parentKey(f.parentId) == key) f.folder.id,
    ];
    final i = sibs.indexOf(id);
    final own = folder.origin != FolderOrigin.imported;
    return EntryMenuButton(
      kind: 'folder',
      id: id,
      canMoveUp: i > 0,
      canMoveDown: i >= 0 && i < sibs.length - 1,
      canMove: own,
      extras: extras,
      onAction: (a) async {
        final repo = ref.read(trainingRepositoryProvider);
        switch (a) {
          case EntryAction.rename:
            if (await renameFolderFlow(context, ref, folder)) onRenamed?.call();
          case EntryAction.delete:
            if (await deleteFolderFlow(context, ref, folder)) onDeleted?.call();
          case EntryAction.up:
            await repo.moveFolderBy(id, -1);
          case EntryAction.down:
            await repo.moveFolderBy(id, 1);
          case EntryAction.move:
            await moveFolderFlow(context, ref, folder);
          case EntryAction.freeBlock ||
              EntryAction.sortName ||
              EntryAction.sortMaster ||
              EntryAction.newSubfolder:
            onExtra?.call(a);
        }
      },
    );
  }
}
