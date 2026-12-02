import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';

/// Full-area spinner shown while the catalog is downloaded for the first
/// time (or a sync has not stored masters/books/chapters yet).
class CatalogLoadingView extends ConsumerWidget {
  const CatalogLoadingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final progress = ref.watch(catalogStatusProvider).progress;
    final total = progress?.tablesTotal ?? 0;
    final done = progress?.tablesDone ?? 0;
    final label = total > 0
        ? l10n.catalogLoadingProgress(done, total)
        : l10n.catalogLoading;
    return Center(
      key: const Key('catalog-loading'),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(strokeWidth: 3.5),
            ),
            const SizedBox(height: 20),
            Text(
              label,
              key: const Key('catalog-loading-label'),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.catalogLoadingHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (total > 0) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: 220,
                child: LinearProgressIndicator(
                  value: total == 0 ? null : done / total,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// What a catalog screen shows when its list is empty: a spinner while the
/// catalog is still loading, the sync error after a failed first sync, and
/// only otherwise the real "nothing here" [emptyMessage].
class CatalogEmptyOrLoading extends ConsumerWidget {
  const CatalogEmptyOrLoading({
    super.key,
    required this.emptyMessage,
    this.icon,
    this.refreshing = false,
  });

  final String emptyMessage;
  final IconData? icon;

  /// The list provider is re-querying (e.g. right after the catalog tables
  /// landed). Its stale empty value must not flash the empty state.
  final bool refreshing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final status = ref.watch(catalogStatusProvider);
    if (refreshing && status.load == CatalogLoad.ready) {
      return const CatalogLoadingView();
    }
    switch (status.load) {
      case CatalogLoad.loading:
        return const CatalogLoadingView();
      case CatalogLoad.failed:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmptyState(
                key: const Key('catalog-load-failed'),
                icon: Icons.cloud_off_outlined,
                message: '${l10n.syncFailed}: ${status.error ?? ''}',
              ),
              FilledButton.icon(
                onPressed: () =>
                    ref.read(syncControllerProvider.notifier).sync(),
                icon: const Icon(Icons.sync),
                label: Text(l10n.syncNow),
              ),
            ],
          ),
        );
      case CatalogLoad.ready:
        return EmptyState(message: emptyMessage, icon: icon);
    }
  }
}
