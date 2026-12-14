import 'package:flutter/widgets.dart';
import 'package:hema_app/ui/pose/pose_host.dart';

Widget buildPoseView({
  required void Function(PoseHostController) onCreated,
  required void Function(PoseMessage) onMessage,
}) => const SizedBox.shrink();
