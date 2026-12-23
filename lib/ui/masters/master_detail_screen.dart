import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/local/own_sources_tree.dart';
import 'package:hema_app/ui/widgets/own_source_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/data/local/favorites_repository.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/favorite_star.dart';

class MasterDetailScreen extends ConsumerWidget {
  const MasterDetailScreen({
    super.key,
    required this.masterId,
    this.focusChapterId,
  });

  final String masterId;

  /// Optional chapter to reveal: only the path to it is expanded.
  final String? focusChapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final master = ref.watch(masterDetailProvider(masterId));
    final works = ref.watch(worksWithChaptersForMasterProvider(masterId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.masterDetailTitle),
        actions: [
          TrainingAddAction.master(
            masterId: masterId,
            masterName: master.asData?.value?.name ?? '',
          ),
          FavoriteStar(targetType: FavoriteTargets.master, targetId: masterId),
          const ScreenMenuButton(),
        ],
      ),
      body: master.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (m) {
          if (m == null) {
            return _OwnMasterBody(masterId: masterId);
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              Text(m.name, style: Theme.of(context).textTheme.headlineSmall),
              if (m.lifeDates.isNotEmpty || m.traditionName != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 12),
                  child: Text(
                    [
                      if (m.lifeDates.isNotEmpty) m.lifeDates,
                      if (m.traditionName != null) m.traditionName!,
                    ].join(' · '),
                  ),
                ),
              if (m.bio != null && m.bio!.isNotEmpty) ...[
                Text(
                  l10n.biographyLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(m.bio!),
                const SizedBox(height: 12),
              ],
              if (m.attribution != null)
                AttributionWidget(attribution: m.attribution!, compact: true),
              const SizedBox(height: 16),
              works.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text(e.toString()),
                data: (items) {
                  if (items.isEmpty) {
                    if (ref.watch(catalogStatusProvider).isLoading) {
                      return const LinearProgressIndicator();
                    }
                    return Text(l10n.emptyChapters);
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final detail in items)
                        _WorkSection(
                          detail: detail,
                          focusChapterId: focusChapterId,
                          // One book: open as before. Several books (e.g.
                          // Talhoffer): closed, unless one holds the chapter
                          // the user came for.
                          initiallyExpanded:
                              items.length == 1 ||
                              chapterPathTo(
                                detail.chapters,
                                focusChapterId,
                              ).isNotEmpty,
                        ),
                    ],
                  );
                },
              ),
              OwnChaptersSection(masterId: masterId),
            ],
          );
        },
      ),
    );
  }
}

/// One book of a master as a collapsible block (like the chapter tree), so a
/// master with many books stays easy to scan.
class _WorkSection extends StatelessWidget {
  const _WorkSection({
    required this.detail,
    required this.focusChapterId,
    required this.initiallyExpanded,
  });

  final WorkDetail detail;
  final String? focusChapterId;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final subtitle = [
      if (detail.work.dating != null) detail.work.dating!,
      if (detail.work.shelfmark != null) detail.work.shelfmark!,
    ].join(' · ');
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: PageStorageKey('master-work-${detail.work.id}'),
          initiallyExpanded: initiallyExpanded,
          title: Text(detail.work.title, style: theme.textTheme.titleMedium),
          subtitle: subtitle.isEmpty ? null : Text(subtitle),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          children: [
            Text(l10n.chaptersSection, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            if (detail.chapters.isEmpty && detail.unchapteredCount == 0)
              Text(l10n.emptyChapters),
            if (detail.unchapteredCount > 0)
              UnchapteredPassagesTile(
                workId: detail.work.id,
                count: detail.unchapteredCount,
              ),
            for (final chapter in detail.chapters)
              ChapterTreeTile(
                workId: detail.work.id,
                chapter: chapter,
                expandedIds: chapterPathTo(detail.chapters, focusChapterId),
              ),
          ],
        ),
      ),
    );
  }
}

/// "Eigene Kapitel" block under a master: same tree tiles as catalog
/// chapters, plus a button to add another own chapter for this master.
class OwnChaptersSection extends ConsumerWidget {
  const OwnChaptersSection({super.key, required this.masterId});

  final String masterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final rows =
        ref.watch(ownChaptersForMasterProvider(masterId)).asData?.value ??
        const [];
    final tree = buildOwnChapterTree(rows);
    return Column(
      key: const Key('own-chapters-section'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (tree.isNotEmpty) ...[
          Row(
            children: [
              Flexible(
                child: Text(
                  l10n.ownSourcesSection,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const SizedBox(width: 8),
              const OwnSourceBadge(compact: true),
            ],
          ),
          const OwnSourceAttribution(),
          const SizedBox(height: 8),
          for (final chapter in tree)
            ChapterTreeTile(workId: kOwnWorkId, chapter: chapter),
        ],
        const SizedBox(height: 8),
        OutlinedButton.icon(
          key: const Key('master-add-own-chapter'),
          onPressed: () => context.push(
            Uri(
              path: '/own/chapters/new',
              queryParameters: {'masterId': masterId},
            ).toString(),
          ),
          icon: const Icon(Icons.add),
          label: Text(l10n.addOwnChapter),
        ),
      ],
    );
  }
}

class _OwnMasterBody extends ConsumerWidget {
  const _OwnMasterBody({required this.masterId});

  final String masterId;

  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    String current,
  ) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.renameAction),
        content: TextField(
          key: const Key('own-master-rename-field'),
          controller: controller,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name == null || name.trim().isEmpty) return;
    await ref.read(ownSourcesRepositoryProvider).renameMaster(masterId, name);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.deleteOwnMasterConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.deleteAction),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(ownSourcesRepositoryProvider).deleteMaster(masterId);
    if (context.mounted) context.go('/masters');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final own = ref.watch(ownMasterProvider(masterId));
    return own.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => EmptyState(message: e.toString()),
      data: (m) {
        if (m == null) return EmptyState(message: l10n.emptyMasters);
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    m.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                IconButton(
                  key: const Key('own-master-rename'),
                  tooltip: l10n.renameAction,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _rename(context, ref, m.name),
                ),
                IconButton(
                  key: const Key('own-master-delete'),
                  tooltip: l10n.deleteAction,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _delete(context, ref),
                ),
              ],
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: OwnSourceBadge(),
            ),
            if (m.bio != null && m.bio!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.biographyLabel,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(m.bio!),
            ],
            const OwnSourceAttribution(),
            const SizedBox(height: 16),
            Text(
              l10n.chaptersSection,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            OwnChaptersSection(masterId: masterId),
          ],
        );
      },
    );
  }
}
