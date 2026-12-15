import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';

/// "Hilfe & Anleitung": bundled text, works offline. Expandable sections.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sections = <(String, String, IconData, String)>[
      ('nav', l10n.helpNavTitle, Icons.explore_outlined, l10n.helpNavBody),
      (
        'chapters',
        l10n.helpChaptersTitle,
        Icons.menu_book_outlined,
        l10n.helpChaptersBody,
      ),
      (
        'sources',
        l10n.helpSourcesTitle,
        Icons.verified_outlined,
        l10n.helpSourcesBody,
      ),
      ('language', l10n.helpLangTitle, Icons.translate, l10n.helpLangBody),
      (
        'training',
        l10n.helpTrainingTitle,
        Icons.sports_martial_arts_outlined,
        l10n.helpTrainingBody,
      ),
      (
        'images',
        l10n.helpImagesTitle,
        Icons.accessibility_new,
        l10n.helpImagesBody,
      ),
      (
        'transfer',
        l10n.helpTransferTitle,
        Icons.import_export,
        l10n.helpTransferBody,
      ),
      (
        'offline',
        l10n.helpOfflineTitle,
        Icons.offline_pin_outlined,
        l10n.helpOfflineBody,
      ),
      (
        'support',
        l10n.helpSupportTitle,
        Icons.favorite_outline,
        l10n.helpSupportBody,
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.helpTitle)),
      body: SafeArea(
        child: ListView(
          key: const Key('help-list'),
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Text(l10n.helpIntro, style: theme.textTheme.bodyMedium),
            ),
            for (final (id, title, icon, body) in sections)
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  key: Key('help-section-$id'),
                  leading: Icon(icon),
                  title: Text(title, style: theme.textTheme.titleMedium),
                  shape: const Border(),
                  collapsedShape: const Border(),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text(body, style: theme.textTheme.bodyMedium)],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
