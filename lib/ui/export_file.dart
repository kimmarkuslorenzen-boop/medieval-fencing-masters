import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

/// A file name without path characters and with the .json ending; falls
/// back to [fallback] when nothing usable was typed.
String cleanExportFileName(String typed, String fallback) {
  var name = typed.trim().replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1f]'), '-');
  name = name.replaceAll(RegExp(r'\.json$', caseSensitive: false), '').trim();
  name = name.replaceAll(RegExp(r'^\.+'), '').trim();
  if (name.isEmpty) return fallback;
  return '$name.json';
}

enum _Delivery { share, save }

class _ExportTarget {
  const _ExportTarget(this.delivery, this.name);
  final _Delivery delivery;
  final String name;
}

/// Asks for the file name (default [defaultName]) and whether to share the
/// file or save it on the device. Then hands the file over.
/// Returns false when cancelled (nothing was written).
///
/// Android's share sheet has no "save on device", iOS' has "Save to Files"
/// but always used the generated name: so both choices are offered here.
Future<bool> deliverExportFile(
  BuildContext context, {
  required Uint8List bytes,
  required String defaultName,
}) async {
  final target = await showDialog<_ExportTarget>(
    context: context,
    builder: (ctx) => _ExportFileDialog(defaultName: defaultName),
  );
  if (target == null) return false;
  if (target.delivery == _Delivery.share && !kIsWeb) {
    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(
            bytes,
            mimeType: 'application/json',
            name: target.name,
          ),
        ],
        fileNameOverrides: [target.name],
        subject: target.name,
      ),
    );
    return true;
  }
  final saved = await FilePicker.saveFile(
    fileName: target.name,
    bytes: bytes,
    mimeType: 'application/json',
  );
  if (saved == null && !kIsWeb) return false;
  return true;
}

class _ExportFileDialog extends StatefulWidget {
  const _ExportFileDialog({required this.defaultName});

  final String defaultName;

  @override
  State<_ExportFileDialog> createState() => _ExportFileDialogState();
}

class _ExportFileDialogState extends State<_ExportFileDialog> {
  late final _ctrl = TextEditingController(
    text: widget.defaultName.replaceAll(RegExp(r'\.json$'), ''),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _done(_Delivery d) => Navigator.pop(
    context,
    _ExportTarget(d, cleanExportFileName(_ctrl.text, widget.defaultName)),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Localizations.localeOf(context).languageCode == 'en';
    return AlertDialog(
      key: const Key('export-file-dialog'),
      title: Text(en ? 'Export file' : 'Exportdatei'),
      content: TextField(
        key: const Key('export-file-name'),
        controller: _ctrl,
        autofocus: true,
        decoration: InputDecoration(
          labelText: en ? 'File name' : 'Dateiname',
          suffixText: '.json',
        ),
        onSubmitted: (_) => _done(kIsWeb ? _Delivery.save : _Delivery.share),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        if (!kIsWeb)
          OutlinedButton(
            key: const Key('export-file-share'),
            onPressed: () => _done(_Delivery.share),
            child: Text(l10n.exportShareAction),
          ),
        FilledButton(
          key: const Key('export-file-save'),
          onPressed: () => _done(_Delivery.save),
          child: Text(
            kIsWeb
                ? l10n.exportSaveAction
                : (en ? 'Save on device' : 'Auf Gerät speichern'),
          ),
        ),
      ],
    );
  }
}
