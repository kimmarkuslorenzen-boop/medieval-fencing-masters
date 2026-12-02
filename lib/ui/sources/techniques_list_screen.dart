import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/category_labels.dart';
import 'package:hema_app/ui/widgets/ai_generated_label.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabTechnics),
        actions: [
          const LocaleToggleButton(),
          const SearchButton(),
          if (isRootTab) const SyncActionButton(),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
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
                  onSelected: (_) =>
                      ref.read(techniqueFilterProvider.notifier).setWeapon(null),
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
                  );
                }
                final children = <Widget>[];
                for (final category in kTechniqueCategories) {
                  final bucket = items
                      .where((t) => t.category == category)
                      .toList();
                  if (bucket.isEmpty) continue;
                  children.add(
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
                      child: Text(
                        categoryLabel(l10n, category),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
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
                                ),
                                AiGeneratedLabel(
                                  isAiGenerated: t.isAiGenerated,
                                  reviewStatus: t.reviewStatus,
                                  customLabel: t.aiLabel,
                                ),
                              ],
                            ),
                            isThreeLine: true,
                            onTap: () =>
                                context.push('/sources/techniques/${t.id}'),
                          ),
                        ),
                      ),
                    );
                  }
                }
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  children: children,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
