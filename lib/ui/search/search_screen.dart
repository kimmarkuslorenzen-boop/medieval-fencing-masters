import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hema_app/ui/widgets/own_source_badge.dart';
import 'package:hema_app/ui/masters/masters_list_screen.dart'
    show openSearchHitOn;
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/theme/text_kinds.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.initialQuery});

  final String? initialQuery;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _controller;
  Timer? _debounce;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery ?? '';
    _controller = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _query = value.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final asyncResults = _query.isEmpty
        ? const AsyncValue<SearchResults>.data(SearchResults(query: ''))
        : ref.watch(searchResultsProvider(_query));
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          decoration: InputDecoration(
            hintText: l10n.searchHintFull,
            border: InputBorder.none,
          ),
          onChanged: _onChanged,
          onSubmitted: (v) {
            _debounce?.cancel();
            setState(() => _query = v.trim());
          },
        ),
      ),
      body: asyncResults.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            EmptyState(message: e.toString(), icon: Icons.search_off),
        data: (results) {
          if (_query.isEmpty) {
            return EmptyState(
              message: l10n.searchEmptyPrompt,
              icon: Icons.search,
            );
          }
          if (results.isEmpty) {
            return EmptyState(
              message: l10n.searchNoResults(_query),
              icon: Icons.search_off,
            );
          }
          return ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              if (results.masters.isNotEmpty) ...[
                Text(
                  '${l10n.mastersSection} (${results.masters.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final hit in results.masters)
                  _HitCard(hit: hit, query: results.query),
                const SizedBox(height: 16),
              ],
              if (results.works.isNotEmpty) ...[
                Text(
                  '${l10n.worksSection} (${results.works.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final hit in results.works)
                  _HitCard(hit: hit, query: results.query),
                const SizedBox(height: 16),
              ],
              if (results.chapters.isNotEmpty) ...[
                Text(
                  '${l10n.chaptersSection} (${results.chapters.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final hit in results.chapters)
                  _HitCard(hit: hit, query: results.query),
                const SizedBox(height: 16),
              ],
              if (results.techniques.isNotEmpty) ...[
                Text(
                  '${l10n.techniquesSection} (${results.techniques.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final hit in results.techniques)
                  _HitCard(hit: hit, query: results.query),
                const SizedBox(height: 16),
              ],
              if (results.passages.isNotEmpty) ...[
                Text(
                  '${l10n.passagesTitle} (${results.passages.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final hit in results.passages)
                  _HitCard(hit: hit, query: results.query),
              ],
              const TextKindLegend(),
            ],
          );
        },
      ),
    );
  }
}

class _HitCard extends StatelessWidget {
  const _HitCard({required this.hit, required this.query});

  final SearchHit hit;
  final String query;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: ListTile(
        title: hit.isOwn
            ? Row(
                key: Key('own-search-hit-${hit.id}'),
                children: [
                  Flexible(child: Text(hit.title)),
                  const SizedBox(width: 8),
                  const OwnSourceBadge(compact: true),
                ],
              )
            : Text(hit.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hit.kind == SearchHitKind.passage &&
                (hit.workTitle != null || (hit.folio ?? '').isNotEmpty))
              Text(
                [
                  if (hit.workTitle != null) hit.workTitle!,
                  if ((hit.folio ?? '').isNotEmpty)
                    '${l10n.folioLabel} ${hit.folio}',
                ].join(' · '),
              ),
            if (hit.subtitle != null) Text(hit.subtitle!),
            if (hit.snippet.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _HighlightedSnippet(
                  text: hit.snippet,
                  query: query,
                  kind: TextKinds.forTranslation(
                    isAiGenerated: hit.isAiGenerated,
                    reviewStatus: hit.reviewStatus,
                  ),
                ),
              ),
            if (hit.attribution != null)
              AttributionWidget(attribution: hit.attribution!, compact: true),
          ],
        ),
        isThreeLine: true,
        onTap: () => _openHit(context, hit),
      ),
    );
  }
}

/// "/search" is a full-screen route above the tab shell. Pushing a catalog
/// page from there would build the shell a second time (same navigator
/// keys): the page flashes, then only the background is left and the tabs no
/// longer react. So the search page closes first and the hit is opened from
/// the shell page below it, where the tab bar stays intact.
void _openHit(BuildContext context, SearchHit hit) {
  final router = GoRouter.of(context);
  if (router.canPop()) router.pop();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    openSearchHitOn(router, hit);
  });
}

class _HighlightedSnippet extends StatelessWidget {
  const _HighlightedSnippet({
    required this.text,
    required this.query,
    this.kind = TextKind.reviewed,
  });

  final TextKind kind;
  final String text;
  final String query;

  @override
  Widget build(BuildContext context) {
    final base = TextKinds.style(context, kind);
    final highlight = base?.copyWith(
      fontWeight: FontWeight.w700,
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
    );
    final q = query.trim();
    if (q.isEmpty) {
      return Text(
        text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: base,
      );
    }
    final re = RegExp(RegExp.escape(q), caseSensitive: false, unicode: true);
    final spans = <TextSpan>[];
    var start = 0;
    for (final m in re.allMatches(text)) {
      if (m.start > start) {
        spans.add(TextSpan(text: text.substring(start, m.start)));
      }
      spans.add(TextSpan(text: m.group(0), style: highlight));
      start = m.end;
    }
    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }
    if (spans.isEmpty) {
      return Text(
        text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: base,
      );
    }
    return Text.rich(
      TextSpan(style: base, children: spans),
      maxLines: 4,
      overflow: TextOverflow.ellipsis,
    );
  }
}
