import 'dart:convert';
import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';
import 'package:hema_app/ui/pose/pose_host.dart';
import 'package:web/web.dart' as web;

/// Web: the bundled pose page in an iframe (same origin, offline asset).
/// Bridge: window.postMessage in both directions.
Widget buildPoseView({
  required void Function(PoseHostController) onCreated,
  required void Function(PoseMessage) onMessage,
}) => _PoseFrame(onCreated: onCreated, onMessage: onMessage);

class _PoseFrame extends StatefulWidget {
  const _PoseFrame({required this.onCreated, required this.onMessage});

  final void Function(PoseHostController) onCreated;
  final void Function(PoseMessage) onMessage;

  @override
  State<_PoseFrame> createState() => _PoseFrameState();
}

int _seq = 0;

class _Controller implements PoseHostController {
  _Controller(this.frame);

  final web.HTMLIFrameElement frame;

  void _post(Map<String, Object?> msg) =>
      frame.contentWindow?.postMessage(msg.jsify(), '*'.toJS);

  @override
  Future<void> requestSave() async =>
      _post({'target': 'hema-pose', 'cmd': 'save'});

  @override
  Future<void> loadPose(String json) async =>
      _post({'target': 'hema-pose', 'cmd': 'load', 'pose': json});
}

class _PoseFrameState extends State<_PoseFrame> {
  final String _viewType = 'hema-pose-${_seq++}';
  late final web.HTMLIFrameElement _frame;
  JSFunction? _listener;

  @override
  void initState() {
    super.initState();
    _frame = web.HTMLIFrameElement()
      ..src = 'assets/assets/pose/pose.html'
      ..style.border = '0'
      ..style.width = '100%'
      ..style.height = '100%'
      ..setAttribute('title', 'HEMA Pose');
    ui_web.platformViewRegistry.registerViewFactory(_viewType, (_) => _frame);
    _listener = ((web.MessageEvent e) {
      if (e.source != _frame.contentWindow) return;
      final data = e.data.dartify();
      if (data is Map && data['source'] == 'hema-pose') {
        widget.onMessage(jsonDecode(jsonEncode(data)) as Map<String, dynamic>);
      }
    }).toJS;
    web.window.addEventListener('message', _listener);
    widget.onCreated(_Controller(_frame));
  }

  @override
  void dispose() {
    if (_listener != null) {
      web.window.removeEventListener('message', _listener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => HtmlElementView(viewType: _viewType);
}
