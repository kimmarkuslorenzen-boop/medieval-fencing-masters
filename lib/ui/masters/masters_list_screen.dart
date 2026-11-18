import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

class MastersListScreen extends ConsumerWidget {
  const MastersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final masters = ref.watch(mastersProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mastersTitle),
        actions: const [SearchButton(), SyncActionButton(), AccountButton()],
      ),
      body: masters.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (items) {
          if (items.isEmpty) {
            return EmptyState(message: l10n.emptyMasters);
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final m = items[index];
              final years = [
                if (m.birth != null && m.birth!.isNotEmpty) m.birth,
                if (m.death != null && m.death!.isNotEmpty) m.death,
              ].join('–');
              return Card(
                child: ListTile(
                  title: Text(m.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (years.isNotEmpty || m.traditionName != null)
                        Text(
                          [
                            if (years.isNotEmpty) years,
                            if (m.traditionName != null) m.traditionName!,
                          ].join(' · '),
                        ),
                      if (m.attribution != null)
                        AttributionWidget(
                          attribution: m.attribution!,
                          compact: true,
                        ),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () => context.push('/masters/${m.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
