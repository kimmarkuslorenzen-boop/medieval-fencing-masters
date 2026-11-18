import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:url_launcher/url_launcher.dart';

class WorkDetailScreen extends ConsumerWidget {
  const WorkDetailScreen({super.key, required this.workId});

  final String workId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(workDetailProvider(workId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.workDetailTitle)),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (data) {
          if (data == null) return EmptyState(message: l10n.emptyWorks);
          final w = data.work;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(w.title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              if (w.masterName != null) Text(w.masterName!),
              if (w.dating != null) Text('${l10n.datingLabel}: ${w.dating}'),
              if (w.shelfmark != null)
                Text('${l10n.shelfmarkLabel}: ${w.shelfmark}'),
              if (w.description != null && w.description!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(w.description!),
              ],
              if (w.attribution != null)
                AttributionWidget(attribution: w.attribution!),
              if (data.exemplars.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l10n.scanLinksTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final e in data.exemplars)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.photo_library_outlined),
                      title: Text(
                        [
                          if (e.archiveName != null) e.archiveName!,
                          if (e.shelfmark != null) e.shelfmark!,
                        ].where((s) => s.isNotEmpty).join(' · '),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (e.isPrimary) Text(l10n.primaryExemplar),
                          if (e.licenseCode != null)
                            Text('${l10n.licenseLabel}: ${e.licenseCode}'),
                          if (e.attribution != null)
                            AttributionWidget(
                              attribution: e.attribution!,
                              compact: true,
                            ),
                        ],
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.open_in_new),
                      onTap: () {
                        final uri = Uri.tryParse(e.url);
                        if (uri != null) {
                          launchUrl(uri, mode: LaunchMode.externalApplication);
                        }
                      },
                    ),
                  ),
              ],
              const SizedBox(height: 16),
              Text(
                l10n.passagesTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (data.passages.isEmpty) Text(l10n.emptyPassages),
              for (final p in data.passages)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (p.folioLabel.isNotEmpty)
                          Text(
                            '${l10n.folioLabel} ${p.folioLabel}',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        if (p.text != null) ...[
                          const SizedBox(height: 6),
                          Text(p.text!),
                        ],
                        if (p.attribution != null)
                          AttributionWidget(
                            attribution: p.attribution!,
                            compact: true,
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
