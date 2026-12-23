import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/category_labels.dart';
import 'package:hema_app/ui/sources/technique_grouping.dart';
import 'package:hema_app/theme/text_kinds.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:hema_app/data/local/favorites_repository.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/favorite_star.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/training/training_widgets.dart';

class TechniquesListScreen extends ConsumerWidget {
  const TechniquesListScreen({super.key, this.isRootTab = false});

  /// When opened as the Sources tab, show the sync action and the Technics title.
  final bool isRootTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(techniqueFilterProvider);
    final weapons = ref.watch(weaponsProvider);
    final techniques = ref.watch(techniquesProvider);
    final selection = ref.watch(exportSelectionProvider);
    return Scaffold(
      bottomNavigationBar: const ExportSelectionBar(),
      appBar: AppBar(
        title: Text(l10n.tabTechnics),
        actions: [
          const SearchButton(),
          ScreenMenuButton(
            withSync: isRootTab,
            extra: [
              AppMenuAction(
                key: const Key('techniques-select'),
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              onTapOutside: (_) =>
                  FocusManager.instance.primaryFocus?.unfocus(),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.searchHint,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (v) =>
                  ref.read(techniqueFilterProvider.notifier).setSearch(v),
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: Text(l10n.filterAll),
                  selected: filter.weaponId == null,
                  onSelected: (_) => ref
                      .read(techniqueFilterProvider.notifier)
                      .setWeapon(null),
                ),
                const SizedBox(width: 8),
                ...weapons.maybeWhen(
                  data: (items) => [
                    for (final w in items) ...[
                      FilterChip(
                        label: Text(w.name),
                        selected: filter.weaponId == w.id,
                        onSelected: (selected) => ref
                            .read(techniqueFilterProvider.notifier)
                            .setWeapon(selected ? w.id : null),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                  orElse: () => const <Widget>[],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: Text(l10n.filterAll),
                  selected: filter.category == null,
                  onSelected: (_) => ref
                      .read(techniqueFilterProvider.notifier)
                      .setCategory(null),
                ),
                const SizedBox(width: 8),
                for (final c in kTechniqueCategories) ...[
                  FilterChip(
                    label: Text(categoryLabel(l10n, c)),
                    selected: filter.category == c,
                    onSelected: (selected) => ref
                        .read(techniqueFilterProvider.notifier)
                        .setCategory(selected ? c : null),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: techniques.when(
              loading: () => const CatalogLoadingView(),
              error: (e, _) => EmptyState(message: e.toString()),
              data: (items) {
                if (items.isEmpty) {
                  return CatalogEmptyOrLoading(
                    emptyMessage: l10n.emptyTechniques,
                    refreshing: techniques.isLoading,
                  );
                }
                final favIds =
                    ref
                        .watch(favoriteIdsProvider(FavoriteTargets.technique))
                        .asData
                        ?.value ??
                    const <String>{};
                final children = <Widget>[];
                Widget header(String text, {Key? key}) => Padding(
                  key: key,
                  padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
                  child: Text(
                    text,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                );
                // Starred techniques first (usual category order inside),
                // then the regular category groups without them.
                final ordered = [
                  for (final category in kTechniqueCategories)
                    ...items.where((t) => t.category == category),
                ];
                final favorites = ordered
                    .where((t) => favIds.contains(t.id))
                    .toList();
                final groups = <(String, List<TechniqueListItem>)>[
                  if (favorites.isNotEmpty)
                    ('★ ${l10n.favoritesSection}', favorites),
                  for (final category in kTechniqueCategories)
                    (
                      categoryLabel(l10n, category),
                      items
                          .where(
                            (t) =>
                                t.category == category &&
                                !favIds.contains(t.id),
                          )
                          .toList(),
                    ),
                ];
                for (final (label, bucket) in groups) {
                  if (bucket.isEmpty) continue;
                  children.add(
                    header(
                      label,
                      key: identical(bucket, favorites)
                          ? const Key('technique-favorites-header')
                          : null,
                    ),
                  );
                  // Entries with the same original name (e.g. Meyer's three
                  // "Eisenport") are combined into one expandable entry.
                  for (final group in groupTechniquesByName(bucket)) {
                    children.add(
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: group.length == 1
                            ? _TechniqueCard(technique: group.single)
                            : _TechniqueGroupCard(
                                techniques: group,
                                inFavorites: identical(bucket, favorites),
                              ),
                      ),
                    );
                  }
                }
                return ListView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  children: [...children, const TextKindLegend()],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Checkbox in selection mode, folder button and star – the same for a
/// single card and for each line inside a combined entry.
Widget? _selectionCheckbox(
  WidgetRef ref,
  ExportSelectionState selection,
  TechniqueListItem t,
) => selection.active
    ? Checkbox(
        key: Key('technique-check-${t.id}'),
        value: selection.selection.techniqueIds.contains(t.id),
        onChanged: (_) => ref
            .read(exportSelectionProvider.notifier)
            .toggle(techniqueId: t.id),
      )
    : null;

Widget _techniqueActions(TechniqueListItem t) => Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    AddToFolderButton(techniqueId: t.id),
    FavoriteStar(targetType: FavoriteTargets.technique, targetId: t.id),
  ],
);

VoidCallback _techniqueTap(
  BuildContext context,
  WidgetRef ref,
  ExportSelectionState selection,
  TechniqueListItem t,
) => selection.active
    ? () => ref.read(exportSelectionProvider.notifier).toggle(techniqueId: t.id)
    : () => context.push('/sources/techniques/${t.id}');

TextKind _kindOf(TechniqueListItem t) => TextKinds.forTranslation(
  isAiGenerated: t.isAiGenerated,
  reviewStatus: t.reviewStatus,
);

class _TechniqueCard extends ConsumerWidget {
  const _TechniqueCard({required this.technique});

  final TechniqueListItem technique;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = technique;
    final selection = ref.watch(exportSelectionProvider);
    return Card(
      child: ListTile(
        title: Text(t.originalName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              [
                t.modernName,
                if (t.weaponName != null) t.weaponName!,
                if (t.masterName != null) t.masterName!,
              ].join(' · '),
              style: TextKinds.style(context, _kindOf(t)),
            ),
          ],
        ),
        isThreeLine: true,
        leading: _selectionCheckbox(ref, selection, t),
        trailing: _techniqueActions(t),
        onTap: _techniqueTap(context, ref, selection, t),
      ),
    );
  }
}

/// One card for several techniques with the same original name. Collapsed it
/// shows the name and "3 Treffer"; expanded, one line per entry with weapon,
/// master and folio, so e.g. Meyer's long sword and rapier Eisenport can be
/// told apart.
class _TechniqueGroupCard extends ConsumerWidget {
  const _TechniqueGroupCard({
    required this.techniques,
    this.inFavorites = false,
  });

  final List<TechniqueListItem> techniques;
  final bool inFavorites;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selection = ref.watch(exportSelectionProvider);
    final first = techniques.first;
    final groupKey = techniqueGroupKey(first);
    final summary = [
      l10n.techniqueGroupHits(techniques.length),
      ...distinctValues(techniques.map((t) => t.masterName)),
      distinctValues(techniques.map((t) => t.weaponName)).join(', '),
    ].where((s) => s.isNotEmpty).join(' · ');
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        // Rebuilt when selection mode changes: open in selection mode, so
        // the checkboxes of all entries are visible.
        key: PageStorageKey(
          'technique-group-${inFavorites ? 'fav-' : ''}$groupKey-'
          '${selection.active}',
        ),
        initiallyExpanded: selection.active,
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(first.originalName),
        subtitle: Text(summary),
        children: [
          for (final t in techniques)
            ListTile(
              key: Key('technique-group-entry-${t.id}'),
              contentPadding: const EdgeInsetsDirectional.only(
                start: 32,
                end: 16,
              ),
              title: Text(
                [
                  if (t.weaponName != null) t.weaponName!,
                  if (t.masterName != null) t.masterName!,
                  if (t.folio != null && t.folio!.trim().isNotEmpty)
                    l10n.folioShort(t.folio!),
                ].join(' · '),
                style: TextKinds.style(context, _kindOf(t)),
              ),
              subtitle: t.modernName.trim().toLowerCase() != groupKey
                  ? Text(
                      t.modernName,
                      style: TextKinds.style(context, _kindOf(t)),
                    )
                  : null,
              leading: _selectionCheckbox(ref, selection, t),
              trailing: _techniqueActions(t),
              onTap: _techniqueTap(context, ref, selection, t),
            ),
        ],
      ),
    );
  }
}
