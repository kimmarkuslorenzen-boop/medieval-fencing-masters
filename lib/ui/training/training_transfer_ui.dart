import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/own/own_sources_io.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

String _fieldLabel(AppLocalizations l10n, String field) => switch (field) {
  'id' => 'ID',
  'stableId' => 'stabile ID',
  'name' => 'Name',
  'master' => l10n.localeName == 'de' ? 'Meister' : 'master',
  'chapter' => l10n.localeName == 'de' ? 'Kapitel' : 'chapter',
  'source' => l10n.localeName == 'de' ? 'Quelle' : 'source',
  'license' => l10n.localeName == 'de' ? 'Lizenz' : 'licence',
  'lang' => l10n.localeName == 'de' ? 'Sprache' : 'language',
  _ => field,
};

/// Export: overview + confirm, then the system share sheet (native) or a
/// download (web). Nothing is written without this confirmation.
Future<void> exportTraining(
  BuildContext context,
  WidgetRef ref,
  TrainingSelection selection, {
  VoidCallback? onExported,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final lang = ref.read(localeLangProvider);
  final plan = await TrainingExporter(ref.read(trainingRepositoryProvider))
      .plan(selection, lang: lang);
  if (!context.mounted) return;
  final choice = await showDialog<_ExportChoice>(
    context: context,
    builder: (ctx) => _ExportConfirmDialog(plan: plan),
  );
  if (choice == null) return;
  final includeImages = choice.includeImages;
  final exportedBy = choice.sender;
  try {
    final json = const JsonEncoder.withIndent('  ').convert(
      TrainingExporter.buildJson(
        plan,
        includeUserImages: includeImages,
        includePoses: choice.includePoses,
        includeSessions: choice.includeSessions,
        exportedBy: exportedBy,
      ),
    );
    final bytes = Uint8List.fromList(utf8.encode(json));
    final name = TrainingExporter.fileName(DateTime.now());
    if (!kIsWeb) {
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(bytes, mimeType: 'application/json', name: name),
          ],
          fileNameOverrides: [name],
          subject: name,
        ),
      );
    } else {
      await FilePicker.saveFile(
        fileName: name,
        bytes: bytes,
        mimeType: 'application/json',
      );
    }
    onExported?.call();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          l10n.trainingExportDone(plan.blockCount, plan.techniqueCount),
        ),
      ),
    );
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

/// "Importieren" in the folder list: pick a local .json (works offline).
Future<void> pickAndImportFile(BuildContext context, WidgetRef ref) async {
  final files = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: const ['json'],
  );
  if (files.isEmpty || !context.mounted) return;
  final f = files.first;
  final bytes = await f.xFile.readAsBytes();
  if (!context.mounted) return;
  await handleOpenedFile(context, ref, bytes: bytes, fileName: f.name);
}

String rejectReason(AppLocalizations l10n, String reason) {
  if (reason == 'not-json') return l10n.importReasonNotJson;
  if (reason == 'wrong-format') return l10n.importReasonWrongFormat;
  if (reason == 'newer-version') return l10n.importReasonNewer;
  return l10n.importReasonInvalid(reason.replaceFirst('invalid:', ''));
}

/// Entry for files picked in the app or opened with the app from the
/// system: hema-training -> training import, hema-own-sources -> the
/// existing own-sources import, anything else -> clear rejection.
Future<void> handleOpenedFile(
  BuildContext context,
  WidgetRef ref, {
  required Uint8List bytes,
  required String fileName,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  String text;
  try {
    text = utf8.decode(bytes);
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.importRejected(l10n.importReasonNotJson))),
    );
    return;
  }
  switch (detectTransferFile(text)) {
    case TransferFileKind.ownSources:
      await importOwnSourcesText(
        context,
        ProviderScope.containerOf(context, listen: false),
        text,
      );
      return;
    case TransferFileKind.unknown:
      String reason = 'wrong-format';
      try {
        jsonDecode(text);
      } catch (_) {
        reason = 'not-json';
      }
      messenger.showSnackBar(
        SnackBar(
          key: const Key('import-rejected'),
          content: Text(l10n.importRejected(rejectReason(l10n, reason))),
        ),
      );
      return;
    case TransferFileKind.training:
      break;
  }
  TrainingImportPreview preview;
  try {
    preview = TrainingImporter.parse(text);
  } on TrainingFileException catch (e) {
    messenger.showSnackBar(
      SnackBar(
        key: const Key('import-rejected'),
        content: Text(l10n.importRejected(rejectReason(l10n, e.reason))),
      ),
    );
    return;
  }
  if (!context.mounted) return;
  await _confirmTrainingImport(context, ref, preview, fileName);
}

