import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

class SourcesHubScreen extends ConsumerWidget {
  const SourcesHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final works = ref.watch(worksProvider);
    final techniques = ref.watch(techniquesProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabSources),
        actions: const [LocaleToggleButton(), SearchButton(), SyncActionButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.worksSection,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          works.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text(e.toString()),
            data: (items) {
              if (items.isEmpty) return EmptyState(message: l10n.emptyWorks);
              return Column(
                children: [
                  for (final w in items)
                    Card(
                      child: ListTile(
                        title: Text(w.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              [
                                if (w.masterName != null) w.masterName!,
                                if (w.dating != null) w.dating!,
                                if (w.shelfmark != null) w.shelfmark!,
                                '${w.passageCount} ${l10n.passagesTitle}',
                              ].join(' · '),
                            ),
                            if (w.attribution != null)
                              AttributionWidget(
                                attribution: w.attribution!,
                                compact: true,
                              ),
                          ],
                        ),
                        isThreeLine: true,
                        onTap: () => context.push('/sources/works/${w.id}'),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            l10n.techniquesSection,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          techniques.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text(e.toString()),
            data: (items) {
              if (items.isEmpty) {
                return EmptyState(message: l10n.emptyTechniques);
              }
              final preview = items.take(8).toList();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final t in preview)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.originalName),
                      subtitle: Text(
                        [
                          t.modernName,
                          if (t.weaponName != null) t.weaponName!,
                          t.category,
                        ].join(' · '),
                      ),
                      onTap: () =>
                          context.push('/sources/techniques/${t.id}'),
                    ),
                  if (items.length > preview.length) ...[
                    const SizedBox(height: 8),
                    FilledButton.tonal(
                      onPressed: () => context.push('/sources/techniques'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      child: Text(l10n.seeAllTechniques),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
