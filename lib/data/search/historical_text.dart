/// Normalization and query expansion for Early New High German / fencing
/// vocabulary so FTS5 prefix search can find hau/hauw, u/v, umlauts, etc.
class HistoricalText {
  const HistoricalText();

  /// Lower-case, trim, and fold common typographic variants.
  String canonicalize(String input) {
    var s = input.toLowerCase().trim();
    s = s.replaceAll('ß', 'ss');
    s = s.replaceAll('ä', 'ae').replaceAll('ö', 'oe').replaceAll('ü', 'ue');
    s = s.replaceAll('á', 'a').replaceAll('à', 'a').replaceAll('â', 'a');
    s = s.replaceAll('é', 'e').replaceAll('è', 'e').replaceAll('ê', 'e');
    s = s.replaceAll('í', 'i').replaceAll('ó', 'o').replaceAll('ú', 'u');
    s = s.replaceAll(RegExp(r'[^\w]+', unicode: true), ' ');
    return s.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Variant tokens for a single word (no prefix star).
  Set<String> expandToken(String raw) {
    final out = <String>{};
    final base = canonicalize(raw);
    if (base.isEmpty) return out;
    for (final part in base.split(' ')) {
      if (part.isEmpty) continue;
      _addFamily(out, part);
    }
    // Also keep a lightly cleaned original (umlauts preserved) for FTS unicode61.
    final lightly = raw
        .toLowerCase()
        .replaceAll(RegExp(r'[^\wÄÖÜäöüß\-]+', unicode: true), ' ')
        .trim();
    for (final part in lightly.split(RegExp(r'\s+'))) {
      if (part.isNotEmpty) out.add(part);
    }
    return out;
  }

  void _addFamily(Set<String> out, String token) {
    final variants = <String>{token};

    // Umlaut compression and expansion (ae <-> ä already folded in canonicalize
    // to ae; also emit the umlaut form for unicode61).
    variants.add(token.replaceAll('ae', 'ä'));
    variants.add(token.replaceAll('oe', 'ö'));
    variants.add(token.replaceAll('ue', 'ü'));
    variants.add(token.replaceAll('ss', 'ß'));

    // hau / hauw (and mid-word, e.g. zornhau)
    final hauExpanded = <String>{};
    for (final v in variants) {
      hauExpanded.add(v);
      if (v.endsWith('hauw')) {
        hauExpanded.add('${v.substring(0, v.length - 1)}'); // hau
      } else if (v.endsWith('hau')) {
        hauExpanded.add('${v}w');
      }
      // internal "hauw" / "hau" already covered at end of compounds
    }
    variants.addAll(hauExpanded);

    // u <-> v (common in ENHG orthography), applied globally per token
    final uv = <String>{};
    for (final v in variants) {
      uv.add(v);
      if (v.contains('u')) uv.add(v.replaceAll('u', 'v'));
      if (v.contains('v')) uv.add(v.replaceAll('v', 'u'));
    }
    variants.addAll(uv);

    // leading c <-> k (Kreutz / Creutz)
    final ck = <String>{};
    for (final v in variants) {
      ck.add(v);
      if (v.startsWith('k')) ck.add('c${v.substring(1)}');
      if (v.startsWith('c') && v.length > 1) ck.add('k${v.substring(1)}');
    }
    variants.addAll(ck);

    // tz / z (Kreutz / Kreuz)
    final tz = <String>{};
    for (final v in variants) {
      tz.add(v);
      if (v.contains('tz')) tz.add(v.replaceAll('tz', 'z'));
      if (v.contains('z') && !v.contains('tz')) {
        tz.add(v.replaceAll('z', 'tz'));
      }
    }
    variants.addAll(tz);

    for (final v in variants) {
      final cleaned = v.trim();
      if (cleaned.length >= 2) out.add(cleaned);
    }
  }

  /// Text stored in the FTS index: original plus expanded variants.
  String indexDocument(String original) {
    final tokens = <String>{};
    final raw = original.trim();
    if (raw.isEmpty) return '';
    tokens.add(raw);
    tokens.add(canonicalize(raw));
    for (final word in raw.split(RegExp(r'\s+'))) {
      tokens.addAll(expandToken(word));
    }
    return tokens.where((t) => t.isNotEmpty).join(' ');
  }

  /// FTS5 MATCH query with prefix search and OR-grouped variants.
  /// Tokens are AND-ed; variants of the same token are OR-ed.
  String ftsQuery(String raw) {
    final words = raw
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '""';
    final groups = <String>[];
    for (final word in words) {
      final variants = expandToken(word);
      if (variants.isEmpty) continue;
      final parts =
          variants
              .map(_sanitizeFtsToken)
              .where((t) => t.isNotEmpty)
              .map((t) => '$t*')
              .toSet()
              .toList()
            ..sort();
      if (parts.isEmpty) continue;
      if (parts.length == 1) {
        groups.add(parts.single);
      } else {
        groups.add('(${parts.join(' OR ')})');
      }
    }
    if (groups.isEmpty) return '""';
    return groups.join(' AND ');
  }

  String _sanitizeFtsToken(String token) {
    // FTS5 bare tokens cannot contain quotes or boolean operators.
    return token.replaceAll(RegExp(r'[^A-Za-zÄÖÜäöüß0-9\-]'), '');
  }

  /// First window around a case-insensitive match of [query] in [text].
  SearchSnippet snippet(String text, String query, {int radius = 80}) {
    if (text.isEmpty) {
      return const SearchSnippet(text: '', start: 0, length: 0);
    }
    final lower = text.toLowerCase();
    final needles = expandToken(query).toList()
      ..add(query.toLowerCase())
      ..add(canonicalize(query));
    int best = -1;
    int needleLen = 0;
    for (final n in needles) {
      if (n.isEmpty) continue;
      final i = lower.indexOf(n.toLowerCase());
      if (i >= 0 && (best < 0 || i < best)) {
        best = i;
        needleLen = n.length;
      }
    }
    // Prefix fallback: start of a word beginning with the query
    if (best < 0) {
      final q = canonicalize(query);
      if (q.isNotEmpty) {
        final re = RegExp(
          r'\b' + RegExp.escape(q),
          caseSensitive: false,
          unicode: true,
        );
        // Search also in a folded copy
        final folded = canonicalize(text);
        final m = re.firstMatch(folded);
        if (m != null) {
          // Approximate index in the original by scanning words
          best = _approxIndex(text, m.start, folded);
          needleLen = q.length;
        }
      }
    }
    if (best < 0) {
      final excerpt = text.length <= radius * 2
          ? text
          : '${text.substring(0, radius * 2).trim()}…';
      return SearchSnippet(text: excerpt, start: 0, length: 0);
    }
    final start = (best - radius).clamp(0, text.length);
    final end = (best + needleLen + radius).clamp(0, text.length);
    final prefix = start > 0 ? '…' : '';
    final suffix = end < text.length ? '…' : '';
    final slice = text.substring(start, end).trim();
    final highlightAt = (best - start).clamp(0, slice.length);
    return SearchSnippet(
      text: '$prefix$slice$suffix',
      start: prefix.isEmpty ? highlightAt : highlightAt + 1,
      length: needleLen.clamp(0, slice.length),
    );
  }

  int _approxIndex(String original, int foldedStart, String folded) {
    if (foldedStart <= 0) return 0;
    final ratio = original.isEmpty ? 0.0 : foldedStart / folded.length;
    return (ratio * original.length).round().clamp(0, original.length);
  }
}

class SearchSnippet {
  const SearchSnippet({
    required this.text,
    required this.start,
    required this.length,
  });

  final String text;
  final int start;
  final int length;

  bool get hasHighlight =>
      length > 0 && start >= 0 && start + length <= text.length;
}
