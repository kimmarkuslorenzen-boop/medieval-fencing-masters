import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/about/about_screen.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/training/folder_actions.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';
import 'package:hema_app/ui/training/training_widgets.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:intl/intl.dart';

/// Training tab: the folder list (own + imported views), import entry,
/// mixed export selection and the recent sessions.
class TrainingListScreen extends ConsumerStatefulWidget {
  const TrainingListScreen({super.key});

  @override
  ConsumerState<TrainingListScreen> createState() => _TrainingListScreenState();
}

enum _OverviewView { folders, allBlocks }

/// Folders in tree order (parents first, children indented by depth).
List<(FolderSummary, int)> folderTreeRows(List<FolderSummary> items) {
  final ids = {for (final f in items) f.folder.id};
  final children = <String?, List<FolderSummary>>{};
  for (final f in items) {
    final p = f.parentId != null && ids.contains(f.parentId)
        ? f.parentId
        : null;
    (children[p] ??= []).add(f);
  }
  final out = <(FolderSummary, int)>[];
  final seen = <String>{};
  void walk(String? parent, int depth) {
    for (final f in children[parent] ?? const <FolderSummary>[]) {
      if (!seen.add(f.folder.id)) continue;
      out.add((f, depth));
      walk(f.folder.id, depth + 1);
    }
  }

  walk(null, 0);
  return out;
}

class _TrainingListScreenState extends ConsumerState<TrainingListScreen> {
  _OverviewView _view = _OverviewView.folders;

  Future<void> _newFolder(BuildContext context) async {
    final name = await askFolderName(context);
    if (name == null) return;
    final repo = ref.read(trainingRepositoryProvider);
    await repo.createFolder(await repo.uniqueFolderName(name));
    ref.read(trainingSyncControllerProvider.notifier).sync();
    // Stay in the overview: the new folder shows up in the list.
  }

