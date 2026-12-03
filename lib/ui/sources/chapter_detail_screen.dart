import 'package:flutter/material.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/ui/widgets/ai_generated_label.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/passage_image_widget.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/ui/own/own_chapter_detail_screen.dart';

class ChapterDetailScreen extends ConsumerWidget {
  const ChapterDetailScreen({
    super.key,
    required this.workId,
    required this.chapterId,
    this.focusPassageId,
  });

  final String workId;
  final String chapterId;

  /// Passage opened from a search hit or a technique source: scrolled into
  /// view and marked.
  final String? focusPassageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (workId == kOwnWorkId) {
      return OwnChapterDetailScreen(chapterId: chapterId);
    }
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(chapterDetailProvider(chapterId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.chapterDetailTitle),
        actions: [
          if (detail.asData?.value != null)
            IconButton(
              key: const Key('chapter-add-to-folder'),
              tooltip: l10n.addToFolder,
              icon: const Icon(Icons.playlist_add),
              onPressed: () => addChapterToFolder(
                context,
                ref,
                chapterId: chapterId,
                chapterTitle: detail.asData!.value!.chapter.title,
              ),
            ),
          const LocaleToggleButton(),
        ],
      ),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (data) {
          if (data == null) {
            return EmptyState(message: l10n.emptyChapters);
          }
          final chapter = data.chapter;
          final children = <Widget>[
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
            if (data.work.attribution != null)
              AttributionWidget(
                attribution: data.work.attribution!,
                compact: true,
                kind: AttributionKind.text,
              ),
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
              for (final p in data.passages) ...[
                if (p.id == focusPassageId)
                  FocusedPassage(
                    key: Key('focused-passage-${p.id}'),
                    child: PassageCard(passage: p),
                  )
                else
                  PassageCard(passage: p),
                for (final img in p.images) PassageImageCard(image: img),
              ],
            const SizedBox(height: 24),
            ChapterNotesPanel(chapterId: chapterId),
          ];
          const padding = EdgeInsets.fromLTRB(16, 16, 16, 96);
          final hasFocus =
              focusPassageId != null &&
              data.passages.any((p) => p.id == focusPassageId);
          if (hasFocus) {
            // Build every card so the focused one can be scrolled to.
            return SingleChildScrollView(
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            );
          }
          return ListView(padding: padding, children: children);
        },
      ),
    );
  }
}

/// Marks a passage the user navigated to and scrolls it into view once.
class FocusedPassage extends StatefulWidget {
  const FocusedPassage({super.key, required this.child});

  final Widget child;

  @override
  State<FocusedPassage> createState() => FocusedPassageState();
}

class FocusedPassageState extends State<FocusedPassage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        alignment: 0.05,
        duration: const Duration(milliseconds: 250),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 2),
      ),
      child: widget.child,
    );
  }
}

class PassageCard extends StatelessWidget {
  const PassageCard({
    super.key,
    required this.passage,
    this.showOriginalText = false,
  });

  final PassageView passage;

  /// Own chapters can carry a separate original text in addition to the
  /// transcription; catalog passages keep the existing two-block layout.
  final bool showOriginalText;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hasTranslation =
        passage.translation != null && passage.translation!.trim().isNotEmpty;
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (passage.folioLabel.isNotEmpty) ...[
              Text(
                passage.folioLabel,
                key: const Key('passage-folio'),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (showOriginalText &&
                (passage.originalText ?? '').trim().isNotEmpty) ...[
              PassageTextBlock(
                heading: l10n.originalTextTitle,
                headingKey: const Key('passage-original-heading'),
                bodyKey: const Key('passage-original-body'),
                accent: AppTheme.ink,
                fill: AppTheme.parchment.withValues(alpha: 0.85),
                child: Text(passage.originalText!),
              ),
              const SizedBox(height: 16),
            ],
            PassageTextBlock(
              heading: showOriginalText
                  ? l10n.transcriptionField
                  : l10n.transcriptionTitle,
              headingKey: const Key('passage-transcription-heading'),
              bodyKey: const Key('passage-transcription-body'),
              accent: AppTheme.forest,
              fill: AppTheme.parchment.withValues(alpha: 0.85),
              child:
                  (passage.transcription != null &&
                      passage.transcription!.isNotEmpty)
                  ? Text(passage.transcription!)
                  : Text(l10n.emptyPassages),
            ),
            if (passage.attribution != null)
              AttributionWidget(
                attribution: passage.attribution!,
                compact: true,
                kind: AttributionKind.text,
              ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),
            PassageTextBlock(
              heading: l10n.translationTitle,
              headingKey: const Key('passage-translation-heading'),
              bodyKey: const Key('passage-translation-body'),
              accent: AppTheme.rust,
              fill: theme.colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.55,
              ),
              badge: hasTranslation
                  ? AiGeneratedLabel(
                      isAiGenerated: passage.isAiGenerated,
                      reviewStatus: passage.reviewStatus,
                    )
                  : null,
              child: hasTranslation
                  ? Text(passage.translation!)
                  : Text(
                      l10n.translationPending,
                      key: const Key('translation-pending'),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
            ),
            if (hasTranslation && passage.translationAttribution != null)
              AttributionWidget(
                attribution: passage.translationAttribution!,
                compact: true,
              ),
          ],
        ),
      ),
    );
  }
}

/// A headed text panel. The heading is always bold so transcription and
/// modern translation stay visually distinct.
class PassageTextBlock extends StatelessWidget {
  const PassageTextBlock({
    super.key,
    required this.heading,
    required this.child,
    required this.accent,
    this.fill,
    this.headingKey,
    this.bodyKey,
    this.badge,
  });

  final String heading;
  final Key? headingKey;
  final Key? bodyKey;
  final Color accent;
  final Color? fill;
  final Widget? badge;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          key: headingKey,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        if (badge != null) ...[const SizedBox(height: 6), badge!],
        const SizedBox(height: 8),
        DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(10),
            border: Border(left: BorderSide(color: accent, width: 4)),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
            child: SizedBox(
              key: bodyKey,
              width: double.infinity,
              child: DefaultTextStyle(
                style: theme.textTheme.bodyLarge!.copyWith(
                  color: fill == null
                      ? theme.colorScheme.onSurface
                      : AppTheme.contrastingInk(
                          fill!,
                          behind: theme.scaffoldBackgroundColor,
                        ),
                  height: 1.45,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
