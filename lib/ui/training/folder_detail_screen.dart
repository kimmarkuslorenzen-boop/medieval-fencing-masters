import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart'
    show TechniqueProgress, TrainingFolder;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/training/folder_actions.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';
import 'package:hema_app/ui/training/training_widgets.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:intl/intl.dart';

class FolderDetailScreen extends ConsumerWidget {
  const FolderDetailScreen({super.key, required this.folderId});

  final String folderId;

  Future<bool> _confirm(BuildContext context, String title, String body) async {
    final l10n = AppLocalizations.of(context);
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(title),
            content: Text(body),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                key: const Key('confirm-ok'),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(title),
              ),
            ],
          ),
        ) ??
        false;
  }

  /// Where "back" and a finished delete lead: the parent folder, else the
  /// overview.
  static String _upTarget(TrainingFolder f) =>
      f.parentId == null ? '/training' : '/training/folders/${f.parentId}';

  void _sync(WidgetRef ref) =>
      ref.read(trainingSyncControllerProvider.notifier).sync();

  Future<void> _menu(
    BuildContext context,
    WidgetRef ref,
    FolderDetail d,
    String action,
  ) async {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(trainingRepositoryProvider);
    final router = GoRouter.of(context);
    switch (action) {
      case 'free':
        final id = await repo.addFreeBlock(folderId);
        _sync(ref);
        router.go('/training/folders/$folderId/blocks/$id');
      case 'sort-name' || 'sort-master':
        final ok = await _confirm(context, l10n.sortOnce, l10n.sortConfirm);
        if (!ok) return;
        await repo.sortBlocksOnce(
          folderId,
          action == 'sort-name' ? BlockSort.name : BlockSort.master,
        );
        _sync(ref);
      case 'sub':
        final id = await newSubfolderFlow(context, ref, folderId);
        if (id != null) router.go('/training/folders/$id');
      case 'move':
        await moveFolderFlow(context, ref, d.folder);
      case 'rename':
        await renameFolderFlow(context, ref, d.folder);
      case 'delete':
        if (await deleteFolderFlow(context, ref, d.folder)) {
          router.go(_upTarget(d.folder));
        }
    }
  }

  Future<void> _adopt(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final f = await ref.read(trainingRepositoryProvider).adoptFolder(folderId);
    _sync(ref);
    messenger.showSnackBar(SnackBar(content: Text(l10n.folderAdopted(f.name))));
    router.go('/training/folders/${f.id}');
  }

  Future<void> _startSession(BuildContext context, WidgetRef ref) async {
    final router = GoRouter.of(context);
    final id = await ref
        .read(trainingRepositoryProvider)
        .startSession(folderId);
    ref.invalidate(trainingSessionsProvider);
    _sync(ref);
    router.go('/training/sessions/$id');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(trainingFolderProvider(folderId));
    final progress = ref.watch(techniqueProgressProvider).asData?.value ?? {};
    final selection = ref.watch(exportSelectionProvider);
    return detail.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: EmptyState(message: e.toString())),
      data: (d) {
        if (d == null) {
          return Scaffold(
            appBar: AppBar(),
            body: EmptyState(message: l10n.foldersEmpty),
          );
        }
        final imported = d.isImported;
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(
              key: const Key('folder-back'),
              onPressed: () => context.go(_upTarget(d.folder)),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (d.pathLabel.contains(' › '))
                  Text(
                    d.pathLabel.substring(0, d.pathLabel.lastIndexOf(' › ')),
                    key: const Key('folder-parent-path'),
                    style: Theme.of(context).textTheme.labelSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                Text(d.folder.name, overflow: TextOverflow.ellipsis),
              ],
            ),
            actions: [
              IconButton(
                key: const Key('folder-share'),
                tooltip: l10n.shareThis,
                icon: const Icon(Icons.ios_share),
                onPressed: () => exportTraining(
                  context,
                  ref,
                  TrainingSelection(folderIds: {folderId}),
                ),
              ),
              IconButton(
                key: const Key('folder-select'),
                tooltip: l10n.selectMode,
                isSelected: selection.active,
                icon: const Icon(Icons.checklist_outlined),
                onPressed: () {
                  final c = ref.read(exportSelectionProvider.notifier);
                  selection.active ? c.clear() : c.start();
                },
              ),
              IconButton(
                key: const Key('folder-rename'),
                tooltip: l10n.folderRename,
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _menu(context, ref, d, 'rename'),
              ),
              IconButton(
                key: const Key('folder-delete'),
                tooltip: l10n.folderDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _menu(context, ref, d, 'delete'),
              ),
              if (!imported)
                PopupMenuButton<String>(
                  key: const Key('folder-menu'),
                  onSelected: (a) => _menu(context, ref, d, a),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'free',
                      key: const Key('menu-free-block'),
                      child: Text(l10n.blockFreeAdd),
                    ),
                    PopupMenuItem(
                      value: 'sort-name',
                      key: const Key('menu-sort-name'),
                      child: Text('${l10n.sortOnce}: ${l10n.sortByName}'),
                    ),
                    PopupMenuItem(
                      value: 'sort-master',
                      key: const Key('menu-sort-master'),
                      child: Text('${l10n.sortOnce}: ${l10n.sortByMaster}'),
                    ),
                    PopupMenuItem(
                      value: 'sub',
                      key: const Key('menu-new-subfolder'),
                      child: Text(l10n.folderNewSub),
                    ),
                    PopupMenuItem(
                      value: 'move',
                      key: const Key('menu-move-folder'),
                      child: Text(l10n.folderMove),
                    ),
                    PopupMenuItem(
                      value: 'rename',
                      key: const Key('menu-rename-folder'),
                      child: Text(l10n.folderRename),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      key: const Key('menu-delete-folder'),
                      child: Text(l10n.folderDelete),
                    ),
                  ],
                ),
            ],
          ),
          bottomNavigationBar: const ExportSelectionBar(),
          floatingActionButton: selection.active || d.blocks.isEmpty
              ? null
              : FloatingActionButton.extended(
                  key: const Key('session-start'),
                  onPressed: () => _startSession(context, ref),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(l10n.sessionStart),
                ),
          body: Column(
            children: [
              if (imported)
                _ImportedBanner(
                  folder: d.folder,
                  onAdopt: () => _adopt(context, ref),
                ),
              Expanded(
                child:
                    d.blocks.isEmpty && d.subfolders.isEmpty && d.nested.isEmpty
                    ? EmptyState(
                        message: l10n.folderEmptyBlocks,
                        icon: Icons.inventory_2_outlined,
                      )
                    : _BlockList(
                        detail: d,
                        progress: progress,
                        selection: selection,
                        readOnly: imported || selection.active,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ImportedBanner extends StatelessWidget {
  const _ImportedBanner({required this.folder, required this.onAdopt});

  final TrainingFolder folder;
  final VoidCallback onAdopt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final date = folder.importedAt == null
        ? ''
        : DateFormat.yMMMd(l10n.localeName)
              .format(folder.importedAt!.toLocal());
    return Container(
      key: const Key('imported-banner'),
      width: double.infinity,
      color: scheme.tertiaryContainer,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const ImportedBadge(),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.folderImportedFrom(folder.importedFrom ?? '?', date),
                  style: TextStyle(color: scheme.onTertiaryContainer),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.folderImportedReadOnly,
            style: TextStyle(color: scheme.onTertiaryContainer),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              key: const Key('folder-adopt'),
              onPressed: onAdopt,
              icon: const Icon(Icons.library_add_outlined),
              label: Text(l10n.folderAdopt),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlockList extends ConsumerWidget {
  const _BlockList({
    required this.detail,
    required this.progress,
    required this.selection,
    required this.readOnly,
  });

  final FolderDetail detail;
  final Map<String, TechniqueProgress> progress;
  final ExportSelectionState selection;
  final bool readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folderId = detail.folder.id;
    Widget tile(int i, BlockWithImages b) => _BlockTile(
      key: ValueKey(b.block.id),
      index: i,
      block: b,
      progress: b.block.techniqueId == null
          ? null
          : progress[b.block.techniqueId],
      selecting: selection.active,
      selected: selection.selection.blockIds.contains(b.block.id),
      reorderable: !readOnly,
      isLast: i == detail.blocks.length - 1,
      onMoveBy: (delta) async {
        await ref
            .read(trainingRepositoryProvider)
            .moveBlockBy(b.block.id, delta);
        ref.read(trainingSyncControllerProvider.notifier).sync();
      },
      onMoveToFolder: () => moveBlockFlow(context, ref, b.block.id, folderId),
      onTap: selection.active
          ? () => ref
                .read(exportSelectionProvider.notifier)
                .toggle(blockId: b.block.id)
          : () =>
                context.go('/training/folders/$folderId/blocks/${b.block.id}'),
    );
    final header = _SubfolderSection(detail: detail, readOnly: readOnly);
    final footer = _NestedSection(detail: detail, selection: selection);
    if (readOnly) {
      return ListView(
        key: const Key('block-list'),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
        children: [
          header,
          for (final (i, b) in detail.blocks.indexed) tile(i, b),
          footer,
        ],
      );
    }
    return ReorderableListView(
      key: const Key('block-list'),
      buildDefaultDragHandles: false,
      header: header,
      footer: footer,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
      onReorderItem: (oldIndex, newIndex) async {
        final ids = [for (final b in detail.blocks) b.block.id];
        ids.insert(newIndex, ids.removeAt(oldIndex));
        await ref.read(trainingRepositoryProvider).reorderBlocks(folderId, ids);
        ref.read(trainingSyncControllerProvider.notifier).sync();
      },
      children: [for (final (i, b) in detail.blocks.indexed) tile(i, b)],
    );
  }
}

class _BlockTile extends StatelessWidget {
  const _BlockTile({
    super.key,
    required this.index,
    required this.block,
    required this.progress,
    required this.selecting,
    required this.selected,
    required this.reorderable,
    required this.onTap,
    this.isLast = false,
    this.onMoveBy,
    this.onMoveToFolder,
  });

  final bool isLast;
  final void Function(int delta)? onMoveBy;
  final VoidCallback? onMoveToFolder;

  final int index;
  final BlockWithImages block;
  final TechniqueProgress? progress;
  final bool selecting;
  final bool selected;
  final bool reorderable;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final note = block.block.note?.trim();
    final p = progress;
    final card = Card(
      key: reorderable ? null : Key('block-${block.block.id}'),
      color: block.isPlaceholder
          ? theme.colorScheme.errorContainer.withValues(alpha: 0.35)
          : null,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 10, 4, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (selecting)
                Checkbox(value: selected, onChanged: (_) => onTap())
              else
                SizedBox(
                  width: 32,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      '${index + 1}.',
                      style: theme.textTheme.titleSmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          block.isFree
                              ? Icons.sticky_note_2_outlined
                              : block.isPlaceholder
                              ? Icons.help_outline
                              : block.isPassage
                              ? Icons.auto_stories_outlined
                              : Icons.sports_martial_arts_outlined,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            blockTitle(l10n, block),
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    BlockAttributionLine(block: block),
                    if (note != null && note.isNotEmpty && !block.isFree)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          note,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    if (p != null && p.timesTrained > 0)
                      Text(
                        l10n.sessionProgressLine(
                          p.timesTrained,
                          p.lastTrainedAt == null
                              ? '–'
                              : DateFormat.yMMMd(l10n.localeName)
                                    .format(p.lastTrainedAt!.toLocal()),
                        ),
                        style: theme.textTheme.bodySmall,
                      ),
                    if (block.images.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(
                          children: [
                            for (final img in block.images.take(3))
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.memory(
                                    img.bytes,
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            const Icon(Icons.lock_outline, size: 14),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (reorderable && !selecting)
                PopupMenuButton<String>(
                  key: Key('block-menu-${block.block.id}'),
                  padding: EdgeInsets.zero,
                  tooltip: MaterialLocalizations.of(context).showMenuTooltip,
                  onSelected: (a) {
                    switch (a) {
                      case 'up':
                        onMoveBy?.call(-1);
                      case 'down':
                        onMoveBy?.call(1);
                      case 'move':
                        onMoveToFolder?.call();
                    }
                  },
                  itemBuilder: (_) => [
                    if (index > 0)
                      PopupMenuItem(
                        value: 'up',
                        key: Key('block-up-${block.block.id}'),
                        child: Text(l10n.blockMoveUp),
                      ),
                    if (!isLast)
                      PopupMenuItem(
                        value: 'down',
                        key: Key('block-down-${block.block.id}'),
                        child: Text(l10n.blockMoveDown),
                      ),
                    PopupMenuItem(
                      value: 'move',
                      key: Key('block-move-${block.block.id}'),
                      child: Text(l10n.blockMoveToFolder),
                    ),
                  ],
                ),
              if (reorderable)
                ReorderableDragStartListener(
                  index: index,
                  child: Tooltip(
                    message: l10n.blockMove,
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.drag_handle),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (!reorderable) return card;
    // Press and hold anywhere on the block also starts the drag.
    return ReorderableDelayedDragStartListener(
      key: Key('block-${block.block.id}'),
      index: index,
      child: card,
    );
  }
}

/// Subfolders of the shown folder (above its own blocks).
class _SubfolderSection extends ConsumerWidget {
  const _SubfolderSection({required this.detail, required this.readOnly});

  final FolderDetail detail;
  final bool readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final subs = detail.subfolders;
    if (subs.isEmpty && detail.blocks.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const Key('subfolder-section'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (subs.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
            child: Text(
              l10n.folderSubfolders,
              style: theme.textTheme.titleSmall,
            ),
          ),
          for (final f in subs)
            Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                key: Key('subfolder-${f.folder.id}'),
                leading: Icon(
                  f.isImported
                      ? Icons.folder_shared_outlined
                      : Icons.folder_outlined,
                ),
                title: Text(f.folder.name),
                subtitle: Text(
                  f.subfolderCount == 0
                      ? l10n.folderBlockCount(f.blockCount)
                      : '${l10n.folderCountTotal(f.blockCount, f.totalBlockCount)}'
                            ' · ${l10n.folderSubfolderCount(f.subfolderCount)}',
                ),
                trailing: FolderMenuButton(folder: f.folder),
                onTap: () => context.go('/training/folders/${f.folder.id}'),
              ),
            ),
        ],
        if (!detail.isImported)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const Key('subfolder-new'),
              onPressed: () async {
                final router = GoRouter.of(context);
                final id = await newSubfolderFlow(
                  context,
                  ref,
                  detail.folder.id,
                );
                if (id != null) router.go('/training/folders/$id');
              },
              icon: const Icon(Icons.create_new_folder_outlined),
              label: Text(l10n.folderNewSub),
            ),
          ),
        if (detail.blocks.isEmpty && !readOnly)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
            child: Text(
              l10n.folderEmptyBlocks,
              style: theme.textTheme.bodyMedium,
            ),
          )
        else if (subs.isNotEmpty && detail.blocks.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 6),
            child: Text(
              l10n.folderBlocksHere,
              style: theme.textTheme.titleSmall,
            ),
          )
        else if (detail.blocks.length > 1 && !readOnly)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
            child: Text(
              l10n.blockReorderHint,
              style: theme.textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}

/// "Aus Unterordnern": blocks of all descendants, grouped by subfolder.
class _NestedSection extends ConsumerWidget {
  const _NestedSection({required this.detail, required this.selection});

  final FolderDetail detail;
  final ExportSelectionState selection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    if (detail.nested.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const Key('nested-section'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const Divider(),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
          child: Text(
            l10n.folderFromSubfolders,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        for (final g in detail.nested) ...[
          FolderGroupHeader(
            key: Key('nested-group-${g.folder.id}'),
            path: g.path,
            count: g.blocks.length,
            onTap: () => context.go('/training/folders/${g.folder.id}'),
          ),
          for (final b in g.blocks)
            BlockSummaryTile(
              key: Key('nested-block-${b.block.id}'),
              block: b,
              selecting: selection.active,
              selected: selection.selection.blockIds.contains(b.block.id),
              onTap: selection.active
                  ? () => ref
                        .read(exportSelectionProvider.notifier)
                        .toggle(blockId: b.block.id)
                  : () => context.go(
                      '/training/folders/${g.folder.id}/blocks/${b.block.id}',
                    ),
            ),
        ],
      ],
    );
  }
}
