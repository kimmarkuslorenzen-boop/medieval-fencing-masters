import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/config/features.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:hema_app/ui/training/incoming_file_listener.dart';

class AppScaffold extends ConsumerWidget {
  const AppScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final config = ref.watch(appConfigProvider);
    final sync = ref.watch(syncControllerProvider);

    // Put the NavigationBar in the body Column (not bottomNavigationBar)
    // so Flutter web's full-viewport canvas cannot paint list items
    // underneath it.
    return IncomingFileListener(
      child: Scaffold(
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
                    onPressed: () => ref
                        .read(syncControllerProvider.notifier)
                        .sync(force: true),
                    child: Text(l10n.syncNow),
                  ),
                ],
              ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => ShellContentInsets(
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                  child: ClipRect(child: navigationShell),
                ),
              ),
            ),
            NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) => navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              ),
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.menu_book_outlined),
                  selectedIcon: const Icon(Icons.menu_book),
                  label: l10n.tabMasters,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.category_outlined),
                  selectedIcon: const Icon(Icons.category),
                  label: l10n.tabTechnics,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.sports_martial_arts_outlined),
                  selectedIcon: const Icon(Icons.sports_martial_arts),
                  label: l10n.tabTraining,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Media query for the tab content above the [NavigationBar]: the bar
/// already sits on the system navigation area (3-button bar or gesture
/// handle), so the content must not reserve that inset a second time.
/// Without this, FABs ("Neuer Ordner", "Session starten") and bottom bars
/// (chapter arrows) float one system-bar height too high and cover list
/// entries, most visibly with Android's 3-button navigation.
class ShellContentInsets extends StatelessWidget {
  const ShellContentInsets({
    super.key,
    required this.size,
    required this.child,
  });

  final Size size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return MediaQuery(
      data: mq.copyWith(
        size: size,
        padding: mq.padding.copyWith(bottom: 0),
        viewPadding: mq.viewPadding.copyWith(bottom: 0),
        // The outer scaffold already shrinks for the keyboard.
        viewInsets: mq.viewInsets.copyWith(bottom: 0),
      ),
      child: child,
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

class AccountButton extends ConsumerWidget {
  const AccountButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!kShowAccount) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(currentUserProvider);
    return IconButton(
      tooltip: user == null ? l10n.authSignedOut : l10n.accountTitle,
      icon: Icon(user == null ? Icons.person_off_outlined : Icons.person),
      onPressed: () => context.push('/account'),
    );
  }
}

class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      tooltip: l10n.searchTitle,
      icon: const Icon(Icons.search),
      onPressed: () => context.push('/search'),
    );
  }
}

/// The "⋮" menu of a page: [extra] entries first, then Synchronisieren (if
/// [withSync]), the language switch, and the common Hilfe/Trinkgeld/Kontakt.
/// Replaces the separate DE|EN and sync buttons in the top bar.
class ScreenMenuButton extends ConsumerWidget {
  const ScreenMenuButton({
    super.key,
    this.extra = const [],
    this.withSync = false,
  });

  final List<AppMenuAction> extra;
  final bool withSync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current =
        ref.watch(localeOverrideProvider) ??
        Localizations.localeOf(context).languageCode;
    final isDe = current != 'en';
    final syncing = withSync && ref.watch(syncControllerProvider).isLoading;
    return AppMenuButton(
      actions: [
        ...extra,
        if (withSync)
          AppMenuAction(
            key: const Key('menu-sync'),
            icon: Icons.sync,
            label: l10n.syncNow,
            enabled: !syncing,
            onTap: () =>
                ref.read(syncControllerProvider.notifier).sync(force: true),
          ),
        AppMenuAction(
          key: const Key('locale-toggle'),
          icon: Icons.translate,
          label: isDe ? 'Switch to English' : 'Auf Deutsch wechseln',
          onTap: () =>
              ref.read(localeOverrideProvider.notifier).setLang(isDe ? 'en' : 'de'),
        ),
      ],
    );
  }
}

class LocaleToggleButton extends ConsumerWidget {
  const LocaleToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current =
        ref.watch(localeOverrideProvider) ??
        Localizations.localeOf(context).languageCode;
    final isDe = current != 'en';
    return TextButton(
      key: const Key('locale-toggle'),
      onPressed: () {
        ref.read(localeOverrideProvider.notifier).setLang(isDe ? 'en' : 'de');
      },
      child: Text(isDe ? 'DE | EN' : 'EN | DE'),
    );
  }
}
