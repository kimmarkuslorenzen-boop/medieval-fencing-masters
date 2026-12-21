import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:share_plus/share_plus.dart';

enum OwnExportMode { saveFile, share }

String ownExportFileName(DateTime now) {
  String two(int v) => v.toString().padLeft(2, '0');
  return 'hema-eigene-quellen-${now.year}${two(now.month)}${two(now.day)}'
      '-${two(now.hour)}${two(now.minute)}.json';
}

/// Checkbox dialog with the four parts of own content. Parts the source
/// does not contain are shown greyed out. Null = cancelled.
Future<OwnExportOptions?> showOwnPartsDialog(
  BuildContext context, {
  required String title,
  required String hint,
  required String confirmLabel,
  required OwnFilePreview preview,
}) {
  final l10n = AppLocalizations.of(context);
  final images = preview.images > 0;
  final notes = preview.notesWithText > 0;
  final own = preview.hasOwnMasters;
  final add = preview.hasAdditions;
  var o = OwnExportOptions(
    notes: notes,
    images: images,
    ownMasters: own,
    additions: add,
  );
  return showDialog<OwnExportOptions>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        Widget box(
          String key,
          String label,
          String sub,
          bool enabled,
          bool value,
          OwnExportOptions Function(bool v) apply,
        ) => CheckboxListTile(
          key: Key('own-part-$key'),
          value: enabled && value,
          onChanged: enabled
              ? (v) => setState(() => o = apply(v ?? false))
              : null,
          title: Text(label),
          subtitle: Text(sub),
          dense: true,
          controlAffinity: ListTileControlAffinity.leading,
        );
        OwnExportOptions copy({bool? n, bool? i, bool? m, bool? a}) =>
            OwnExportOptions(
              notes: n ?? o.notes,
              images: i ?? o.images,
              ownMasters: m ?? o.ownMasters,
              additions: a ?? o.additions,
            );
        final names = preview.ownMasterNames.take(4).join(', ');
        final addNames = preview.additionMasterNames.take(4).join(', ');
        return AlertDialog(
          key: const Key('own-parts-dialog'),
          title: Text(title),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hint),
                  const SizedBox(height: 8),
                  box(
                    'notes',
                    l10n.ownPartNotes,
                    l10n.ownPartNotesSub(preview.notesWithText),
                    notes,
                    o.notes,
                    (v) => copy(n: v),
                  ),
                  box(
                    'images',
                    l10n.ownPartImages,
                    l10n.ownPartImagesSub(preview.images),
                    images,
                    o.images,
                    (v) => copy(i: v),
                  ),
                  box(
                    'own-masters',
                    l10n.ownPartOwnMasters,
                    [
                      l10n.ownPartOwnMastersSub(
                        preview.ownMasterNames.length,
                        preview.ownChapters,
                      ),
                      if (names.isNotEmpty) names,
                    ].join('\n'),
                    own,
                    o.ownMasters,
                    (v) => copy(m: v),
                  ),
                  box(
                    'additions',
                    l10n.ownPartAdditions,
                    [
                      l10n.ownPartAdditionsSub(
                        preview.additionChapters,
                        preview.additionNotes,
                      ),
                      if (addNames.isNotEmpty) addNames,
                    ].join('\n'),
                    add,
                    o.additions,
                    (v) => copy(a: v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              key: const Key('own-parts-confirm'),
              onPressed: o.any ? () => Navigator.pop(ctx, o) : null,
              child: Text(confirmLabel),
            ),
          ],
        );
      },
    ),
  );
}

/// Export own content after the part selection. Web: browser download.
/// Android: system "save as" dialog or the share sheet.
///
/// Takes the [ProviderContainer] (not a WidgetRef): the caller may be a
/// bottom sheet that is closed before the file dialog returns.
Future<void> exportOwnSources(
  BuildContext context,
  ProviderContainer container, {
  OwnExportMode mode = OwnExportMode.saveFile,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = container.read(ownSourcesRepositoryProvider);
  final official = container.read(mastersProvider).asData?.value ?? const [];
  final names = {for (final m in official) m.id: m.name};
  try {
    final preview = await repo.previewLocal(officialMasterNames: names);
    if (preview.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.nothingToExport)));
      return;
    }
    if (!context.mounted) return;
    final options = await showOwnPartsDialog(
      context,
      title: l10n.ownExportTitle,
      hint: l10n.ownExportHint,
      confirmLabel: l10n.exportConfirm,
      preview: preview,
    );
    if (options == null) return;
    final json = await repo.exportJsonString(
      officialMasterNames: names,
      options: options,
    );
    final written = OwnFilePreview.of(jsonDecode(json) as Map<String, dynamic>);
    final bytes = Uint8List.fromList(utf8.encode(json));
    final name = ownExportFileName(DateTime.now());
    if (mode == OwnExportMode.share && !kIsWeb) {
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
      final saved = await FilePicker.saveFile(
        fileName: name,
        bytes: bytes,
        mimeType: 'application/json',
      );
      if (saved == null && !kIsWeb) return;
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          l10n.exportDoneNotes(
            written.ownMasterNames.length,
            written.ownChapters + written.additionChapters,
            written.ownNotes + written.additionNotes,
          ),
        ),
      ),
    );
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