  /// "Alle Blöcke": every block of every folder, grouped by folder path.
  List<Widget> _allBlocks(
    BuildContext context,
    WidgetRef ref,
    ExportSelectionState selection,
  ) {
    final l10n = AppLocalizations.of(context);
    final groups = ref.watch(trainingAllBlocksProvider);
    return groups.when(
      loading: () => const [Center(child: CircularProgressIndicator())],
      error: (e, _) => [Text(e.toString())],
      data: (list) {
        if (list.isEmpty) {
          return [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(l10n.foldersAllEmpty),
            ),
          ];
        }
        return [
          for (final g in list) ...[
            FolderGroupHeader(
              key: Key('group-${g.folder.id}'),
              path: g.path,
              count: g.blocks.length,
              onTap: () => context.go('/training/folders/${g.folder.id}'),
            ),
            for (final (i, b) in g.blocks.indexed)
              BlockSummaryTile(
                key: Key('all-block-${b.block.id}'),
                block: b,
                trailing:
                    selection.active || g.folder.origin == FolderOrigin.imported
                    ? null
                    : BlockMenuButton(
                        blockId: b.block.id,
                        folderId: g.folder.id,
                        name: blockTitle(l10n, b),
                        index: i,
                        count: g.blocks.length,
                      ),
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
        ];
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final folders = ref.watch(trainingFoldersProvider);
    final sessions = ref.watch(trainingSessionsProvider).asData?.value;
    final selection = ref.watch(exportSelectionProvider);
    final dateFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foldersTitle),
        actions: [
          const SearchButton(),
          const AccountButton(),
          const AboutButton(),
          ScreenMenuButton(
            extra: [
              AppMenuAction(
                key: const Key('training-import'),
                icon: Icons.file_download_outlined,
                label: l10n.trainingImport,
                onTap: () => pickAndImportFile(context, ref),
              ),
              AppMenuAction(
                key: const Key('training-select'),
                icon: selection.active
                    ? Icons.check_box_outlined
                    : Icons.checklist_outlined,
                label: l10n.selectMode,
                onTap: () {
                  final c = ref.read(exportSelectionProvider.notifier);
                  selection.active ? c.clear() : c.start();
                },
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: const ExportSelectionBar(),
      floatingActionButton: selection.active
          ? null
          : FloatingActionButton.extended(
              key: const Key('folder-new'),
              onPressed: () => _newFolder(context),
              icon: const Icon(Icons.create_new_folder_outlined),
              label: Text(l10n.folderNew),
            ),
      body: folders.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (items) {
          final recent = (sessions ?? const [])
              .where((s) => s.folderId != null)
              .take(5)
              .toList();
          if (items.isEmpty && recent.isEmpty) {
            return EmptyState(
              message: l10n.foldersEmpty,
              icon: Icons.folder_open_outlined,
            );
          }
          return ListView(
            key: const Key('folder-list'),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(l10n.foldersEmpty),
                ),
              if (items.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SegmentedButton<_OverviewView>(
                    key: const Key('overview-view'),
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: _OverviewView.folders,
                        icon: const Icon(Icons.folder_outlined),
                        label: Text(l10n.foldersViewFolders),
                      ),
                      ButtonSegment(
                        value: _OverviewView.allBlocks,
                        icon: const Icon(Icons.view_list_outlined),
                        label: Text(l10n.foldersViewAll),
                      ),
                    ],
                    selected: {_view},
                    onSelectionChanged: (v) => setState(() => _view = v.first),
                  ),
                ),
              if (_view == _OverviewView.allBlocks && items.isNotEmpty)
                ..._allBlocks(context, ref, selection),
              if (_view == _OverviewView.folders)
                for (final (f, depth) in folderTreeRows(items))
                  Padding(
                    padding: EdgeInsets.only(bottom: 8, left: 20.0 * depth),
                    child: Card(
                      child: ListTile(
                        key: Key('folder-${f.folder.id}'),
                        leading: selection.active
                            ? Checkbox(
                                value: selection.selection.folderIds.contains(
                                  f.folder.id,
                                ),
                                onChanged: (_) => ref
                                    .read(exportSelectionProvider.notifier)
                                    .toggle(folderId: f.folder.id),
                              )
                            : Icon(
                                f.isImported
                                    ? Icons.folder_shared_outlined
                                    : Icons.folder_outlined,
                              ),
                        title: Text(f.folder.name),
                        subtitle: Wrap(
                          spacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              f.subfolderCount == 0
                                  ? l10n.folderBlockCount(f.blockCount)
                                  : l10n.folderCountTotal(
                                      f.blockCount,
                                      f.totalBlockCount,
                                    ),
                            ),
                            if (f.subfolderCount > 0)
                              Text(l10n.folderSubfolderCount(f.subfolderCount)),
                            if (f.isImported) const ImportedBadge(),
                          ],
                        ),
                        trailing: selection.active
                            ? null
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    key: Key('folder-share-${f.folder.id}'),
                                    tooltip: l10n.shareThis,
                                    icon: const Icon(Icons.ios_share),
                                    onPressed: () => exportTraining(
                                      context,
                                      ref,
                                      TrainingSelection(
                                        folderIds: {f.folder.id},
                                      ),
                                    ),
                                  ),
                                  FolderMenuButton(folder: f.folder),
                                ],
                              ),
                        onTap: selection.active
                            ? () => ref
                                  .read(exportSelectionProvider.notifier)
                                  .toggle(folderId: f.folder.id)
                            : () => context.go(
                                '/training/folders/${f.folder.id}',
                              ),
                      ),
                    ),
                  ),
              if (recent.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.recentSessions,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final s in recent)
                  ListTile(
                    key: Key('session-${s.id}'),
                    leading: Icon(
                      s.endedAt == null
                          ? Icons.play_circle_outline
                          : Icons.check_circle_outline,
                    ),
                    title: Text(s.title),
                    subtitle: Text(dateFmt.format(s.startedAt.toLocal())),
                    onTap: () => context.go('/training/sessions/${s.id}'),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