Future<void> _confirmTrainingImport(
  BuildContext context,
  WidgetRef ref,
  TrainingImportPreview preview,
  String fileName,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.of(context);
  final repo = ref.read(trainingRepositoryProvider);
  final db = ref.read(hemaDatabaseProvider);
  final sync = ref.read(trainingSyncControllerProvider.notifier);
  final ownFolders = (await repo.listFolders())
      .where((f) => !f.isImported)
      .toList();
  if (!context.mounted) return;
  final date = DateFormat('dd.MM.yyyy').format(DateTime.now());
  final looseName = l10n.importLooseFolderName(date);
  final from = (preview.exportedBy?.trim().isNotEmpty ?? false)
      ? preview.exportedBy!.trim()
      : fileName;
  final selection = await showDialog<_ImportChoice>(
    context: context,
    builder: (ctx) => TrainingImportDialog(
      preview: preview,
      from: from,
      looseName: looseName,
      ownFolders: ownFolders,
    ),
  );
  if (selection == null) return;
  final result = await TrainingImporter(db, repo).apply(
    preview,
    importedFrom: from,
    looseFolderBaseName: looseName,
    looseTargetFolderId: selection.looseTarget,
    selection: selection.selection,
  );
  sync.sync();
  messenger.showSnackBar(
    SnackBar(
      key: const Key('training-import-done'),
      content: Text(
        l10n.importDoneTraining(result.blocks, result.placeholders),
      ),
    ),
  );
  final open = result.folderIds.isNotEmpty
      ? result.folderIds.first
      : result.looseTargetFolderId;
  if (open != null) router.go('/training/folders/$open');
}

class _ImportChoice {
  const _ImportChoice(this.selection, this.looseTarget);

  final TrainingImportSelection selection;
  final String? looseTarget;
}

/// Import overview: what the file contains, with a checkbox per folder,
/// for loose blocks, own photos and the training history.
class TrainingImportDialog extends StatefulWidget {
  const TrainingImportDialog({
    super.key,
    required this.preview,
    required this.from,
    required this.looseName,
    this.ownFolders = const [],
  });

  final TrainingImportPreview preview;
  final String from;
  final String looseName;
  final List<FolderSummary> ownFolders;

  @override
  State<TrainingImportDialog> createState() => _TrainingImportDialogState();
}

class _TrainingImportDialogState extends State<TrainingImportDialog> {
  late final Set<int> folders = {
    for (var i = 0; i < widget.preview.folders.length; i++) i,
  };
  bool loose = true;
  bool images = true;
  bool sessions = true;
  String? target; // null = new "Import vom" folder

  TrainingImportSelection get selection => TrainingImportSelection(
    folderIndexes: folders,
    looseBlocks: loose,
    images: images,
    sessions: sessions,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final preview = widget.preview;
    return AlertDialog(
      key: const Key('import-preview-dialog'),
      title: Text(l10n.importPreviewTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.importPreviewSummary(
                preview.folders.length,
                preview.looseBlocks.length,
                widget.from,
              ),
              key: const Key('import-summary'),
            ),
            const SizedBox(height: 8),
            Text(l10n.importPickHint),
            for (final (i, f) in preview.folders.indexed)
              CheckboxListTile(
                key: Key('import-folder-$i'),
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: folders.contains(i),
                onChanged: (v) => setState(
                  () => v == true ? folders.add(i) : folders.remove(i),
                ),
                title: Text(f.name),
                subtitle: Text(l10n.folderBlockCount(f.blocks.length)),
              ),
            if (preview.looseBlocks.isNotEmpty)
              CheckboxListTile(
                key: const Key('import-loose'),
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: loose,
                onChanged: (v) => setState(() => loose = v ?? false),
                title: Text(l10n.importLooseBlocks(preview.looseBlocks.length)),
              ),
            if (preview.imageCount == 0 && preview.photosNotIncluded)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.importNoImagesInFile,
                  key: const Key('import-no-images'),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            if (preview.imageCount > 0)
              CheckboxListTile(
                key: const Key('import-images'),
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: images,
                onChanged: (v) => setState(() => images = v ?? false),
                title: Text(l10n.importImages(preview.imageCount)),
              ),
            if (preview.sessionCount > 0)
              CheckboxListTile(
                key: const Key('import-sessions'),
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: sessions,
                onChanged: (v) => setState(() => sessions = v ?? false),
                title: Text(l10n.importSessions(preview.sessionCount)),
              ),
            const SizedBox(height: 8),
            Text(l10n.importPreviewHint),
            if (preview.looseBlocks.isNotEmpty && loose) ...[
              const SizedBox(height: 12),
              Text(l10n.importLooseTarget),
              DropdownButton<String?>(
                key: const Key('import-loose-target'),
                isExpanded: true,
                value: target,
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(l10n.importLooseNewFolder(widget.looseName)),
                  ),
                  for (final f in widget.ownFolders)
                    DropdownMenuItem<String?>(
                      value: f.folder.id,
                      child: Text(f.folder.name),
                    ),
                ],
                onChanged: (v) => setState(() => target = v),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('import-confirm'),
          onPressed: selection.isEmptyFor(preview)
              ? null
              : () => Navigator.pop(context, _ImportChoice(selection, target)),
          child: Text(l10n.importAction2),
        ),
      ],
    );
  }
}