/// Pick a file, show what it contains, import the chosen parts.
Future<void> importOwnSources(
  BuildContext context,
  ProviderContainer container,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  try {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (files.isEmpty) return;
    final bytes = await files.first.xFile.readAsBytes();
    if (!context.mounted) return;
    await importOwnSourcesText(context, container, utf8.decode(bytes));
  } catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.importFailed(e.toString()))),
    );
  }
}

/// Overview + selection + import for an already read own-sources file
/// (picked in the app or opened with the app from the system).
Future<void> importOwnSourcesText(
  BuildContext context,
  ProviderContainer container,
  String text,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final repo = container.read(ownSourcesRepositoryProvider);
  try {
    final data = OwnSourcesRepository.parseFile(text);
    final preview = OwnFilePreview.of(data);
    if (preview.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.importFileEmpty)));
      return;
    }
    if (!context.mounted) return;
    final options = await showOwnPartsDialog(
      context,
      title: l10n.ownImportTitle,
      hint: l10n.ownImportHint,
      confirmLabel: l10n.importConfirm,
      preview: preview,
    );
    if (options == null) return;
    final r = await repo.importJson(data, options: options);
    messenger.showSnackBar(
      SnackBar(
        key: const Key('own-import-done'),
        content: Text(
          [
            l10n.importDoneMerge(r.added, r.merged, r.duplicated, r.skipped),
            if (r.imagesSkipped > 0) l10n.importImagesSkipped(r.imagesSkipped),
          ].join('\n'),
        ),
      ),
    );
  } catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.importFailed(e.toString()))),
    );
  }
}

/// Import/export entries, used in the Books bar sheet and in the account
/// area ("Daten").
class ImportExportTiles extends ConsumerWidget {
  const ImportExportTiles({super.key, this.onDone});

  /// Called before an action starts (e.g. to close a bottom sheet).
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    void run(Future<void> Function(BuildContext, ProviderContainer) action) {
      // Everything the action needs is taken before the sheet closes: a
      // context that outlives it (root navigator) and the provider
      // container instead of this widget's ref (crash "Using 'ref' when a
      // widget is about to or has been unmounted").
      final root = Navigator.of(context, rootNavigator: true).context;
      final container = ProviderScope.containerOf(context, listen: false);
      onDone?.call();
      action(root, container);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          key: const Key('import-own-sources'),
          leading: const Icon(Icons.upload_file_outlined),
          title: Text(l10n.importAction),
          subtitle: Text(l10n.importActionHint),
          onTap: () => run(importOwnSources),
        ),
        ListTile(
          key: const Key('export-own-sources'),
          leading: const Icon(Icons.download_outlined),
          title: Text(l10n.exportAction),
          subtitle: Text(l10n.exportActionHint),
          onTap: () => run(exportOwnSources),
        ),
        if (!kIsWeb)
          ListTile(
            key: const Key('share-own-sources'),
            leading: const Icon(Icons.share_outlined),
            title: Text(l10n.shareAction),
            onTap: () => run(
              (c, container) =>
                  exportOwnSources(c, container, mode: OwnExportMode.share),
            ),
          ),
      ],
    );
  }
}

Future<void> showImportExportSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx);
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            key: const Key('import-export-sheet'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text(
                  l10n.importExportTitle,
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
              ),
              ImportExportTiles(onDone: () => Navigator.of(ctx).pop()),
              const Divider(),
              ListTile(
                key: const Key('about-tile'),
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.aboutTitle),
                subtitle: Text(l10n.aboutVersion(kAppVersionName)),
                onTap: () {
                  Navigator.of(ctx).pop();
                  GoRouter.of(context).push('/about');
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    },
  );
}
