import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/routing/source_links.dart';
import 'package:hema_app/data/local/database.dart' show TrainingBlockImage;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart'
    show prepareLocalImage;
import 'package:hema_app/ui/pose/pose_editor_screen.dart';
import 'package:hema_app/ui/pose/pose_png.dart';
import 'package:hema_app/ui/training/folder_actions.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';
import 'package:hema_app/ui/training/training_widgets.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

/// One block instance: its own note, private photos, the technique's
/// attribution and progress (progress lives on the technique).
class BlockDetailScreen extends ConsumerStatefulWidget {
  const BlockDetailScreen({
    super.key,
    required this.folderId,
    required this.blockId,
  });

  final String folderId;
  final String blockId;

  @override
  ConsumerState<BlockDetailScreen> createState() => _BlockDetailScreenState();
}

class _BlockDetailScreenState extends ConsumerState<BlockDetailScreen>
    with WidgetsBindingObserver {
  final _note = TextEditingController();
  final _picker = ImagePicker();
  Timer? _debounce;
  bool _bound = false;
  bool _savingImage = false;

  // Taken once: `ref` must not be needed while the screen is closing, or the
  // last typed note would be lost.
  late final TrainingRepository _repo;
  late final TrainingSyncController _sync;

  /// Pictures read straight from the database after an add/pose save, so the
  /// screen does not depend on the folder stream re-emitting in time.
  List<TrainingBlockImage>? _fresh;

  @override
  void initState() {
    super.initState();
    _repo = ref.read(trainingRepositoryProvider);
    _sync = ref.read(trainingSyncControllerProvider.notifier);
    WidgetsBinding.instance.addObserver(this);
  }

  /// Leaving the app (home button, app switcher) must not lose a note that
  /// is still waiting for its short save delay.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && (_debounce?.isActive ?? false)) {
      _debounce?.cancel();
      _saveNote();
    }
  }

  Future<void> _reloadImages() async {
    final fresh = await _repo.getBlock(widget.blockId);
    if (!mounted || fresh == null) return;
    setState(() => _fresh = fresh.images);
  }

  /// Stream pictures, replaced/extended by the freshly read ones (same id:
  /// the fresh bytes win, e.g. an edited pose).
  List<TrainingBlockImage> _imagesOf(BlockWithImages b) {
    final fresh = _fresh;
    if (fresh == null) return b.images;
    final byId = {for (final i in b.images) i.id: i};
    for (final i in fresh) {
      byId[i.id] = i;
    }
    final out = byId.values.toList()
      ..sort((a, c) => a.sortOrder.compareTo(c.sortOrder));
    return out;
  }

  /// Pictures the user just removed: hidden at once, before the database
  /// stream has re-emitted.
  final Set<String> _removed = {};

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    final pending = _debounce?.isActive ?? false;
    _debounce?.cancel();
    if (pending) _saveNote();
    _note.dispose();
    super.dispose();
  }

  void _saveNote() {
    final text = _note.text.trim();
    unawaited(
      _repo.updateBlockNote(widget.blockId, text.isEmpty ? null : text),
    );
  }

  void _onNote(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      _saveNote();
      unawaited(_sync.sync());
    });
  }

  Future<void> _deleteImage(String id) async {
    // Immediately gone from the screen; then the database (the stream
    // confirms), then the sync marks/removes the remote copy.
    setState(() => _removed.add(id));
    final repo = _repo;
    final sync = _sync;
    try {
      await repo.deleteBlockImage(id);
    } catch (e) {
      if (mounted) {
        setState(() => _removed.remove(id));
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
      return;
    }
    unawaited(sync.sync());
  }

  Future<void> _addImage() async {
    final l10n = AppLocalizations.of(context);
    var source = ImageSource.gallery;
    if (!kIsWeb) {
      final chosen = await showModalBottomSheet<ImageSource>(
        context: context,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(l10n.noteImageFromGallery),
                onTap: () => Navigator.pop(ctx, ImageSource.gallery),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(l10n.noteImageFromCamera),
                onTap: () => Navigator.pop(ctx, ImageSource.camera),
              ),
            ],
          ),
        ),
      );
      if (chosen == null) return;
      source = chosen;
    }
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 80,
      );
      if (file == null) return;
      setState(() => _savingImage = true);
      final prepared = await prepareLocalImage(await file.readAsBytes());
      final newId = await _repo.addBlockImage(
        widget.blockId,
        prepared.bytes,
        mimeType: prepared.mimeType,
      );
      await _reloadImages();
      if (mounted && !(_fresh ?? const []).any((i) => i.id == newId)) {
        // Written but not readable again: say so instead of showing nothing.
        throw 'Das Bild wurde nicht gespeichert.';
      }
      unawaited(_sync.sync());
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _savingImage = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final detail = ref.watch(trainingFolderProvider(widget.folderId));
    final progress = ref.watch(techniqueProgressProvider).asData?.value ?? {};
    // `.value` keeps the last folder while a later emission failed.
    final d = detail.value;
    if (detail.isLoading && d == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    BlockWithImages? block;
    for (final b in d?.blocks ?? const <BlockWithImages>[]) {
      if (b.block.id == widget.blockId) block = b;
    }
    if (d == null || block == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(message: l10n.blockDeleted),
      );
    }
    final b = block;
    final readOnly = d.isImported;
    if (!_bound) {
      _note.text = b.block.note ?? '';
      _bound = true;
    }
    final p = b.block.techniqueId == null
        ? null
        : progress[b.block.techniqueId];
    final canOpen =
        b.block.techniqueOrigin == TechniqueOrigin.catalog &&
        b.block.techniqueId != null;
    final canOpenPage =
        b.block.techniqueOrigin == TechniqueOrigin.passage &&
        b.block.passageId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.blockDetailTitle),
        actions: [
          IconButton(
            key: const Key('block-share'),
            tooltip: l10n.shareThis,
            icon: const Icon(Icons.ios_share),
            onPressed: () => exportTraining(
              context,
              ref,
              TrainingSelection(blockIds: {widget.blockId}),
            ),
          ),
          if (!readOnly)
            BlockMenuButton(
              blockId: b.block.id,
              folderId: widget.folderId,
              name: blockTitle(l10n, b),
              index: d.blocks.indexWhere((x) => x.block.id == b.block.id),
              count: d.blocks.length,
              onDeleted: () =>
                  context.go('/training/folders/${widget.folderId}'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(blockTitle(l10n, b), style: theme.textTheme.headlineSmall),
          if (b.block.techniqueOriginalName != null &&
              b.block.techniqueOriginalName != b.block.techniqueName)
            Text(
              b.block.techniqueOriginalName!,
              style: theme.textTheme.titleSmall?.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          const SizedBox(height: 6),
          BlockAttributionLine(block: b),
          if (b.block.workTitle != null && !b.isPassage)
            Text(b.block.workTitle!),
          if (b.isPlaceholder)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                b.isPassage
                    ? l10n.blockPassageMissing
                    : l10n.blockPlaceholderHint,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          if (p != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '${l10n.progressOnTechnique}: ${l10n.sessionProgressLine(p.timesTrained, p.lastTrainedAt == null ? '–' : DateFormat.yMMMd(l10n.localeName).format(p.lastTrainedAt!.toLocal()))}',
              ),
            ),
          if (canOpen)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const Key('block-open-technique'),
                // Nested under this block: "back" returns here.
                onPressed: () => context.push(
                  trainingSourceLocation(
                    widget.folderId,
                    widget.blockId,
                    '/sources/techniques/${b.block.techniqueId}',
                  )!,
                ),
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.blockOpenTechnique),
              ),
            ),
          if (canOpenPage)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const Key('block-open-page'),
                onPressed: () async {
                  final router = GoRouter.of(context);
                  final route = await ref
                      .read(trainingRepositoryProvider)
                      .readerRouteForPassage(b.block.passageId!);
                  if (route == null) return;
                  router.push(
                    trainingSourceLocation(
                          widget.folderId,
                          widget.blockId,
                          route,
                        ) ??
                        route,
                  );
                },
                icon: const Icon(Icons.auto_stories_outlined),
                label: Text(l10n.blockOpenPage),
              ),
            ),
          const SizedBox(height: 16),
          TextField(
            key: const Key('block-note'),
            controller: _note,
            readOnly: readOnly,
            minLines: 3,
            maxLines: 10,
            onChanged: readOnly ? null : _onNote,
            decoration: InputDecoration(
              labelText: l10n.blockNoteLabel,
              hintText: l10n.blockNoteHint,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(Icons.lock_outline, size: 18),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.blockOwnImages,
                  key: const Key('block-images-label'),
                  style: theme.textTheme.titleSmall,
                ),
              ),
            ],
          ),
          // Own pictures and poses are the user's private additions; they
          // are allowed on imported (read-only) blocks as well.
          Wrap(
            spacing: 4,
            children: [
              TextButton.icon(
                key: const Key('block-add-image'),
                onPressed: _savingImage ? null : _addImage,
                icon: _savingImage
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add_photo_alternate_outlined),
                label: Text(l10n.blockAddImage),
              ),
              TextButton.icon(
                key: const Key('block-pose'),
                onPressed: () async {
                  final saved = await openPoseEditor(
                    context,
                    BlockPoseTarget(b.block.id),
                    subtitle: blockTitle(l10n, b),
                  );
                  if (saved) await _reloadImages();
                },
                icon: const Icon(Icons.accessibility_new),
                label: Text(l10n.poseButton),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final img in _imagesOf(b))
                if (!_removed.contains(img.id))
                  Stack(
                    key: ValueKey('block-image-${img.id}'),
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(
                          img.bytes,
                          key: ValueKey('block-image-bytes-${img.id}'),
                          width: 140,
                          height: 140,
                          fit: BoxFit.cover,
                          gaplessPlayback: false,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: IconButton.filledTonal(
                          key: Key('block-image-delete-${img.id}'),
                          iconSize: 18,
                          tooltip: l10n.deleteNoteImage,
                          icon: const Icon(Icons.close),
                          onPressed: () => _deleteImage(img.id),
                        ),
                      ),
                      if (readPoseJson(img.bytes) != null)
                        Positioned(
                          left: 0,
                          top: 0,
                          child: IconButton.filledTonal(
                            key: Key('block-image-edit-${img.id}'),
                            iconSize: 18,
                            tooltip: l10n.poseEdit,
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () async {
                              final saved = await openPoseEditor(
                                context,
                                BlockPoseTarget(b.block.id),
                                subtitle: blockTitle(l10n, b),
                                editImageId: img.id,
                                editImageBytes: img.bytes,
                              );
                              if (saved) await _reloadImages();
                            },
                          ),
                        ),
                    ],
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