/// Sorted for the picker: last used on top (imported views are read-only
/// and therefore not offered as a target).
List<FolderSummary> pickerFolders(List<FolderSummary> all) =>
    all.where((f) => !f.isImported).toList()
      ..sort(TrainingRepository.compareFoldersForList);

class _ExportChoice {
  const _ExportChoice(
    this.includeImages,
    this.sender, {
    this.includePoses = false,
    this.includeSessions = false,
  });

  final bool includeImages;
  final bool includePoses;
  final bool includeSessions;
  final String sender;
}

class _ExportConfirmDialog extends StatefulWidget {
  const _ExportConfirmDialog({required this.plan});

  final TrainingExportPlan plan;

  @override
  State<_ExportConfirmDialog> createState() => _ExportConfirmDialogState();
}

class _ExportConfirmDialogState extends State<_ExportConfirmDialog> {
  final _sender = TextEditingController();
  bool includeImages = false;
  // Pose drawings show no people or places; on by default as before, but
  // now with a visible switch of their own (S1).
  bool includePoses = true;
  bool includeSessions = false;

  @override
  void dispose() {
    _sender.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final plan = widget.plan;
    final ctx = context;
    return AlertDialog(
      key: const Key('export-confirm-dialog'),
      title: Text(l10n.exportConfirmTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.exportConfirmSummary(
                plan.folderCount,
                plan.blockCount,
                plan.techniqueCount,
              ),
              key: const Key('export-summary'),
              style: Theme.of(ctx).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Text(l10n.exportAttributionNote),
            const SizedBox(height: 4),
            Text(l10n.exportScansNote),
            if (plan.excluded.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.exportExcludedTitle,
                style: TextStyle(color: Theme.of(ctx).colorScheme.error),
              ),
              for (final e in plan.excluded)
                Text(
                  '• ${l10n.exportExcludedItem(e.folderName == null ? e.name : '${e.name} (${e.folderName})', e.missing.map((f) => _fieldLabel(l10n, f)).join(', '))}',
                  key: Key('export-excluded-${e.name}'),
                ),
            ],
            if (plan.poseCount > 0)
              SwitchListTile(
                key: const Key('export-poses'),
                contentPadding: EdgeInsets.zero,
                value: includePoses,
                onChanged: (v) => setState(() => includePoses = v),
                title: Text(l10n.exportPoses(plan.poseCount)),
                subtitle: Text(l10n.exportPosesHint),
              ),
            if (plan.userImageCount > 0)
              SwitchListTile(
                key: const Key('export-user-images'),
                contentPadding: EdgeInsets.zero,
                value: includeImages,
                onChanged: (v) => setState(() => includeImages = v),
                title: Text(l10n.exportUserImages(plan.userImageCount)),
                subtitle: Text(l10n.exportUserImagesHint),
              ),
            if (plan.sessionCount > 0)
              CheckboxListTile(
                key: const Key('export-sessions'),
                contentPadding: EdgeInsets.zero,
                value: includeSessions,
                onChanged: (v) => setState(() => includeSessions = v ?? false),
                title: Text(l10n.exportSessions(plan.sessionCount)),
                subtitle: Text(l10n.exportSessionsHint),
              ),
            TextField(
              controller: _sender,
              decoration: InputDecoration(labelText: l10n.exportSenderLabel),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('export-confirm'),
          onPressed: plan.isEmpty
              ? null
              : () => Navigator.pop(
                  ctx,
                  _ExportChoice(
                    includeImages,
                    _sender.text,
                    includePoses: includePoses && plan.poseCount > 0,
                    includeSessions: includeSessions,
                  ),
                ),
          child: Text(kIsWeb ? l10n.exportSaveAction : l10n.exportShareAction),
        ),
      ],
    );
  }
}
