import 'package:hema_app/ui/shell/app_menu.dart';

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/ui/own/own_sources_io.dart';
import 'package:hema_app/ui/widgets/own_source_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/data/local/favorites_repository.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:hema_app/ui/widgets/favorite_star.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

class MastersListScreen extends ConsumerStatefulWidget {
  const MastersListScreen({super.key});

  @override
  ConsumerState<MastersListScreen> createState() => _MastersListScreenState();
}

class _MastersListScreenState extends ConsumerState<MastersListScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() => _query = value.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final masters = ref.watch(mastersProvider);
    final results = _query.isEmpty
        ? const AsyncValue<SearchResults>.data(SearchResults(query: ''))
        : ref.watch(searchResultsProvider(_query));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mastersTitle),
        actions: [
          IconButton(
            key: const Key('add-own-chapter'),
            tooltip: l10n.addOwnChapter,
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/own/chapters/new'),
          ),
          const SearchButton(),
          ScreenMenuButton(
            withSync: true,
            extra: [
              AppMenuAction(
                key: const Key('bookmarks-button'),
                icon: Icons.bookmarks_outlined,
                label: Localizations.localeOf(context).languageCode == 'de'
                    ? 'Lesezeichen'
                    : 'Bookmarks',
                onTap: () => context.push('/bookmarks'),
              ),
              AppMenuAction(
                key: const Key('import-export-button'),
                icon: Icons.import_export,
                label: l10n.importExportTitle,
                onTap: () => showImportExportSheet(context),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              key: const Key('masters-search-field'),
              controller: _controller,
              textInputAction: TextInputAction.search,
              onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.searchHintFull,
                border: const OutlineInputBorder(),
                isDense: true,
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.cancel,
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.clear),
                      ),
              ),
              onChanged: _onChanged,
              onSubmitted: (v) {
                _debounce?.cancel();
                setState(() => _query = v.trim());
              },
            ),
          ),
          Expanded(
            child: _query.isEmpty
                ? _MastersList(
                    masters: masters,
                    ownMasters:
                        ref.watch(ownMastersProvider).asData?.value ?? const [],
                  )
                : results.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => EmptyState(message: e.toString()),
                    data: (data) {
                      if (data.isEmpty) {
                        return EmptyState(
                          message: l10n.searchNoResults(_query),
                          icon: Icons.search_off,
                        );
                      }
                      return ListView(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                        children: [
                          if (data.masters.isNotEmpty) ...[
                            Text(
                              '${l10n.mastersSection} (${data.masters.length})',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            for (final hit in data.masters)
                              _SearchHitTile(hit: hit),
                            const SizedBox(height: 16),
                          ],
                          if (data.works.isNotEmpty) ...[
                            Text(
                              '${l10n.worksSection} (${data.works.length})',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            for (final hit in data.works)
                              _SearchHitTile(hit: hit),
                            const SizedBox(height: 16),
                          ],
                          if (data.chapters.isNotEmpty) ...[
                            Text(
                              '${l10n.chaptersSection} (${data.chapters.length})',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            for (final hit in data.chapters)
                              _SearchHitTile(hit: hit),
                            const SizedBox(height: 16),
                          ],
                          if (data.techniques.isNotEmpty) ...[
                            Text(
                              '${l10n.techniquesSection} (${data.techniques.length})',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            for (final hit in data.techniques)
                              _SearchHitTile(hit: hit),
                            const SizedBox(height: 16),
                          ],
                          if (data.passages.isNotEmpty) ...[
                            Text(
                              '${l10n.passagesTitle} (${data.passages.length})',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            for (final hit in data.passages)
                              _SearchHitTile(hit: hit),
                          ],
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _MastersList extends ConsumerWidget {
  const _MastersList({required this.masters, this.ownMasters = const []});

  final AsyncValue<List<MasterListItem>> masters;
  final List<UserMaster> ownMasters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final catalogLoading = ref.watch(catalogStatusProvider).isLoading;
    return masters.when(
      loading: () => const CatalogLoadingView(),
      error: (e, _) => EmptyState(message: e.toString()),
      data: (items) {
        if (items.isEmpty && (ownMasters.isEmpty || catalogLoading)) {
          return CatalogEmptyOrLoading(
            emptyMessage: l10n.emptyMasters,
            refreshing: masters.isLoading,
          );
        }
        // Starred masters (catalog and own) first; both groups keep the
        // usual order (catalog by name, then own masters).
        final favIds =
            ref
                .watch(favoriteIdsProvider(FavoriteTargets.master))
                .asData
                ?.value ??
            const <String>{};
        final entries = favoritesFirst<Object>(
          [...items, ...ownMasters],
          favIds,
          (e) => e is UserMaster ? e.id : (e as MasterListItem).id,
        );
        return ListView.separated(
          key: const Key('masters-list'),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
          itemCount: entries.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final entry = entries[index];
            if (entry is UserMaster) {
              final own = entry;
              return Card(
                key: ValueKey('own-master-${own.id}'),
                child: ListTile(
                  title: Row(
                    children: [
                      Flexible(child: Text(own.name)),
                      const SizedBox(width: 8),
                      const OwnSourceBadge(compact: true),
                    ],
                  ),
                  subtitle: const OwnSourceAttribution(),
                  trailing: FavoriteStar(
                    targetType: FavoriteTargets.master,
                    targetId: own.id,
                  ),
                  onTap: () => context.push('/masters/${own.id}'),
                ),
              );
            }
            final m = entry as MasterListItem;
            return Card(
              key: ValueKey('master-${m.id}'),
              child: ListTile(
                title: Text(m.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (m.lifeDates.isNotEmpty || m.traditionName != null)
                      Text(
                        [
                          if (m.lifeDates.isNotEmpty) m.lifeDates,
                          if (m.traditionName != null) m.traditionName!,
                        ].join(' · '),
                      ),
                    if (m.attribution != null)
                      AttributionWidget(
                        attribution: m.attribution!,
                        compact: true,
                      ),
                  ],
                ),
                isThreeLine: true,
                trailing: FavoriteStar(
                  targetType: FavoriteTargets.master,
                  targetId: m.id,
                ),
                onTap: () => context.push('/masters/${m.id}'),
              ),
            );
          },
        );
      },
    );
  }
}

class _SearchHitTile extends StatelessWidget {
  const _SearchHitTile({required this.hit});

  final SearchHit hit;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: hit.isOwn
            ? Row(
                key: Key('own-search-hit-${hit.id}'),
                children: [
                  Flexible(child: Text(hit.title)),
                  const SizedBox(width: 8),
                  const OwnSourceBadge(compact: true),
                ],
              )
            : Text(hit.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hit.subtitle != null && hit.subtitle!.isNotEmpty)
              Text(hit.subtitle!),
            if (hit.snippet.isNotEmpty)
              Text(hit.snippet, maxLines: 3, overflow: TextOverflow.ellipsis),
          ],
        ),
        isThreeLine: hit.snippet.isNotEmpty,
        onTap: () => openSearchHit(context, hit),
      ),
    );
  }
}

void openSearchHit(BuildContext context, SearchHit hit) =>
    openSearchHitOn(GoRouter.of(context), hit);

/// Opens [hit] on [router]. The target pages belong to the tab shell, so
/// this must run while a shell page is on top, not from the full-screen
/// search page (see [SearchScreen]).
void openSearchHitOn(GoRouter router, SearchHit hit) {
  switch (hit.kind) {
    case SearchHitKind.master:
      router.push('/masters/${hit.id}');
    case SearchHitKind.work:
      router.push('/sources/works/${hit.id}');
    case SearchHitKind.chapter:
      if (hit.workId != null) {
        router.push('/sources/works/${hit.workId}/chapters/${hit.id}');
      }
    case SearchHitKind.technique:
      router.push('/sources/techniques/${hit.id}');
    case SearchHitKind.passage:
      if (hit.workId != null && hit.chapterId != null) {
        router.push(
          '/sources/works/${hit.workId}/chapters/${hit.chapterId}'
          '?passage=${Uri.encodeQueryComponent(hit.id)}',
        );
      } else if (hit.workId != null) {
        router.push(
          '/sources/works/${hit.workId}/passages'
          '?passage=${Uri.encodeQueryComponent(hit.id)}',
        );
      }
  }
}
