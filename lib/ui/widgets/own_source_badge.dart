import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';

/// Clearly visible marker for user-created masters and chapters.
class OwnSourceBadge extends StatelessWidget {
  const OwnSourceBadge({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Chip(
      key: const Key('own-source-badge'),
      visualDensity: compact ? VisualDensity.compact : null,
      avatar: Icon(
        Icons.edit_note,
        size: 18,
        color: scheme.onSecondaryContainer,
      ),
      backgroundColor: scheme.secondaryContainer,
      labelStyle: TextStyle(
        color: scheme.onSecondaryContainer,
        fontWeight: FontWeight.w600,
      ),
      label: Text(l10n.ownSourceBadge),
    );
  }
}

/// Source/licence line for own content: the mandatory attribution rule is
/// satisfied with "Eigene Quelle (Nutzer)".
class OwnSourceAttribution extends StatelessWidget {
  const OwnSourceAttribution({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        l10n.ownSourceAttribution,
        key: const Key('own-source-attribution'),
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
