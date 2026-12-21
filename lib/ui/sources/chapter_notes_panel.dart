import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:hema_app/ui/pose/pose_editor_screen.dart';
import 'package:hema_app/ui/pose/pose_png.dart';
import 'package:image_picker/image_picker.dart';

/// Editable personal notes that sit under a chapter or technique.
/// Storage is local-only (Drift) and is never touched by catalog sync.
class LocalNotesPanel extends ConsumerStatefulWidget {
  const LocalNotesPanel({
    super.key,
    required this.targetType,
    required this.targetId,
    this.poseSubtitle,
  });

  const LocalNotesPanel.chapter({super.key, required String chapterId})
    : targetType = NoteTargets.chapter,
      targetId = chapterId,
      poseSubtitle = null;

  const LocalNotesPanel.technique({
    super.key,
    required String techniqueId,
    this.poseSubtitle,
  }) : targetType = NoteTargets.technique,
       targetId = techniqueId;

  final String targetType;
  final String targetId;

  /// Shown under the pose editor title (technique name).
  final String? poseSubtitle;

  @override
  ConsumerState<LocalNotesPanel> createState() => _LocalNotesPanelState();
}

/// Back-compat constructor used by chapter detail and existing tests.
class ChapterNotesPanel extends LocalNotesPanel {
  const ChapterNotesPanel({super.key, required String chapterId})
    : super(targetType: NoteTargets.chapter, targetId: chapterId);
}

class _LocalNotesPanelState extends ConsumerState<LocalNotesPanel> {
  final _controller = TextEditingController();
  final _picker = ImagePicker();
  late final LocalNotesRepository _repo;
  Timer? _debounce;
  String? _boundKey;
  bool _dirty = false;
  bool _savingImage = false;
  final Set<String> _removed = {};

  /// Text typed but not yet written, with the note it belongs to. Kept
  /// apart from [widget] so a pending save never lands on another note.
  ({String type, String id, String body})? _pending;

  /// Saves run one after another, in the order they were made.
  Future<void> _saveChain = Future.value();

  /// Start of the last text save. A database snapshot older than this
  /// (an emission that was already on its way) must not replace the text
  /// in the field (H1).
  DateTime? _savedFloor;

  String get _bindKey => '${widget.targetType}:${widget.targetId}';

  String get _keyPrefix => widget.targetType == NoteTargets.technique
      ? 'technique-notes'
      : 'chapter-notes';

  @override
  void initState() {
    super.initState();
    // Read once: dispose() still needs it to write the last keystrokes.
    _repo = ref.read(localNotesRepositoryProvider);
  }

