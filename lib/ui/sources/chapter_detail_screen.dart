import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/ui/widgets/ai_generated_label.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

class ChapterDetailScreen extends ConsumerWidget {
  const ChapterDetailScreen({
    super.key,
    required this.workId,
    required this.chapterId,
  });

  final String workId;
  final String chapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(chapterDetailProvider(chapterId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.chapterDetailTitle),
        actions: const [LocaleToggleButton()],
      ),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (data) {
          if (data == null) {
            return EmptyState(message: l10n.emptyChapters);
          }
          final chapter = data.chapter;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              Text(
                chapter.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (chapter.isProposed)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Chip(
                      key: const Key('proposed-chapter-badge'),
                      label: Text(l10n.proposedChapterBadge),
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Text(data.work.title),
              if (data.parent != null)
                TextButton(
                  onPressed: () => context.push(
                    '/sources/works/$workId/chapters/${data.parent!.id}',
                  ),
                  child: Text(data.parent!.title),
                ),
              if (chapter.folioLabel.isNotEmpty)
                Text('${l10n.folioLabel} ${chapter.folioLabel}'),
              const SizedBox(height: 16),
              Text(
                l10n.historicalSourceTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (data.work.attribution != null)
                AttributionWidget(
                  attribution: data.work.attribution!,
                  compact: true,
                ),
              if (data.exemplars.isNotEmpty)
                for (final e in data.exemplars) ArchiveLinkTile(exemplar: e),
              if (data.children.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.subchaptersTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final child in data.children)
                  ChapterTreeTile(workId: workId, chapter: child),
              ],
              const SizedBox(height: 16),
              if (data.passages.isEmpty)
                Text(l10n.emptyPassages)
              else
                for (final p in data.passages) PassageCard(passage: p),
            ],
          );
        },
      ),
    );
  }
}

class PassageCard extends StatelessWidget {
  const PassageCard({super.key, required this.passage});

  final PassageView passage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (passage.folioLabel.isNotEmpty)
              Text(
                '${l10n.folioLabel} ${passage.folioLabel}',
                style: theme.textTheme.labelLarge,
              ),
            const SizedBox(height: 8),
            Text(
              l10n.transcriptionTitle,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            if (passage.transcription != null &&
                passage.transcription!.isNotEmpty)
              Text(passage.transcription!)
            else
              Text(l10n.emptyPassages),
            if (passage.attribution != null)
              AttributionWidget(
                attribution: passage.attribution!,
                compact: true,
              ),
            const SizedBox(height: 12),
            Text(
              l10n.translationTitle,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            if (passage.translation != null &&
                passage.translation!.isNotEmpty) ...[
              AiGeneratedLabel(
                isAiGenerated: passage.isAiGenerated,
                reviewStatus: passage.reviewStatus,
              ),
              const SizedBox(height: 6),
              Text(passage.translation!),
              if (passage.translationAttribution != null)
                AttributionWidget(
                  attribution: passage.translationAttribution!,
                  compact: true,
                ),
            ] else
              Text(
                l10n.translationPending,
                key: const Key('translation-pending'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
