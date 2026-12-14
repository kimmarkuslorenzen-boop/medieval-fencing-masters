import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hema_app/ui/pose/pose_host.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Android/iOS: the pose page from the app's assets in a WebView (offline,
/// three.js is bundled). Bridge: JavaScriptChannel `PoseBridge`.
Widget buildPoseView({
  required void Function(PoseHostController) onCreated,
  required void Function(PoseMessage) onMessage,
}) => _PoseWebView(onCreated: onCreated, onMessage: onMessage);

class _PoseWebView extends StatefulWidget {
  const _PoseWebView({required this.onCreated, required this.onMessage});

  final void Function(PoseHostController) onCreated;
  final void Function(PoseMessage) onMessage;

  @override
  State<_PoseWebView> createState() => _PoseWebViewState();
}

class _Controller implements PoseHostController {
  _Controller(this.web);

  final WebViewController web;

  @override
  Future<void> requestSave() => web.runJavaScript('window.hemaPose.save()');

  @override
  Future<void> loadPose(String json) =>
      web.runJavaScript('window.hemaPose.load(${jsonEncode(json)})');
}

class _PoseWebViewState extends State<_PoseWebView> {
  late final WebViewController _web = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setBackgroundColor(const Color(0xFFE8EEF5))
    ..addJavaScriptChannel(
      'PoseBridge',
      onMessageReceived: (m) {
        try {
          final data = jsonDecode(m.message);
          if (data is Map) widget.onMessage(Map<String, dynamic>.from(data));
        } catch (_) {}
      },
    )
    ..loadFlutterAsset('assets/pose/pose.html');

  @override
  void initState() {
    super.initState();
    widget.onCreated(_Controller(_web));
  }

  @override
  Widget build(BuildContext context) => WebViewWidget(
    controller: _web,
    // The page handles every touch itself (joint drag, orbit, pinch).
    gestureRecognizers: {
      Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
    },
  );
}
