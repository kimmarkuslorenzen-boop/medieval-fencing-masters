import 'package:hema_app/data/repositories/content_models.dart';

/// Key under which techniques with the same original name are combined,
/// e.g. Meyer's three "Eisenport" entries (two long sword, one rapier).
String techniqueGroupKey(TechniqueListItem t) =>
    t.originalName.trim().toLowerCase();

/// Groups [items] by original name, keeping the order of first appearance.
/// Each inner list holds one entry, or several for a combined entry.
List<List<TechniqueListItem>> groupTechniquesByName(
  Iterable<TechniqueListItem> items,
) {
  final groups = <String, List<TechniqueListItem>>{};
  for (final t in items) {
    groups.putIfAbsent(techniqueGroupKey(t), () => []).add(t);
  }
  return groups.values.toList();
}

/// Distinct non-empty values in order of first appearance.
List<String> distinctValues(Iterable<String?> values) {
  final seen = <String>{};
  final out = <String>[];
  for (final v in values) {
    if (v == null || v.trim().isEmpty) continue;
    if (seen.add(v)) out.add(v);
  }
  return out;
}
