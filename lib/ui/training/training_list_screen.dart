import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';
import 'package:hema_app/ui/training/training_widgets.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:intl/intl.dart';

/// Training tab: the folder list (own + imported views), import entry,
/// mixed export selection and the recent sessions.
class TrainingListScreen extends ConsumerWidget {
  const TrainingListScreen({super.key});

  Future<void> _newFolder(BuildContext context, WidgetRef ref) async {
    final router = GoRouter.of(context);
    final name = await askFolderName(context);
    if (name == null) return;
    final repo = ref.read(trainingRepositoryProvider);
    final f = await repo.createFolder(await repo.uniqueFolderName(name));
    ref.read(trainingSyncControllerProvider.notifier).sync();
    router.go('/training/folders/${f.id}');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final folders = ref.watch(trainingFoldersProvider);
    final sessions = ref.watch(trainingSessionsProvider).asData?.value;
    final selection = ref.watch(exportSelectionProvider);
    final dateFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foldersTitle),
        actions: [
          IconButton(
            key: const Key('training-import'),
            tooltip: l10n.trainingImport,
            icon: const Icon(Icons.file_download_outlined),
            onPressed: () => pickAndImportFile(context, ref),
          ),
          IconButton(
            key: const Key('training-select'),
            tooltip: l10n.selectMode,
            isSelected: selection.active,
            icon: const Icon(Icons.checklist_outlined),
            onPressed: () {
              final c = ref.read(exportSelectionProvider.notifier);
              selection.active ? c.clear() : c.start();
            },
          ),
          const LocaleToggleButton(),
          const SearchButton(),
          const AccountButton(),
        ],
      ),
      bottomNavigationBar: const ExportSelectionBar(),
      floatingActionButton: selection.active
          ? null
          : FloatingActionButton.extended(
              key: const Key('folder-new'),
              onPressed: () => _newFolder(context, ref),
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
              for (final f in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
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
                          Text(l10n.folderBlockCount(f.blockCount)),
                          if (f.isImported) const ImportedBadge(),
                        ],
                      ),
                      trailing: selection.active
                          ? null
                          : IconButton(
                              key: Key('folder-share-${f.folder.id}'),
                              tooltip: l10n.shareThis,
                              icon: const Icon(Icons.ios_share),
                              onPressed: () => exportTraining(
                                context,
                                ref,
                                TrainingSelection(folderIds: {f.folder.id}),
                              ),
                            ),
                      onTap: selection.active
                          ? () => ref
                                .read(exportSelectionProvider.notifier)
                                .toggle(folderId: f.folder.id)
                          : () =>
                                context.go('/training/folders/${f.folder.id}'),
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
