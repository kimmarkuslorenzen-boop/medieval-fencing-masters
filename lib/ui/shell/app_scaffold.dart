import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';

class AppScaffold extends ConsumerWidget {
  const AppScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final config = ref.watch(appConfigProvider);
    final sync = ref.watch(syncControllerProvider);

    return Scaffold(
      body: Column(
        children: [
          if (!config.isConfigured)
            MaterialBanner(
              content: Text(l10n.configMissing),
              actions: const [SizedBox.shrink()],
            ),
          if (sync.hasError)
            MaterialBanner(
              content: Text('${l10n.syncFailed}: ${sync.error}'),
              actions: [
                TextButton(
                  onPressed: () =>
                      ref.read(syncControllerProvider.notifier).sync(force: true),
                  child: Text(l10n.syncNow),
                ),
              ],
            ),
          Expanded(child: navigationShell),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: l10n.tabMasters,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: l10n.tabSources,
          ),
          NavigationDestination(
            icon: const Icon(Icons.sports_martial_arts_outlined),
            selectedIcon: const Icon(Icons.sports_martial_arts),
            label: l10n.tabTraining,
          ),
        ],
      ),
    );
  }
}

class SyncActionButton extends ConsumerWidget {
  const SyncActionButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final sync = ref.watch(syncControllerProvider);
    final isLoading = sync.isLoading;
    return IconButton(
      tooltip: l10n.syncNow,
      onPressed: isLoading
          ? null
          : () => ref.read(syncControllerProvider.notifier).sync(force: true),
      icon: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.sync),
    );
  }
}

class AuthPlaceholderButton extends StatelessWidget {
  const AuthPlaceholderButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      tooltip: l10n.authSignedOut,
      icon: const Icon(Icons.person_off_outlined),
      onPressed: () {
        showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.authSignedOut),
            content: Text(l10n.authPlaceholder),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.cancel),
              ),
            ],
          ),
        );
      },
    );
  }
}
