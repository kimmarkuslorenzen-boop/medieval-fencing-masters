import 'package:flutter/material.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> _open(String? url) async {
  final uri = Uri.tryParse(url ?? '');
  if (uri != null && uri.hasScheme) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

/// Visible source and licence of a facsimile: holder/attribution text, the
/// licence (linked) and the link to the holding institution's page.
class FacsimileCredit extends StatelessWidget {
  const FacsimileCredit({
    super.key,
    this.attribution,
    this.licenseUrl,
    this.sourceUrl,
    this.dense = false,
  });

  final String? attribution;
  final String? licenseUrl;
  final String? sourceUrl;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = Theme.of(context).textTheme.bodySmall;
    final license = facsimileLicenseLabel(licenseUrl);
    return Column(
      key: const Key('facsimile-credit'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((attribution ?? '').trim().isNotEmpty)
          Text(l10n.facsimileSourceLine(attribution!.trim()), style: style),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          children: [
            if (license.isNotEmpty)
              Text(
                l10n.facsimileLicenseLine(license),
                key: const Key('facsimile-license'),
                style: style,
              ),
            if ((licenseUrl ?? '').startsWith('http'))
              TextButton(
                onPressed: () => _open(licenseUrl),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
                child: Text(l10n.attributionLicenseLink),
              ),
            if ((sourceUrl ?? '').startsWith('http'))
              TextButton.icon(
                key: const Key('facsimile-source-link'),
                onPressed: () => _open(sourceUrl),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(l10n.attrOpenSource),
              ),
          ],
        ),
      ],
    );
  }
}

/// Short work-level summary (page count, licence) with the credit; shown in
/// the book overview.
class FacsimileSummaryCard extends StatelessWidget {
  const FacsimileSummaryCard({super.key, required this.info});

  final FacsimileInfo info;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      key: const Key('facsimile-summary'),
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.photo_library_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.facsimileWorkTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(l10n.facsimileWorkSummary(info.pageCount, info.licenseLabel)),
            FacsimileCredit(
              attribution: info.attribution,
              licenseUrl: info.licenseUrl,
              sourceUrl: info.sourceUrl,
            ),
          ],
        ),
      ),
    );
  }
}

/// Horizontal strip of facsimile pages of a chapter. Pages are built lazily
/// while scrolling and each loads a small rendition from the holding
/// institution; a tap opens a zoomable, larger rendition with its credit.
class FacsimileStrip extends StatelessWidget {
  const FacsimileStrip({super.key, required this.info});

  final FacsimileInfo info;

  void _openPage(BuildContext context, FacsimilePage page) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx);
        var turns = 0;
        final de = Localizations.localeOf(ctx).languageCode == 'de';
        return StatefulBuilder(
          builder: (ctx, setState) => Dialog(
          key: Key('facsimile-viewer-${page.folio}'),
          insetPadding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Text(
                      '${info.title} · ${l10n.facsimilePageLabel(page.folio)}',
                      style: Theme.of(ctx).textTheme.titleSmall,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    key: const Key('facsimile-rotate'),
                    tooltip: de ? '90° drehen' : 'Rotate 90°',
                    onPressed: () => setState(() => turns = (turns + 1) % 4),
                    icon: const Icon(Icons.rotate_right),
                  ),
                  IconButton(
                    tooltip: l10n.closeAction,
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              Expanded(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 6,
                  child: RotatedBox(
                    quarterTurns: turns,
                    child: _FacsimileImage(
                      url: page.imageUrl,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: FacsimileCredit(
                  attribution: page.attribution,
                  licenseUrl: page.licenseUrl,
                  sourceUrl: page.sourceUrl,
                ),
              ),
            ],
          ),
        ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      key: const Key('facsimile-section'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.facsimileHeading(info.pages.length),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        FacsimileCredit(
          attribution: info.attribution,
          licenseUrl: info.licenseUrl,
          sourceUrl: info.sourceUrl,
        ),
        Text(l10n.facsimileLoadHint, style: theme.textTheme.bodySmall),
        const SizedBox(height: 8),
        SizedBox(
          height: 260,
          child: ListView.builder(
            key: const Key('facsimile-strip'),
            scrollDirection: Axis.horizontal,
            itemCount: info.pages.length,
            itemBuilder: (context, i) {
              final page = info.pages[i];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: SizedBox(
                  width: 170,
                  child: Card(
                    key: Key('facsimile-page-${page.folio}'),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _openPage(context, page),
                      child: Semantics(
                        button: true,
                        label: l10n.facsimileOpenPage(page.folio),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _FacsimileImage(
                                url: page.thumbnailUrl,
                                fit: BoxFit.cover,
                                cacheHeight: 360,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.facsimilePageLabel(page.folio),
                                    style: theme.textTheme.labelLarge,
                                  ),
                                  Text(
                                    page.licenseLabel,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FacsimileImage extends StatelessWidget {
  const _FacsimileImage({
    required this.url,
    required this.fit,
    this.cacheHeight,
  });

  final String url;
  final BoxFit fit;
  final int? cacheHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      cacheHeight: cacheHeight,
      filterQuality: FilterQuality.medium,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (context, error, stack) => Padding(
        padding: const EdgeInsets.all(12),
        child: Center(child: Text(l10n.imageLoadError)),
      ),
    );
  }
}
