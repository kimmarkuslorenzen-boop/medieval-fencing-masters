import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/pose/pose_host.dart';
import 'package:hema_app/ui/pose/pose_png.dart';
import 'package:hema_app/ui/pose/pose_view_stub.dart'
    if (dart.library.io) 'package:hema_app/ui/pose/pose_view_io.dart'
    if (dart.library.js_interop) 'package:hema_app/ui/pose/pose_view_web.dart';

/// What the editor hands back on "Speichern": the PNG (with the pose JSON
/// embedded, see [embedPoseJson]) and the pose JSON itself.
class PoseResult {
  const PoseResult(this.png, this.poseJson);

  final Uint8List png;
  final String? poseJson;
}

/// Where a saved pose goes: always a private user picture, never a catalog
/// image.
sealed class PoseTarget {
  const PoseTarget();
}

class TechniquePoseTarget extends PoseTarget {
  const TechniquePoseTarget(this.techniqueId);
  final String techniqueId;
}

class BlockPoseTarget extends PoseTarget {
  const BlockPoseTarget(this.blockId);
  final String blockId;
}

/// Full-screen HEMA-Pose editor (bundled three.js page).
class PoseEditorScreen extends StatefulWidget {
  const PoseEditorScreen({
    super.key,
    this.initialPose,
    this.subtitle,
    this.viewBuilder,
  });

  final String? initialPose;
  final String? subtitle;

  /// Test seam; defaults to the platform view (WebView / iframe).
  final PoseViewBuilder? viewBuilder;

  @override
  State<PoseEditorScreen> createState() => _PoseEditorScreenState();
}

class _PoseEditorScreenState extends State<PoseEditorScreen> {
  PoseHostController? _host;
  bool _ready = false;
  bool _saving = false;
  Timer? _timeout;

  @override
  void dispose() {
    _timeout?.cancel();
    super.dispose();
  }

  void _onMessage(PoseMessage msg) {
    if (!mounted) return;
    switch (msg['type']) {
      case 'ready':
        setState(() => _ready = true);
        final pose = widget.initialPose;
        if (pose != null) unawaited(_host?.loadPose(pose));
      case 'saved':
        _timeout?.cancel();
        final png = decodePngDataUrl('${msg['png']}');
        if (png == null) {
          setState(() => _saving = false);
          return;
        }
        final pose = msg['pose'];
        final json = pose == null ? null : jsonEncodeSafe(pose);
        Navigator.of(
          context,
        ).pop(PoseResult(json == null ? png : embedPoseJson(png, json), json));
    }
  }

  Future<void> _save() async {
    final host = _host;
    if (host == null || _saving) return;
    setState(() => _saving = true);
    _timeout = Timer(const Duration(seconds: 8), () {
      if (mounted) setState(() => _saving = false);
    });
    await host.requestSave();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final view = (widget.viewBuilder ?? buildPoseView)(
      onCreated: (c) => _host = c,
      onMessage: _onMessage,
    );
    return Scaffold(
      key: const Key('pose-editor'),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.poseEditorTitle),
            if (widget.subtitle != null)
              Text(
                widget.subtitle!,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton.icon(
              key: const Key('pose-save'),
              onPressed: _ready && !_saving ? _save : null,
              icon: _saving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(l10n.poseSave),
            ),
          ),
        ],
      ),
      body: SafeArea(top: false, child: view),
    );
  }
}

String? jsonEncodeSafe(Object? v) {
  try {
    return jsonEncode(v);
  } catch (_) {
    return null;
  }
}

/// Opens the editor (starting from the latest pose saved on [target], if
/// any) and stores the PNG as a private picture under the target.
/// Returns true when a picture was saved.
Future<bool> openPoseEditor(
  BuildContext context,
  PoseTarget target, {
  String? subtitle,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  // Root navigator: full screen above the tab bar.
  final navigator = Navigator.of(context, rootNavigator: true);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final initial = await latestPoseJson(container, target);
  final result = await navigator.push<PoseResult>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) =>
          PoseEditorScreen(initialPose: initial, subtitle: subtitle),
    ),
  );
  if (result == null) return false;
  await savePoseImage(container, target, result.png);
  messenger.showSnackBar(
    SnackBar(key: const Key('pose-saved'), content: Text(l10n.poseSaved)),
  );
  return true;
}

/// The private picture: technique -> note image, block -> block photo.
Future<void> savePoseImage(
  ProviderContainer container,
  PoseTarget target,
  Uint8List png,
) async {
  switch (target) {
    case TechniquePoseTarget(:final techniqueId):
      await container
          .read(localNotesRepositoryProvider)
          .addImage(
            targetType: NoteTargets.technique,
            targetId: techniqueId,
            bytes: png,
            mimeType: 'image/png',
          );
    case BlockPoseTarget(:final blockId):
      await container
          .read(trainingRepositoryProvider)
          .addBlockImage(blockId, png, mimeType: 'image/png');
      container.read(trainingSyncControllerProvider.notifier).sync();
  }
}

/// Newest pose saved on [target] (read from the PNG chunk), for re-editing.
Future<String?> latestPoseJson(
  ProviderContainer container,
  PoseTarget target,
) async {
  final List<List<int>> images = switch (target) {
    TechniquePoseTarget(:final techniqueId) => [
      for (final i
          in (await container
                  .read(localNotesRepositoryProvider)
                  .get(NoteTargets.technique, techniqueId))
              .images)
        i.bytes,
    ],
    BlockPoseTarget(:final blockId) => [
      for (final i
          in (await container
                      .read(trainingRepositoryProvider)
                      .getBlock(blockId))
                  ?.images ??
              const [])
        i.bytes,
    ],
  };
  for (final bytes in images.reversed) {
    final json = readPoseJson(bytes);
    if (json != null) return json;
  }
  return null;
}
