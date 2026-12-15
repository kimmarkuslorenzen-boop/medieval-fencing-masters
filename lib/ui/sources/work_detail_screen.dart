import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:flutter/material.dart';
import 'package:hema_app/routing/source_links.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/data/local/own_sources_tree.dart';
import 'package:hema_app/ui/widgets/own_source_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/facsimile_widget.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:url_launcher/url_launcher.dart';

class WorkDetailScreen extends ConsumerWidget {
  const WorkDetailScreen({
    super.key,
    required this.workId,
    this.focusChapterId,
  });

  final String workId;

  /// Optional chapter to reveal: only the path to it is expanded.
  final String? focusChapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(workDetailProvider(workId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workDetailTitle),
        actions: [
          TrainingAddAction.work(
            workId: workId,
            workTitle: detail.asData?.value?.work.title ?? '',
          ),
          const LocaleToggleButton(),
          const AppMenuButton(),
        ],
      ),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (data) {
          if (data == null) {
            return CatalogEmptyOrLoading(
              emptyMessage: l10n.emptyWorks,
              refreshing: detail.isLoading,
            );
          }
          final w = data.work;
          final expanded = chapterPathTo(data.chapters, focusChapterId);
          final header = <Widget>[
            Text(w.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            if (w.masterName != null) Text(w.masterName!),
            if (w.dating != null) Text('${l10n.datingLabel}: ${w.dating}'),
            if (w.shelfmark != null)
              Text('${l10n.shelfmarkLabel}: ${w.shelfmark}'),
            if (w.description != null && w.description!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(w.description!),
            ],
            if (w.attribution != null)
              AttributionWidget(attribution: w.attribution!, compact: true),
            if (data.facsimile != null)
              FacsimileSummaryCard(info: data.facsimile!),
            if (data.exemplars.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                l10n.scanLinksTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final e in data.exemplars) ArchiveLinkTile(exemplar: e),
            ],
            const SizedBox(height: 16),
            Text(
              l10n.chaptersTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (data.chapters.isEmpty && data.unchapteredCount == 0)
              Text(l10n.emptyChapters),
            if (data.unchapteredCount > 0)
              UnchapteredPassagesTile(
                workId: workId,
                count: data.unchapteredCount,
              ),
          ];
          // Lazy: only visible root tiles are built.
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: header.length + data.chapters.length,
            itemBuilder: (context, i) => i < header.length
                ? header[i]
                : ChapterTreeTile(
                    workId: workId,
                    chapter: data.chapters[i - header.length],
                    expandedIds: expanded,
                  ),
          );
        },
      ),
    );
  }
}

class ArchiveLinkTile extends StatelessWidget {
  const ArchiveLinkTile({super.key, required this.exemplar});

  final DigitalExemplarView exemplar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: ListTile(
        leading: const Icon(Icons.photo_library_outlined),
        title: Text(
          [
            if (exemplar.archiveName != null) exemplar.archiveName!,
            if (exemplar.shelfmark != null) exemplar.shelfmark!,
          ].where((s) => s.isNotEmpty).join(' · '),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.openArchiveScan),
            if (exemplar.isPrimary) Text(l10n.primaryExemplar),
            if (exemplar.licenseCode != null)
              Text('${l10n.licenseLabel}: ${exemplar.licenseCode}'),
            if (exemplar.attribution != null)
              AttributionWidget(
                attribution: exemplar.attribution!,
                compact: true,
              ),
          ],
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.open_in_new),
        onTap: () {
          final uri = Uri.tryParse(exemplar.url);
          if (uri != null) {
            launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
    );
  }
}

/// Entry for passages that belong to the work but to no chapter. Collapsed
/// like a chapter: one tap opens the reader with all of them.
class UnchapteredPassagesTile extends StatelessWidget {
  const UnchapteredPassagesTile({
    super.key,
    required this.workId,
    required this.count,
  });

