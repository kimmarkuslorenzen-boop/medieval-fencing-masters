import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/local/own_sources_tree.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';
import 'package:hema_app/ui/widgets/own_source_badge.dart';
import 'package:image_picker/image_picker.dart';

const _newMasterValue = '__new_master__';

/// Create or edit a user chapter in the regular light app style.
class OwnChapterEditorScreen extends ConsumerStatefulWidget {
  const OwnChapterEditorScreen({
    super.key,
    this.chapterId,
    this.initialMasterId,
    this.initialParentId,
  });

  final String? chapterId;
  final String? initialMasterId;
  final String? initialParentId;

  bool get isEdit => chapterId != null;

  @override
  ConsumerState<OwnChapterEditorScreen> createState() =>
      _OwnChapterEditorScreenState();
}

class _OwnChapterEditorScreenState
    extends ConsumerState<OwnChapterEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _original = TextEditingController();
  final _transcription = TextEditingController();
  final _translation = TextEditingController();
  final _newMaster = TextEditingController();
  final _picker = ImagePicker();

  String? _masterId;
  String? _parentId;
  final List<OwnImageDraft> _images = [];
  bool _loading = true;
  bool _saving = false;
  bool _addingImage = false;

  /// The picture being read and scaled right now. Saving waits for it, so
  /// a chapter is never stored without the picture just added (H7).
  Future<void>? _imageJob;

  @override
  void initState() {
    super.initState();
    _masterId = widget.initialMasterId;
    _parentId = widget.initialParentId;
    _load();
  }

  Future<void> _load() async {
    final id = widget.chapterId;
    if (id != null) {
      final repo = ref.read(ownSourcesRepositoryProvider);
      final c = await repo.getChapter(id);
      final imgs = await repo.imagesFor(id);
      if (c != null) {
        _title.text = c.title;
        _original.text = c.originalText ?? '';
        _transcription.text = c.transcription ?? '';
        _translation.text = c.translation ?? '';
        _masterId = c.masterId;
        _parentId = c.parentId;
        _images
          ..clear()
          ..addAll([
            for (final i in imgs)
              OwnImageDraft(
                id: i.id,
                bytes: Uint8List.fromList(i.bytes),
                mimeType: i.mimeType,
              ),
          ]);
      }
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    _title.dispose();
    _original.dispose();
    _transcription.dispose();
    _translation.dispose();
    _newMaster.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final l10n = AppLocalizations.of(context);
    ImageSource? source = ImageSource.gallery;
    if (!kIsWeb) {
      source = await showModalBottomSheet<ImageSource>(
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
    }
    if (source == null) return;
    // Created once a file is chosen: on the web a cancelled picker may
    // never answer, and saving must not wait for that.
    Completer<void>? done;
    try {
      final file = await _picker.pickImage(source: source, imageQuality: 85);
      if (file == null || !mounted) return;
      done = Completer<void>();
      _imageJob = done.future;
      setState(() => _addingImage = true);
      final prepared = await prepareLocalImage(await file.readAsBytes());
      if (!mounted) return;
      setState(
        () => _images.add(
          OwnImageDraft(bytes: prepared.bytes, mimeType: prepared.mimeType),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (done != null) {
        done.complete();
        if (identical(_imageJob, done.future)) _imageJob = null;
      }
      if (mounted) setState(() => _addingImage = false);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    final repo = ref.read(ownSourcesRepositoryProvider);
    try {
      // H7: finish the picture that is still being processed first.
      final job = _imageJob;
      if (job != null) await job;
      if (!mounted) return;
      var masterId = _masterId;
      if (masterId == _newMasterValue) {
        final m = await repo.createMaster(_newMaster.text);
        masterId = m.id;
      }
      final saved = await repo.saveChapter(
        id: widget.chapterId,
        masterId: masterId!,
        parentId: _parentId,
        title: _title.text,
        originalText: _original.text,
        transcription: _transcription.text,
        translation: _translation.text,
        images: List.of(_images),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.ownChapterSaved)));
      final target = '/sources/works/$kOwnWorkId/chapters/${saved.id}';
      if (widget.isEdit) {
        context.pop();
      } else {
        context.pushReplacement(target);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final official = ref.watch(mastersProvider).asData?.value ?? const [];
    final own =
        ref.watch(ownMastersProvider).asData?.value ?? const <UserMaster>[];

    final masterItems = <DropdownMenuItem<String>>[
      for (final m in official)
        DropdownMenuItem(value: m.id, child: Text(m.name)),
      for (final m in own)
        DropdownMenuItem(
          value: m.id,
          child: Text('${m.name} · ${l10n.ownSourceBadge}'),
        ),
      DropdownMenuItem(
        value: _newMasterValue,
        child: Text(l10n.newMasterOption),
      ),
    ];
    final knownIds = {for (final i in masterItems) i.value};
    final masterValue = knownIds.contains(_masterId) ? _masterId : null;

    final chapterRows = (_masterId == null || _masterId == _newMasterValue)
        ? const <UserChapter>[]
        : ref.watch(ownChaptersForMasterProvider(_masterId!)).asData?.value ??
              const <UserChapter>[];
    final excluded = <String>{
      if (widget.chapterId != null) widget.chapterId!,
      if (widget.chapterId != null)
        ...ownDescendantIds(chapterRows, widget.chapterId!),
    };
    final parentOptions = chapterRows
        .where((c) => !excluded.contains(c.id))
        .toList();
    final parentValue = parentOptions.any((c) => c.id == _parentId)
        ? _parentId
        : null;

    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      alignLabelWithHint: true,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? l10n.editOwnChapterTitle : l10n.newOwnChapterTitle,
        ),
        actions: [
          TextButton(
            key: const Key('own-chapter-save-top'),
            onPressed: _saving || _loading || _addingImage ? null : _save,
            child: Text(l10n.save),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: OwnSourceBadge(),
                  ),
                  const OwnSourceAttribution(),
                  const SizedBox(height: 16),
                  KeyedSubtree(
                    key: const Key('own-master-field'),
                    child: DropdownButtonFormField<String>(
                      key: ValueKey(
                        'own-master-${masterItems.length}-$masterValue',
                      ),
                      initialValue: masterValue,
                      isExpanded: true,
                      decoration: deco(l10n.ownMasterField),
                      items: masterItems,
                      validator: (v) => v == null ? l10n.requiredField : null,
                      onChanged: (v) => setState(() {
                        _masterId = v;
                        _parentId = null;
                      }),
                    ),
                  ),
                  if (_masterId == _newMasterValue) ...[
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const Key('own-new-master-field'),
                      controller: _newMaster,
                      decoration: deco(l10n.newMasterNameField),
                      textCapitalization: TextCapitalization.words,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.requiredField
                          : null,
                    ),
                  ],
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    key: ValueKey(
                      'own-parent-field-$_masterId-${parentOptions.length}',
                    ),
                    initialValue: parentValue,
                    isExpanded: true,
                    decoration: deco(l10n.parentChapterField),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(l10n.noParentOption),
                      ),
                      for (final c in parentOptions)
                        DropdownMenuItem<String?>(
                          value: c.id,
                          child: Text(c.title, overflow: TextOverflow.ellipsis),
                        ),
                    ],
                    onChanged: (v) => setState(() => _parentId = v),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('own-title-field'),
                    controller: _title,
                    decoration: deco(l10n.chapterTitleField),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.requiredField
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('own-original-field'),
                    controller: _original,
                    decoration: deco(l10n.originalTextField),
                    minLines: 3,
                    maxLines: 12,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('own-transcription-field'),
                    controller: _transcription,
                    decoration: deco(l10n.transcriptionField),
                    minLines: 4,
                    maxLines: 16,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('own-translation-field'),
                    controller: _translation,
                    decoration: deco(l10n.translationField),
                    minLines: 4,
                    maxLines: 16,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.imagesField,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_images.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (var i = 0; i < _images.length; i++)
                          Stack(
                            key: ValueKey('own-image-thumb-$i'),
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.memory(
                                  _images[i].bytes,
                                  width: 112,
                                  height: 112,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: IconButton.filledTonal(
                                  tooltip: l10n.deleteNoteImage,
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(Icons.close, size: 18),
                                  onPressed: () =>
                                      setState(() => _images.removeAt(i)),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  const SizedBox(height: 8),
                  if (_addingImage) const LinearProgressIndicator(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      key: const Key('own-add-image'),
                      onPressed: _addingImage ? null : _pickImage,
                      icon: const Icon(Icons.add_photo_alternate_outlined),
                      label: Text(l10n.addNoteImage),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    key: const Key('own-chapter-save'),
                    onPressed: _saving || _addingImage ? null : _save,
                    icon: const Icon(Icons.check),
                    label: Text(l10n.save),
                  ),
                ],
              ),
            ),
    );
  }
}
