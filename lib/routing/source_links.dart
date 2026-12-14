import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final _blockPrefix = RegExp(r'^/training/folders/([^/]+)/blocks/([^/]+)');

/// A catalog page ("/sources/…") opened from a training block lives under
/// that block ("/training/folders/<f>/blocks/<b>/technique/<id>", …), so
/// "back" returns to the block instead of walking up the catalog tree and
/// the Training tab stays selected. Null for locations without a twin.
String? trainingSourceLocation(
  String folderId,
  String blockId,
  String catalogLocation,
) {
  final uri = Uri.parse(catalogLocation);
  final s = uri.pathSegments;
  if (s.isEmpty || s.first != 'sources') return null;
  final base = '/training/folders/$folderId/blocks/$blockId';
  String? path;
  if (s.length == 3 && s[1] == 'techniques') {
    path = '$base/technique/${s[2]}';
  } else if (s.length == 3 && s[1] == 'works') {
    path = '$base/work/${s[2]}';
  } else if (s.length == 4 && s[1] == 'works' && s[3] == 'passages') {
    path = '$base/passages/${s[2]}';
  } else if (s.length == 5 && s[1] == 'works' && s[3] == 'chapters') {
    path = '$base/chapter/${s[2]}/${s[4]}';
  }
  if (path == null) return null;
  return uri.hasQuery ? '$path?${uri.query}' : path;
}

/// The location to open [catalogLocation] from the page at [current]:
/// inside a training block it is the nested twin, everywhere else the
/// catalog location itself.
String sourceLinkFrom(String current, String catalogLocation) {
  final m = _blockPrefix.firstMatch(current);
  if (m == null) return catalogLocation;
  return trainingSourceLocation(m.group(1)!, m.group(2)!, catalogLocation) ??
      catalogLocation;
}

/// [sourceLinkFrom] for the page of [context].
String sourceLink(BuildContext context, String catalogLocation) {
  String current;
  try {
    current = GoRouterState.of(context).uri.path;
  } catch (_) {
    return catalogLocation;
  }
  return sourceLinkFrom(current, catalogLocation);
}
