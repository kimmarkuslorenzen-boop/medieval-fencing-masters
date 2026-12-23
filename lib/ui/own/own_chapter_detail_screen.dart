import 'package:hema_app/ui/shell/app_menu.dart';

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/local/own_sources_tree.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/own_source_badge.dart';

/// Reader for a user chapter. Mirrors [ChapterDetailScreen]: title, badge,
/// master/parent, source line, sub-chapters, passage card, images, notes.
class OwnChapterDetailScreen extends ConsumerWidget {
  const OwnChapterDetailScreen({super.key, required this.chapterId});

  final String chapterId;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.deleteOwnChapterConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('own-chapter-delete-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.deleteAction),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(ownSourcesRepositoryProvider).deleteChapter(chapterId);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.ownChapterDeleted)));
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/masters');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final bundle = ref.watch(ownChapterProvider(chapterId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.chapterDetailTitle),
        actions: [
          if (bundle.asData?.value != null)
            TrainingAddAction.chapter(
              chapterId: chapterId,
              chapterTitle: bundle.asData!.value!.chapter.title,
            ),
          const LocaleToggleButton(),
          const AppMenuButton(),
          IconButton(
            key: const Key('own-chapter-edit'),
            tooltip: l10n.editAction,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/own/chapters/$chapterId/edit'),
          ),
          IconButton(
            key: const Key('own-chapter-delete'),
            tooltip: l10n.deleteAction,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _delete(context, ref),
          ),
        ],
      ),
      body: bundle.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (data) {
          if (data == null) return EmptyState(message: l10n.emptyChapters);
          return _OwnChapterBody(bundle: data);
        },
      ),
    );
  }
}

class _OwnChapterBody extends ConsumerWidget {
  const _OwnChapterBody({required this.bundle});

  final OwnChapterBundle bundle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = bundle.chapter;
    final siblings =
        ref.watch(ownChaptersForMasterProvider(c.masterId)).asData?.value ??
        const <UserChapter>[];
    final parent = siblings.where((s) => s.id == c.parentId).firstOrNull;
    final children = buildOwnChapterTree(siblings)
        .expand(_flatten)
        .where((item) => item.parentId == c.id)
        .toList();
    final masterName = _masterName(ref, c.masterId);
    final passage = PassageView(
      id: c.id,
      manuscriptId: kOwnWorkId,
      sortOrder: 0,
      chapterId: c.id,
      originalText: c.originalText,
      transcription: c.transcription,
      translation: c.translation,
    );
    final hasText = [
      c.originalText,
      c.transcription,
      c.translation,
    ].any((v) => (v ?? '').trim().isNotEmpty);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        Text(c.title, style: Theme.of(context).textTheme.headlineSmall),
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(top: 8),
            child: OwnSourceBadge(),
          ),
        ),
        const SizedBox(height: 8),
        if (masterName != null)
          InkWell(
            onTap: () => context.push('/masters/${c.masterId}'),
            child: Text(masterName),
          ),
        if (parent != null)
          TextButton(
            onPressed: () => context.push(
              '/sources/works/$kOwnWorkId/chapters/${parent.id}',
            ),
            child: Text(parent.title),
          ),
        const OwnSourceAttribution(),
        if (children.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            l10n.subchaptersTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final child in children)
            ChapterTreeTile(workId: kOwnWorkId, chapter: child),
        ],
        const SizedBox(height: 16),
        if (hasText)
          PassageCard(passage: passage, showOriginalText: true)
        else
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(l10n.emptyOwnChapter),
          ),
        if (bundle.images.isNotEmpty) ...[
          for (final img in bundle.images)
            OwnImageCard(bytes: Uint8List.fromList(img.bytes)),
        ],
        const SizedBox(height: 24),
        ChapterNotesPanel(chapterId: c.id),
      ],
    );
  }

  static Iterable<ChapterListItem> _flatten(ChapterListItem item) sync* {
    yield item;
    for (final child in item.children) {
      yield* _flatten(child);
    }
  }

  String? _masterName(WidgetRef ref, String masterId) {
    final own = ref.watch(ownMasterProvider(masterId)).asData?.value;
    if (own != null) return own.name;
    return ref.watch(masterDetailProvider(masterId)).asData?.value?.name;
  }
}

/// A local image in the same card frame as catalog scans; tap to zoom.
class OwnImageCard extends StatelessWidget {
  const OwnImageCard({super.key, required this.bytes});

  final Uint8List bytes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      key: const Key('own-image-card'),
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => showDialog<void>(
              context: context,
              builder: (ctx) => Dialog.fullscreen(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: InteractiveViewer(
                        maxScale: 6,
                        child: Center(child: Image.memory(bytes)),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton.filledTonal(
                        tooltip: l10n.closeAction,
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 420),
              child: SizedBox(
                width: double.infinity,
                child: Image.memory(bytes, fit: BoxFit.contain),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 4, 12, 10),
            child: OwnSourceAttribution(),
          ),
        ],
      ),
    );
  }
}
