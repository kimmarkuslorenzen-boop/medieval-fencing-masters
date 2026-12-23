import 'package:hema_app/routing/source_links.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/sources/category_labels.dart';
import 'package:hema_app/theme/text_kinds.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:hema_app/data/local/favorites_repository.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/favorite_star.dart';
import 'package:hema_app/ui/widgets/passage_image_widget.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';

class TechniqueDetailScreen extends ConsumerWidget {
  const TechniqueDetailScreen({super.key, required this.techniqueId});

  final String techniqueId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(techniqueDetailProvider(techniqueId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.techniqueDetailTitle),
        actions: [
          TrainingAddAction.technique(techniqueId: techniqueId),
          IconButton(
            key: const Key('technique-share'),
            tooltip: l10n.shareThis,
            icon: const Icon(Icons.ios_share),
            onPressed: () => exportTraining(
              context,
              ref,
              TrainingSelection(techniqueIds: {techniqueId}),
            ),
          ),
          FavoriteStar(
            targetType: FavoriteTargets.technique,
            targetId: techniqueId,
          ),
          const ScreenMenuButton(),
        ],
      ),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (data) {
          if (data == null) {
            return CatalogEmptyOrLoading(
              emptyMessage: l10n.emptyTechniques,
              refreshing: detail.isLoading,
            );
          }
          final t = data.item;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              Text(
                t.originalName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text('${l10n.originalName}: ${t.originalName}'),
              Text(
                '${l10n.modernName}: ${t.modernName}',
                style: TextKinds.style(
                  context,
                  TextKinds.forTranslation(
                    isAiGenerated: t.isAiGenerated,
                    reviewStatus: t.reviewStatus,
                  ),
                ),
              ),
              if (t.weaponName != null)
                Text('${l10n.filterWeapon}: ${t.weaponName}'),
              Text(
                '${l10n.filterCategory}: ${categoryLabel(l10n, t.category)}',
              ),
              if (t.masterName != null) Text(t.masterName!),
              if (t.workTitle != null) Text(t.workTitle!),
              const SizedBox(height: 8),
              if (t.attribution != null)
                AttributionWidget(attribution: t.attribution!),
              if (data.description != null && data.description!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.descriptionLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(data.description!),
                if (data.translationAttribution != null)
                  AttributionWidget(attribution: data.translationAttribution!),
              ],
              const SizedBox(height: 16),
              Text(
                l10n.bookLocation,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (data.sources.isEmpty) Text(l10n.emptySources),
              for (final s in data.sources)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          roleLabel(l10n, s.role),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        if (s.workTitle != null || s.chapterTitle != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            l10n.bookLocation,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          if (s.workTitle != null) Text(s.workTitle!),
                          if (s.chapterTitle != null) Text(s.chapterTitle!),
                        ],
                        if (s.passage != null) ...[
                          if (s.passage!.folioLabel.isNotEmpty)
                            Text('${l10n.folioLabel} ${s.passage!.folioLabel}'),
                          if (s.passage!.text != null) Text(s.passage!.text!),
                          if (s.passage!.translation != null &&
                              s.passage!.translation!.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              l10n.translationTitle,
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            Text(
                              s.passage!.translation!,
                              style: TextKinds.style(
                                context,
                                TextKinds.forTranslation(
                                  isAiGenerated: s.passage!.isAiGenerated,
                                  reviewStatus: s.passage!.reviewStatus,
                                ),
                              ),
                            ),
                          ],
                          if (s.passage!.images.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            for (final image in s.passage!.images)
                              PassageImageCard(image: image),
                          ],
                          if (s.passage!.attribution != null)
                            AttributionWidget(
                              attribution: s.passage!.attribution!,
                              compact: true,
                            ),
                        ],
                        if (s.workId != null &&
                            (s.chapterId != null || s.passage != null))
                          TextButton.icon(
                            onPressed: () => context.push(
                              sourceLink(
                                context,
                                '/sources/works/${s.workId}/'
                                '${s.chapterId != null ? 'chapters/${s.chapterId}' : 'passages'}'
                                '${s.passage == null ? '' : '?passage=${Uri.encodeQueryComponent(s.passage!.id)}'}',
                              ),
                            ),
                            icon: const Icon(
                              Icons.menu_book_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.openChapter),
                          ),
                        if (s.note != null && s.note!.isNotEmpty) Text(s.note!),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              LocalNotesPanel.technique(
                techniqueId: t.id,
                poseSubtitle: t.modernName,
              ),
              const TextKindLegend(),
            ],
          );
        },
      ),
    );
  }
}