  @override
  void didUpdateWidget(covariant LocalNotesPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetType != widget.targetType ||
        oldWidget.targetId != widget.targetId) {
      // Same panel, other note: write what belongs to the old one first.
      _flush();
      _dirty = false;
      _boundKey = null;
      _savedFloor = null;
    }
  }

  @override
  void dispose() {
    // H1: the last keystrokes used to be dropped when the panel closed
    // within the debounce delay.
    _flush();
    _controller.dispose();
    super.dispose();
  }

  void _bindIfNeeded(LocalNoteBundle bundle) {
    final sameNote = _boundKey == _bindKey;
    if (sameNote && (_dirty || _pending != null)) return;
    if (sameNote && _controller.text == bundle.body) return;
    final floor = _savedFloor;
    if (sameNote && floor != null) {
      final at = bundle.updatedAt;
      if (at == null || at.isBefore(floor)) return;
    }
    _boundKey = _bindKey;
    _controller.text = bundle.body;
    _dirty = false;
  }

  void _onTextChanged(String value) {
    _dirty = true;
    _pending = (type: widget.targetType, id: widget.targetId, body: value);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), _flush);
  }

  /// Writes the pending text now: after the debounce delay, before the
  /// panel switches to another note, and when it closes.
  Future<void> _flush() {
    _debounce?.cancel();
    _debounce = null;
    final pending = _pending;
    if (pending == null) return _saveChain;
    _pending = null;
    final started = DateTime.now().toUtc();
    _saveChain = _saveChain.then((_) async {
      try {
        await _repo.saveBody(pending.type, pending.id, pending.body);
      } catch (e) {
        if (!mounted) return;
        // Keep the text in the field and try again on the next keystroke.
        _pending ??= pending;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
        return;
      }
      if (!mounted) return;
      final sameNote =
          pending.type == widget.targetType && pending.id == widget.targetId;
      if (!sameNote) return;
      _savedFloor = started;
      // Only clean when nothing newer was typed meanwhile; otherwise the
      // next database snapshot would replace the newer text (H1).
      if (_pending == null && _controller.text == pending.body) {
        setState(() => _dirty = false);
      }
    });
    return _saveChain;
  }

  Future<void> _deleteImage(String id) async {
    setState(() => _removed.add(id));
    try {
      await ref.read(localNotesRepositoryProvider).deleteImage(id);
    } catch (e) {
      if (!mounted) return;
      setState(() => _removed.remove(id));
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _addImage(ImageSource source) async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = await _picker.pickImage(source: source, imageQuality: 85);
      if (file == null) return;
      setState(() => _savingImage = true);
      final raw = await file.readAsBytes();
      final prepared = await prepareLocalImage(raw);
      await ref
          .read(localNotesRepositoryProvider)
          .addImage(
            targetType: widget.targetType,
            targetId: widget.targetId,
            bytes: prepared.bytes,
            mimeType: prepared.mimeType,
          );
    } catch (e) {
      if (!mounted) return;
      final msg = kIsWeb ? l10n.noteImagesWebHint : e.toString();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } finally {
      if (mounted) setState(() => _savingImage = false);
    }
  }

  Future<void> _confirmAddImage() async {
    final l10n = AppLocalizations.of(context);
    if (kIsWeb) {
      await _addImage(ImageSource.gallery);
      return;
    }
    final source = await showModalBottomSheet<ImageSource>(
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
    if (source == null) return;
    await _addImage(source);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final asyncNote = ref.watch(
      localNoteProvider(NoteTarget(widget.targetType, widget.targetId)),
    );
    final bundle = asyncNote.asData?.value;
    if (bundle != null) {
      _bindIfNeeded(bundle);
    }

    final fill = theme.colorScheme.surfaceContainerHighest.withValues(
      alpha: 0.45,
    );
    final ink = AppTheme.contrastingInk(
      fill,
      behind: theme.scaffoldBackgroundColor,
    );

    return KeyedSubtree(
      key: Key('$_keyPrefix-panel'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          const SizedBox(height: 16),
          Text(
            l10n.personalNotes,
            key: Key('$_keyPrefix-heading'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(l10n.notesSavedLocally, style: theme.textTheme.bodySmall),
          const SizedBox(height: 10),
          TextField(
            key: Key('$_keyPrefix-field'),
            controller: _controller,
            minLines: 4,
            maxLines: 12,
            onChanged: _onTextChanged,
            style: theme.textTheme.bodyLarge?.copyWith(color: ink, height: 1.4),
            decoration: InputDecoration(
              hintText: l10n.notesHint,
              filled: true,
              fillColor: fill,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.ownImagesLabel,
            key: Key('$_keyPrefix-images-label'),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          if (bundle != null && bundle.images.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final img in bundle.images)
                  if (!_removed.contains(img.id))
                    _NoteImageThumb(
                      key: ValueKey('note-image-${img.id}'),
                      imageId: img.id,
                      bytes: Uint8List.fromList(img.bytes),
                      onDelete: () => _deleteImage(img.id),
                      deleteLabel: l10n.deleteNoteImage,
                      onEditPose:
                          widget.targetType == NoteTargets.technique &&
                              readPoseJson(img.bytes) != null
                          ? () => openPoseEditor(
                              context,
                              TechniquePoseTarget(widget.targetId),
                              subtitle: widget.poseSubtitle,
                              editImageId: img.id,
                              editImageBytes: img.bytes,
                            )
                          : null,
                      editLabel: l10n.poseEdit,
                    ),
              ],
            ),
          const SizedBox(height: 8),
          if (_savingImage)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: LinearProgressIndicator(),
            ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                key: Key('$_keyPrefix-add-image'),
                onPressed: _savingImage ? null : _confirmAddImage,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: Text(l10n.addNoteImage),
              ),
              if (widget.targetType == NoteTargets.technique)
                Tooltip(
                  message: l10n.poseButtonHint,
                  child: OutlinedButton.icon(
                    key: const Key('technique-pose'),
                    onPressed: () => openPoseEditor(
                      context,
                      TechniquePoseTarget(widget.targetId),
                      subtitle: widget.poseSubtitle,
                    ),
                    icon: const Icon(Icons.accessibility_new),
                    label: Text(l10n.poseButton),
                  ),
                ),
            ],
          ),
          if (kIsWeb) ...[
            const SizedBox(height: 8),
            Text(l10n.noteImagesWebHint, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}

class PreparedImage {
  const PreparedImage(this.bytes, this.mimeType);
  final Uint8List bytes;
  final String mimeType;
}

Future<PreparedImage> prepareLocalImage(
  Uint8List raw, {
  int maxSide = 1280,
}) async {
  try {
    final probe = await ui.instantiateImageCodec(raw);
    final frame = await probe.getNextFrame();
    final src = frame.image;
    final longest = src.width > src.height ? src.width : src.height;
    if (longest <= maxSide) {
      src.dispose();
      return PreparedImage(raw, 'image/jpeg');
    }
    final targetW = src.width >= src.height ? maxSide : null;
    final targetH = src.height > src.width ? maxSide : null;
    src.dispose();
    final codec = await ui.instantiateImageCodec(
      raw,
      targetWidth: targetW,
      targetHeight: targetH,
    );
    final scaled = await codec.getNextFrame();
    final data = await scaled.image.toByteData(format: ui.ImageByteFormat.png);
    scaled.image.dispose();
    if (data == null) return PreparedImage(raw, 'image/jpeg');
    return PreparedImage(data.buffer.asUint8List(), 'image/png');
  } catch (_) {
    return PreparedImage(raw, 'image/jpeg');
  }
}

class _NoteImageThumb extends StatelessWidget {
  const _NoteImageThumb({
    super.key,
    required this.imageId,
    required this.bytes,
    required this.onDelete,
    required this.deleteLabel,
    this.onEditPose,
    this.editLabel = '',
  });

  final String imageId;
  final VoidCallback? onEditPose;
  final String editLabel;

  final Uint8List bytes;
  final VoidCallback onDelete;
  final String deleteLabel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.memory(
            bytes,
            width: 112,
            height: 112,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: IconButton.filledTonal(
            key: Key('note-image-delete-$imageId'),
            tooltip: deleteLabel,
            onPressed: onDelete,
            icon: const Icon(Icons.close, size: 18),
            visualDensity: VisualDensity.compact,
          ),
        ),
        if (onEditPose != null)
          Positioned(
            top: 0,
            left: 0,
            child: IconButton.filledTonal(
              key: Key('note-image-edit-$imageId'),
              tooltip: editLabel,
              onPressed: onEditPose,
              icon: const Icon(Icons.edit_outlined, size: 18),
              visualDensity: VisualDensity.compact,
            ),
          ),
      ],
    );
  }
}
