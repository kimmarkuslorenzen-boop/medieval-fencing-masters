import 'package:flutter/widgets.dart';

/// Message from the bundled pose page (assets/pose/pose.html).
typedef PoseMessage = Map<String, dynamic>;

/// Talks to the pose page: a WebView on Android/iOS, an iframe on web.
abstract class PoseHostController {
  /// Asks the page to render a PNG; answered by a `saved` message.
  Future<void> requestSave();

  /// Loads an earlier pose (JSON) into the page.
  Future<void> loadPose(String json);
}

typedef PoseViewBuilder = Widget Function({
  required void Function(PoseHostController) onCreated,
  required void Function(PoseMessage) onMessage,
});
