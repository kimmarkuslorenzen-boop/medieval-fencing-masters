import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    if (masters.isEmpty && chapters.isEmpty) {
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
      SnackBar(content: Text(l10n.exportDone(masters.length, chapters.length))),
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
