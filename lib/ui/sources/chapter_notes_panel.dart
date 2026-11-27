import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/local/chapter_notes_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:image_picker/image_picker.dart';

/// Editable personal notes that sit under a chapter's texts and images.
/// Storage is local-only (Drift) and is never touched by catalog sync.
class ChapterNotesPanel extends ConsumerStatefulWidget {
  const ChapterNotesPanel({super.key, required this.chapterId});

  final String chapterId;

  @override
  ConsumerState<ChapterNotesPanel> createState() => _ChapterNotesPanelState();
}

class _ChapterNotesPanelState extends ConsumerState<ChapterNotesPanel> {
  final _controller = TextEditingController();
  final _picker = ImagePicker();
  Timer? _debounce;
  String? _boundChapterId;
  bool _dirty = false;
  bool _savingImage = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _bindIfNeeded(ChapterNoteBundle bundle) {
    if (_boundChapterId == widget.chapterId && _dirty) return;
    if (_boundChapterId == widget.chapterId &&
        _controller.text == bundle.body) {
      return;
    }
    _boundChapterId = widget.chapterId;
    _controller.text = bundle.body;
    _dirty = false;
  }

  void _onTextChanged(String value) {
    _dirty = true;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      await ref
          .read(chapterNotesRepositoryProvider)
          .saveBody(widget.chapterId, value);
      if (mounted) setState(() => _dirty = false);
    });
  }

  Future<void> _addImage(ImageSource source) async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = await _picker.pickImage(source: source, imageQuality: 85);
      if (file == null) return;
      setState(() => _savingImage = true);
      final raw = await file.readAsBytes();
      final prepared = await _prepareImage(raw);
      await ref.read(chapterNotesRepositoryProvider).addImage(
            chapterId: widget.chapterId,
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
    final asyncNote = ref.watch(chapterNoteProvider(widget.chapterId));
    final bundle = asyncNote.asData?.value;
    if (bundle != null) {
      _bindIfNeeded(bundle);
    }

    final fill = theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45);
    final ink = AppTheme.contrastingInk(
      fill,
      behind: theme.scaffoldBackgroundColor,
    );

    return KeyedSubtree(
      key: const Key('chapter-notes-panel'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          const SizedBox(height: 16),
          Text(
            l10n.personalNotes,
            key: const Key('chapter-notes-heading'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.notesSavedLocally,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          TextField(
            key: const Key('chapter-notes-field'),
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
          if (bundle != null && bundle.images.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final img in bundle.images)
                  _NoteImageThumb(
                    bytes: Uint8List.fromList(img.bytes),
                    onDelete: () => ref
                        .read(chapterNotesRepositoryProvider)
                        .deleteImage(img.id),
                    deleteLabel: l10n.deleteNoteImage,
                  ),
              ],
            ),
          const SizedBox(height: 8),
          if (_savingImage)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: LinearProgressIndicator(),
            ),
          OutlinedButton.icon(
            key: const Key('chapter-notes-add-image'),
            onPressed: _savingImage ? null : _confirmAddImage,
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: Text(l10n.addNoteImage),
          ),
          if (kIsWeb) ...[
            const SizedBox(height: 8),
            Text(
              l10n.noteImagesWebHint,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _PreparedImage {
  const _PreparedImage(this.bytes, this.mimeType);
  final Uint8List bytes;
  final String mimeType;
}

Future<_PreparedImage> _prepareImage(Uint8List raw, {int maxSide = 1280}) async {
  try {
    final probe = await ui.instantiateImageCodec(raw);
    final frame = await probe.getNextFrame();
    final src = frame.image;
    final longest = src.width > src.height ? src.width : src.height;
    if (longest <= maxSide) {
      src.dispose();
      return _PreparedImage(raw, 'image/jpeg');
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
    if (data == null) return _PreparedImage(raw, 'image/jpeg');
    return _PreparedImage(data.buffer.asUint8List(), 'image/png');
  } catch (_) {
    return _PreparedImage(raw, 'image/jpeg');
  }
}

class _NoteImageThumb extends StatelessWidget {
  const _NoteImageThumb({
    required this.bytes,
    required this.onDelete,
    required this.deleteLabel,
  });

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
            tooltip: deleteLabel,
            onPressed: onDelete,
            icon: const Icon(Icons.close, size: 18),
            visualDensity: VisualDensity.compact,
          ),
        ),
      ],
    );
  }
}
