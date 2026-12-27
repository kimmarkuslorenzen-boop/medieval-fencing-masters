import 'package:flutter/material.dart';
import 'package:hema_app/routing/source_links.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/theme/text_kinds.dart';
import 'package:hema_app/ui/bookmarks/bookmark_button.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/facsimile_widget.dart';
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
    final nav = detail.asData?.value;
    final hasNav =
        nav != null &&
        (nav.siblings.isNotEmpty || nav.previous != null || nav.next != null);
    return Scaffold(
      bottomNavigationBar: hasNav
          ? ReaderNavBar(workId: workId, detail: nav)
          : null,
      appBar: AppBar(
        title: Text(l10n.chapterDetailTitle),
        actions: [
          if (detail.asData?.value != null)
            TrainingAddAction.chapter(
              chapterId: chapterId,
              chapterTitle: detail.asData!.value!.chapter.title,
            ),
          const ScreenMenuButton(),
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
                  sourceLink(
                    context,
                    '/sources/works/$workId/chapters/${data.parent!.id}',
                  ),
                ),
                child: Text(data.parent!.title),
              ),
            if (chapter.folioLabel.isNotEmpty)
              Text('${l10n.folioLabel} ${chapter.folioLabel}'),
            if (data.work.attribution != null)
              AttributionWidget(
                attribution: data.work.attribution!,
                compact: true,
                kind:
                    data.passages.isNotEmpty &&
                        data.passages.every(PassageCard.isImageOnly)
                    ? AttributionKind.image
                    : AttributionKind.text,
              ),
            if (data.firstReading != null) ...[
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.icon(
                  key: const Key('reader-start'),
                  icon: const Icon(Icons.auto_stories_outlined),
                  label: Text(
                    l10n.readerStartAt(
                      data.firstReading!.folioLabel.isNotEmpty
                          ? data.firstReading!.folioLabel
                          : data.firstReading!.title,
                    ),
                  ),
                  onPressed: () => context.push(
                    sourceLink(
                      context,
                      '/sources/works/$workId/chapters/${data.firstReading!.id}',
                    ),
                  ),
                ),
              ),
            ],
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
            if (data.facsimile != null) ...[
              FacsimileStrip(info: data.facsimile!),
              const SizedBox(height: 16),
            ],
            if (data.passages.isEmpty)
              Text(
                data.facsimile != null
                    ? l10n.facsimileNoText
                    : l10n.emptyPassages,
                key: const Key('chapter-no-passages'),
              )
            else
              for (final p in data.passages) ...[
                if (p.id == focusPassageId)
                  FocusedPassage(
                    key: Key('focused-passage-${p.id}'),
                    child: PassageCard(
                      passage: p,
                      trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PassageBookmarkButton(passageId: p.id, workId: workId),
                        AddPassageToFolderButton(passageId: p.id),
                      ],
                    ),
                    ),
                  )
                else
                  PassageCard(
                    passage: p,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PassageBookmarkButton(passageId: p.id, workId: workId),
                        AddPassageToFolderButton(passageId: p.id),
                      ],
                    ),
                  ),
                for (final img in p.images) PassageImageCard(image: img),
              ],
            const SizedBox(height: 24),
            ChapterNotesPanel(chapterId: chapterId),
            const TextKindLegend(),
          ];
          const padding = EdgeInsets.fromLTRB(16, 16, 16, 96);
          final hasFocus =
              focusPassageId != null &&
              data.passages.any((p) => p.id == focusPassageId);
          final Widget body;
          if (hasFocus) {
            // Build every card so the focused one can be scrolled to.
            body = SingleChildScrollView(
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            );
          } else {
            body = ListView(padding: padding, children: children);
          }
          if (data.previous == null && data.next == null) return body;
          // Horizontal swipe: previous/next page (seamless across groups).
          return GestureDetector(
            key: const Key('reader-swipe'),
            behavior: HitTestBehavior.translucent,
            onHorizontalDragEnd: (d) {
              final v = d.primaryVelocity ?? 0;
              if (v.abs() < 300) return;
              final target = v < 0 ? data.next : data.previous;
              if (target != null) openReaderEntry(context, workId, target.id);
            },
            child: body,
          );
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
    this.trailing,
  });

  final PassageView passage;

  /// Action next to the folio (Plus on the chapter reader).
  final Widget? trailing;

  /// A passage that is only a plate/scan: no text, no translation.
  static bool isImageOnly(PassageView p, {bool showOriginalText = false}) {
    final hasText =
        (p.transcription ?? '').trim().isNotEmpty ||
        (showOriginalText && (p.originalText ?? '').trim().isNotEmpty);
    final hasTranslation = (p.translation ?? '').trim().isNotEmpty;
    return !hasText && !hasTranslation && p.images.isNotEmpty;
  }

  /// Own chapters can carry a separate original text in addition to the
  /// transcription; catalog passages keep the existing two-block layout.
  final bool showOriginalText;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hasTranslation =
        passage.translation != null && passage.translation!.trim().isNotEmpty;
    // Plate/scan only: no empty transcription, no "translation pending".
    final imageOnly = isImageOnly(passage, showOriginalText: showOriginalText);
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (passage.folioLabel.isNotEmpty || trailing != null) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      passage.folioLabel,
                      key: const Key('passage-folio'),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  ?trailing,
                ],
              ),
              SizedBox(height: imageOnly ? 4 : 12),
            ],
            if (imageOnly && passage.attribution != null)
              AttributionWidget(
                key: const Key('passage-image-only'),
                attribution: passage.attribution!,
                compact: true,
                kind: AttributionKind.image,
              ),
            if (!imageOnly) ...[
              if (showOriginalText &&
                  (passage.originalText ?? '').trim().isNotEmpty) ...[
                PassageTextBlock(
                  heading: l10n.originalTextTitle,
                  headingKey: const Key('passage-original-heading'),
                  bodyKey: const Key('passage-original-body'),
                  accent: AppTheme.ink,
                  kind: TextKind.original,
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
                kind: TextKind.original,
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
                kind: hasTranslation
                    ? TextKinds.forTranslation(
                        isAiGenerated: passage.isAiGenerated,
                        reviewStatus: passage.reviewStatus,
                      )
                    : TextKind.reviewed,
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
    this.kind = TextKind.reviewed,
  });

  final String heading;
  final Key? headingKey;
  final Key? bodyKey;
  final Color accent;
  final Color? fill;
  final TextKind kind;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final barBg = Color.alphaBlend(
      fill ?? Colors.transparent,
      theme.scaffoldBackgroundColor,
    );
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
        const SizedBox(height: 8),
        DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(10),
            border: Border(
              left: BorderSide(
                color: TextKinds.barColor(kind, barBg, accent),
                width: 4,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
            child: SizedBox(
              key: bodyKey,
              width: double.infinity,
              child: DefaultTextStyle(
                style: TextKinds.style(
                  context,
                  kind,
                  background: barBg,
                  base: theme.textTheme.bodyLarge!.copyWith(
                    color: fill == null
                        ? theme.colorScheme.onSurface
                        : AppTheme.contrastingInk(
                            fill!,
                            behind: theme.scaffoldBackgroundColor,
                          ),
                    height: 1.45,
                  ),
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

/// Opens another reading unit of the same work in place (no growing
/// back stack while paging).
void openReaderEntry(BuildContext context, String workId, String chapterId) {
  context.pushReplacement(
    sourceLink(context, '/sources/works/$workId/chapters/$chapterId'),
  );
}

String _navLabel(String title, String folio) {
  if (folio.isEmpty) return title;
  return title.startsWith(folio) ? title : folio;
}

/// Prev/next across page entries, position "97v · 3/12" and a jump list
/// of the group's folios.
class ReaderNavBar extends StatelessWidget {
  const ReaderNavBar({super.key, required this.workId, required this.detail});

  final String workId;
  final ChapterDetail detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = detail.chapter;
    final i = detail.indexInGroup;
    final label = [
      _navLabel(c.title, c.folioLabel),
      if (i > 0 && detail.siblings.length > 1) '$i/${detail.siblings.length}',
    ].join(' · ');
    // Sits directly on the tab bar (the shell removes the system inset, see
    // ShellContentInsets), slim so it hides as little text as possible.
    return BottomAppBar(
      key: const Key('reader-nav-bar'),
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          IconButton(
            key: const Key('reader-prev'),
            tooltip: l10n.readerPrevious,
            icon: const Icon(Icons.chevron_left),
            onPressed: detail.previous == null
                ? null
                : () => openReaderEntry(context, workId, detail.previous!.id),
          ),
          Expanded(
            child: TextButton.icon(
              key: const Key('reader-position'),
              icon: const Icon(Icons.format_list_numbered),
              label: Text(label, overflow: TextOverflow.ellipsis),
              onPressed: detail.siblings.length < 2
                  ? null
                  : () => _showJumpList(context),
            ),
          ),
          IconButton(
            key: const Key('reader-next'),
            tooltip: l10n.readerNext,
            icon: const Icon(Icons.chevron_right),
            onPressed: detail.next == null
                ? null
                : () => openReaderEntry(context, workId, detail.next!.id),
          ),
        ],
      ),
    );
  }

  Future<void> _showJumpList(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final target = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.7,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text(
                  [
                    l10n.readerJumpList,
                    if (detail.parent != null) detail.parent!.title,
                  ].join(' · '),
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              Flexible(
                child: ListView.builder(
                  key: const Key('reader-jump-list'),
                  shrinkWrap: true,
                  itemCount: detail.siblings.length,
                  itemBuilder: (ctx, i) {
                    final e = detail.siblings[i];
                    final current = e.id == detail.chapter.id;
                    return ListTile(
                      key: Key('reader-jump-${e.id}'),
                      dense: true,
                      selected: current,
                      leading: Text('${i + 1}'),
                      title: Text(_navLabel(e.title, e.folioLabel)),
                      onTap: () => Navigator.pop(ctx, e.id),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (target == null || target == detail.chapter.id || !context.mounted) {
      return;
    }
    openReaderEntry(context, workId, target);
  }
}
