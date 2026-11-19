import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

class MasterDetailScreen extends ConsumerWidget {
  const MasterDetailScreen({super.key, required this.masterId});

  final String masterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final master = ref.watch(masterDetailProvider(masterId));
    final works = ref.watch(worksForMasterProvider(masterId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.masterDetailTitle),
        actions: const [LocaleToggleButton()],
      ),
      body: master.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (m) {
          if (m == null) {
            return EmptyState(message: l10n.emptyMasters);
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              Text(m.name, style: Theme.of(context).textTheme.headlineSmall),
              if (m.lifeDates.isNotEmpty || m.traditionName != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 12),
                  child: Text(
                    [
                      if (m.lifeDates.isNotEmpty) m.lifeDates,
                      if (m.traditionName != null) m.traditionName!,
                    ].join(' · '),
                  ),
                ),
              if (m.bio != null && m.bio!.isNotEmpty) ...[
                Text(
                  l10n.biographyLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(m.bio!),
                const SizedBox(height: 12),
              ],
              if (m.attribution != null)
                AttributionWidget(attribution: m.attribution!, compact: true),
              const SizedBox(height: 16),
              Text(
                l10n.worksSection,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              works.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text(e.toString()),
                data: (items) {
                  if (items.isEmpty) {
                    return Text(l10n.emptyWorks);
                  }
                  return Column(
                    children: [
                      for (final w in items)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(w.title),
                          subtitle: Text(
                            [
                              if (w.dating != null) w.dating!,
                              if (w.shelfmark != null) w.shelfmark!,
                              '${w.passageCount}',
                            ].join(' · '),
                          ),
                          onTap: () => context.push('/sources/works/${w.id}'),
                        ),
                    ],
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
