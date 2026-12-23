import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/category_labels.dart';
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
              onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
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
                  for (final t in bucket) {
                    children.add(
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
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
                                  style: TextKinds.style(
                                    context,
                                    TextKinds.forTranslation(
                                      isAiGenerated: t.isAiGenerated,
                                      reviewStatus: t.reviewStatus,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            isThreeLine: true,
                            leading: selection.active
                                ? Checkbox(
                                    key: Key('technique-check-${t.id}'),
                                    value: selection.selection.techniqueIds
                                        .contains(t.id),
                                    onChanged: (_) => ref
                                        .read(exportSelectionProvider.notifier)
                                        .toggle(techniqueId: t.id),
                                  )
                                : null,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AddToFolderButton(techniqueId: t.id),
                                FavoriteStar(
                                  targetType: FavoriteTargets.technique,
                                  targetId: t.id,
                                ),
                              ],
                            ),
                            onTap: selection.active
                                ? () => ref
                                      .read(exportSelectionProvider.notifier)
                                      .toggle(techniqueId: t.id)
                                : () => context.push(
                                    '/sources/techniques/${t.id}',
                                  ),
                          ),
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