  final String workId;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      key: Key('unchaptered-$workId'),
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.article_outlined),
        title: Text(l10n.unchapteredPassagesTitle),
        subtitle: Text(l10n.unchapteredPassagesCount(count)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(
          sourceLink(context, '/sources/works/$workId/passages'),
        ),
      ),
    );
  }
}

/// Ids of [focusId] and all its ancestors inside [roots] (empty when the
/// chapter is not part of this tree). Used to expand only the path to a
/// chapter the user navigated to.
Set<String> chapterPathTo(List<ChapterListItem> roots, String? focusId) {
  if (focusId == null) return const {};
  List<String>? walk(ChapterListItem node) {
    if (node.id == focusId) return [node.id];
    for (final child in node.children) {
      final sub = walk(child);
      if (sub != null) return [node.id, ...sub];
    }
    return null;
  }

  for (final root in roots) {
    final path = walk(root);
    if (path != null) return path.toSet();
  }
  return const {};
}

/// One chapter in a tree. Chapters are collapsed by default; only ids in
/// [expandedIds] (the path to a focused chapter) start expanded. Child
/// tiles are only built while the tile is expanded (long works have
/// hundreds of page entries).
class ChapterTreeTile extends StatefulWidget {
  const ChapterTreeTile({
    super.key,
    required this.workId,
    required this.chapter,
    this.depth = 0,
    this.expandedIds = const {},
  });

  final String workId;
  final ChapterListItem chapter;
  final int depth;
  final Set<String> expandedIds;

  @override
  State<ChapterTreeTile> createState() => _ChapterTreeTileState();
}

class _ChapterTreeTileState extends State<ChapterTreeTile> {
  late bool _expanded = widget.expandedIds.contains(widget.chapter.id);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final chapter = widget.chapter;
    final workId = widget.workId;
    final depth = widget.depth;
    final subtitle = [
      if (chapter.folioLabel.isNotEmpty)
        '${l10n.folioLabel} ${chapter.folioLabel}',
      if (chapter.passageCount > 0) '${chapter.passageCount}',
      if (chapter.children.isNotEmpty && chapter.passageCount == 0)
        l10n.chapterEntryCount(chapter.children.length),
    ].join(' · ');
    final titleRow = Row(
      children: [
        Expanded(child: Text(chapter.title)),
        if (chapter.isProposed)
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Chip(
              key: const Key('proposed-chapter-badge'),
              visualDensity: VisualDensity.compact,
              label: Text(l10n.proposedChapterBadge),
            ),
          ),
        if (chapter.origin == kOwnOrigin)
          const Padding(
            padding: EdgeInsets.only(left: 8),
            child: OwnSourceBadge(compact: true),
          ),
      ],
    );
    if (chapter.children.isEmpty) {
      return Card(
        margin: EdgeInsets.only(left: depth * 12, bottom: 8),
        child: ListTile(
          title: titleRow,
          subtitle: subtitle.isEmpty ? null : Text(subtitle),
          onTap: () => context.push(
            sourceLink(
              context,
              '/sources/works/$workId/chapters/${chapter.id}',
            ),
          ),
        ),
      );
    }
    return Card(
      margin: EdgeInsets.only(left: depth * 12, bottom: 8),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: PageStorageKey('chapter-tile-${chapter.id}'),
          initiallyExpanded: _expanded,
          onExpansionChanged: (v) => setState(() => _expanded = v),
          title: titleRow,
          subtitle: subtitle.isEmpty ? null : Text(subtitle),
          children: _expanded
              ? [
                  ListTile(
                    leading: const Icon(Icons.menu_book_outlined),
                    title: Text(l10n.chapterDetailTitle),
                    onTap: () => context.push(
                      sourceLink(
                        context,
                        '/sources/works/$workId/chapters/${chapter.id}',
                      ),
                    ),
                  ),
                  for (final child in chapter.children)
                    ChapterTreeTile(
                      workId: workId,
                      chapter: child,
                      depth: depth + 1,
                      expandedIds: widget.expandedIds,
                    ),
                ]
              : const [],
        ),
      ),
    );
  }
}
