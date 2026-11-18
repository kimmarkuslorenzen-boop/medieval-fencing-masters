import 'package:flutter/material.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Mandatory source + licence block shown on every content record.
class AttributionWidget extends StatelessWidget {
  const AttributionWidget({
    super.key,
    required this.attribution,
    this.compact = false,
  });

  final AttributionView attribution;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final author = attribution.author;
    final url = attribution.sourceUrl ?? attribution.licenseUrl;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!compact)
          Text(
            l10n.attributionTitle,
            style: theme.textTheme.labelLarge,
          ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (author != null && author.isNotEmpty)
              Text(
                '${l10n.authorLabel}: $author',
                key: const Key('attribution-author'),
              ),
            Chip(
              visualDensity: VisualDensity.compact,
              label: Text(
                '${l10n.licenseLabel}: ${attribution.licenseCode}',
                key: const Key('attribution-license'),
              ),
            ),
            Text(
              '${l10n.sourceLabel}: ${attribution.sourceName}',
              key: const Key('attribution-source'),
            ),
          ],
        ),
        if (!compact &&
            attribution.attributionText != null &&
            attribution.attributionText!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            attribution.attributionText!,
            style: theme.textTheme.bodySmall,
            key: const Key('attribution-text'),
          ),
        ],
        if (url != null && url.isNotEmpty)
          TextButton.icon(
            key: const Key('attribution-link'),
            onPressed: () => _open(url),
            icon: const Icon(Icons.open_in_new, size: 16),
            label: Text(l10n.openLink),
          ),
      ],
    );

    if (compact) return body;
    return Card(
      key: const Key('attribution-card'),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(padding: const EdgeInsets.all(12), child: body),
    );
  }

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
