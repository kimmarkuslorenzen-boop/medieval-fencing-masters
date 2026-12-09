/// Folio position inside a manuscript: leaf number and side (recto before
/// verso). Used to assign facsimile pages to chapters whose title ends with
/// a folio range such as "Dagger (9r – 18v, 38r – 38v)".
class FolioKey implements Comparable<FolioKey> {
  const FolioKey(this.number, this.side);

  final int number;

  /// 0 = recto, 1 = verso.
  final int side;

  static final _pattern = RegExp(r'^0*(\d+)\s*([rv])?$', caseSensitive: false);

  /// Parses "9r", "009v", "12". [defaultSide] applies when the side is
  /// missing (0 for a range start, 1 for a range end).
  static FolioKey? tryParse(String? text, {int defaultSide = 0}) {
    final m = _pattern.firstMatch((text ?? '').trim());
    if (m == null) return null;
    final side = switch (m.group(2)?.toLowerCase()) {
      'r' => 0,
      'v' => 1,
      _ => defaultSide,
    };
    return FolioKey(int.parse(m.group(1)!), side);
  }

  @override
  int compareTo(FolioKey other) {
    final c = number.compareTo(other.number);
    return c != 0 ? c : side.compareTo(other.side);
  }

  bool operator <=(FolioKey other) => compareTo(other) <= 0;

  bool operator >=(FolioKey other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) =>
      other is FolioKey && other.number == number && other.side == side;

  @override
  int get hashCode => Object.hash(number, side);

  @override
  String toString() => '$number${side == 0 ? 'r' : 'v'}';
}

class FolioRange {
  const FolioRange(this.start, this.end);

  final FolioKey start;
  final FolioKey end;

  bool contains(FolioKey k) => k >= start && k <= end;
}

/// Reads the folio ranges from the parenthesised suffix of a chapter title:
/// "Mounted fencing (41r – 45v, 46v)" -> [41r–45v, 46v–46v]. Titles without
/// such a suffix, or with unreadable parts, yield only the readable ranges.
List<FolioRange> parseFolioRanges(String? title) {
  final m = RegExp(r'\(([^()]*)\)\s*$').firstMatch((title ?? '').trim());
  if (m == null) return const [];
  final out = <FolioRange>[];
  for (final part in m.group(1)!.split(',')) {
    final ends = part.split(RegExp(r'\s*[–—-]\s*'));
    if (ends.isEmpty || ends.length > 2) continue;
    final a = FolioKey.tryParse(ends.first, defaultSide: 0);
    final b = ends.length == 2
        ? FolioKey.tryParse(ends.last, defaultSide: 1)
        : FolioKey.tryParse(ends.first, defaultSide: 1);
    if (a == null || b == null) continue;
    // A bare single leaf ("12") spans both sides.
    out.add(b >= a ? FolioRange(a, b) : FolioRange(b, a));
  }
  return out;
}
