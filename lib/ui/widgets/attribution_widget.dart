import 'package:flutter/material.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

enum AttributionKind { auto, text, image, translation }

/// Mandatory source + licence block, shown as a short plain-language sentence
/// with links to the licence and the source.
class AttributionWidget extends StatelessWidget {
  const AttributionWidget({
    super.key,
    required this.attribution,
    this.compact = false,
    this.kind = AttributionKind.auto,
    this.archiveName,
  });

  final AttributionView attribution;
  final bool compact;
  final AttributionKind kind;
  final String? archiveName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sentence = plainLanguage(
      l10n,
      attribution,
      kind: kind,
      archiveName: archiveName,
    );
    final sourceUrl = attribution.sourceUrl;
    final licenseUrl = attribution.licenseUrl;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!compact)
          Text(l10n.attributionTitle, style: theme.textTheme.labelLarge),
        const SizedBox(height: 4),
        Text(
          sentence,
          key: const Key('attribution-plain'),
          style: theme.textTheme.bodyMedium,
        ),
        Wrap(
          spacing: 4,
          runSpacing: 0,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (licenseUrl != null && licenseUrl.isNotEmpty)
              TextButton(
                key: const Key('attribution-license-link'),
                onPressed: () => _open(licenseUrl),
                child: Text(l10n.attrOpenLicense),
              ),
            if (sourceUrl != null && sourceUrl.isNotEmpty)
              TextButton.icon(
                key: const Key('attribution-link'),
                onPressed: () => _open(sourceUrl),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(l10n.attrOpenSource),
              ),
            IconButton(
              key: const Key('attribution-info'),
              tooltip: l10n.attrWhatDoesItMean,
              icon: const Icon(Icons.info_outline, size: 20),
              onPressed: () => _showInfo(context, l10n),
            ),
          ],
        ),
      ],
    );

    if (compact) return body;
    return Card(
      key: const Key('attribution-card'),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
        child: body,
      ),
    );
  }

  static String plainLanguage(
    AppLocalizations l10n,
    AttributionView attribution, {
    AttributionKind kind = AttributionKind.auto,
    String? archiveName,
  }) {
    final resolved = kind == AttributionKind.auto
        ? _inferKind(attribution)
        : kind;
    final author = (attribution.author ?? '').trim();
    final source = attribution.sourceName.trim();
    final license = attribution.licenseCode.trim();
    final who = author.isNotEmpty ? author : source;
    final src = source.isNotEmpty ? source : who;
    final code = license.toLowerCase();
    final isPd =
        code.contains('public domain') ||
        code.contains('cc0') ||
        code.contains('gemeinfrei') ||
        code.contains('pdm');
    final isBySa = code.contains('by-sa');
    final isBy = code.contains('cc by') || code.contains('by 4');
    final isEditorial =
        code.contains('editorial') ||
        code.contains('ki-generiert') ||
        source.toLowerCase().contains('editorial');

    switch (resolved) {
      case AttributionKind.image:
        final archive = (archiveName ?? source).trim();
        if (isPd) {
          return l10n.attrPlainImagePublicDomainLicense(archive, license);
        }
        return l10n.attrPlainGeneric(
          l10n.scanLinksTitle,
          archive,
          source,
          license,
        );
      case AttributionKind.translation:
        if (isEditorial) return l10n.attrPlainEditorialTranslation;
        if (isBySa) {
          return l10n.attrPlainTranscriptionShareAlike(who, src, license);
        }
        return l10n.attrPlainGeneric(l10n.translationTitle, who, src, license);
      case AttributionKind.text:
      case AttributionKind.auto:
        if (isEditorial) return l10n.attrPlainEditorialTranslation;
        if (isPd) {
          return l10n.attrPlainTranscriptionPublicDomain(who, src, license);
        }
        if (isBySa) {
          return l10n.attrPlainTranscriptionShareAlike(who, src, license);
        }
        if (isBy) {
          return l10n.attrPlainTranscriptionBy(who, src, license);
        }
        return l10n.attrPlainGeneric(l10n.attributionTitle, who, src, license);
    }
  }

  static AttributionKind _inferKind(AttributionView a) {
    final src = '${a.sourceName} ${a.author ?? ''} ${a.licenseCode}'
        .toLowerCase();
    if (src.contains('bibliothek') ||
        src.contains('library') ||
        src.contains('public domain mark')) {
      return AttributionKind.image;
    }
    if (src.contains('editorial') || src.contains('ki-generiert')) {
      return AttributionKind.translation;
    }
    return AttributionKind.text;
  }

  void _showInfo(BuildContext context, AppLocalizations l10n) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.attrWhatDoesItMean),
        content: SingleChildScrollView(child: Text(l10n.attrInfoBody)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.closeAction),
          ),
        ],
      ),
    );
  }

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
