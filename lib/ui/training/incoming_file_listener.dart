import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';

/// Receives .json files opened/shared with the app on Android and routes
/// them via [handleOpenedFile] (training import, own-sources import, or a
/// clear rejection). No-op on web and other platforms.
class IncomingFileListener extends ConsumerStatefulWidget {
  const IncomingFileListener({super.key, required this.child});

  final Widget child;

  static const channel = MethodChannel('de.hema.app/open_file');

  @override
  ConsumerState<IncomingFileListener> createState() =>
      _IncomingFileListenerState();
}

class _IncomingFileListenerState extends ConsumerState<IncomingFileListener> {
  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  void initState() {
    super.initState();
    if (!_supported) return;
    IncomingFileListener.channel.setMethodCallHandler((call) async {
      if (call.method == 'fileOpened') _handle(call.arguments);
      return null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        final initial = await IncomingFileListener.channel
            .invokeMethod<Object?>('takeInitialFile');
        _handle(initial);
      } on MissingPluginException {
        // Not running inside MainActivity (tests).
      } on PlatformException {
        // Ignore: nothing to import.
      }
    });
  }

  @override
  void dispose() {
    if (_supported) IncomingFileListener.channel.setMethodCallHandler(null);
    super.dispose();
  }

  void _handle(Object? args) {
    if (args is! Map || !mounted) return;
    final bytes = args['bytes'];
    if (bytes is! Uint8List) return;
    final name = args['name']?.toString() ?? 'import.json';
    handleOpenedFile(context, ref, bytes: bytes, fileName: name);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
