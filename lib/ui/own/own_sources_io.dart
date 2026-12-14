import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:share_plus/share_plus.dart';

enum OwnExportMode { saveFile, share }

String ownExportFileName(DateTime now) {
  String two(int v) => v.toString().padLeft(2, '0');
  return 'hema-eigene-quellen-${now.year}${two(now.month)}${two(now.day)}'
      '-${two(now.hour)}${two(now.minute)}.json';
}

/// Export own masters/chapters. Web: browser download. Android: system
/// "save as" dialog or the share sheet.
Future<void> exportOwnSources(
  BuildContext context,
  WidgetRef ref, {
  OwnExportMode mode = OwnExportMode.saveFile,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = ref.read(ownSourcesRepositoryProvider);
  try {
    final masters = await repo.listMasters();
    final chapters = await repo.listChapters();
    final notes = await repo.countNotes();
    if (masters.isEmpty && chapters.isEmpty && notes == 0) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.nothingToExport)));
      return;
    }
    final official = ref.read(mastersProvider).asData?.value ?? const [];
    final json = await repo.exportJsonString(
      officialMasterNames: {for (final m in official) m.id: m.name},
    );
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
          l10n.exportDoneNotes(masters.length, chapters.length, notes),
        ),
      ),
    );
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Future<void> importOwnSources(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  try {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (files.isEmpty) return;
    final bytes = await files.first.xFile.readAsBytes();
    final result = await ref
        .read(ownSourcesRepositoryProvider)
        .importJsonString(utf8.decode(bytes));
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          l10n.importDone(result.added, result.updated, result.skipped),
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
    void run(Future<void> Function(BuildContext) action) {
      // Keep a context that outlives the sheet for the snack bars.
      final root = Navigator.of(context, rootNavigator: true).context;
      onDone?.call();
      action(root);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          key: const Key('import-own-sources'),
          leading: const Icon(Icons.upload_file_outlined),
          title: Text(l10n.importAction),
          subtitle: Text(l10n.importActionHint),
          onTap: () => run((c) => importOwnSources(c, ref)),
        ),
        ListTile(
          key: const Key('export-own-sources'),
          leading: const Icon(Icons.download_outlined),
          title: Text(l10n.exportAction),
          subtitle: Text(l10n.exportActionHint),
          onTap: () => run((c) => exportOwnSources(c, ref)),
        ),
        if (!kIsWeb)
          ListTile(
            key: const Key('share-own-sources'),
            leading: const Icon(Icons.share_outlined),
            title: Text(l10n.shareAction),
            onTap: () =>
                run((c) => exportOwnSources(c, ref, mode: OwnExportMode.share)),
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
