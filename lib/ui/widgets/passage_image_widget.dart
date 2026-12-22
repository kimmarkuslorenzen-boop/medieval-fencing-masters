import 'package:flutter/material.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';
import 'package:url_launcher/url_launcher.dart';

/// Lazily loads a reduced archive scan (the browser or engine may cache it)
/// and opens a pinch-to-zoom viewer on tap. Text remains available offline
/// even if the image cannot be fetched.
class PassageImageCard extends StatefulWidget {
  const PassageImageCard({super.key, required this.image});

  final PassageImageView image;

  @override
  State<PassageImageCard> createState() => _PassageImageCardState();
}

String _rotateTooltip(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'en'
    ? 'Rotate 90°'
    : '90° drehen';

class _PassageImageCardState extends State<PassageImageCard> {
  /// Quarter turns clockwise, shared by the card and the zoom viewer.
  int _turns = 0;

  PassageImageView get image => widget.image;

  void _rotate() => setState(() => _turns = (_turns + 1) % 4);

  void _openFullscreen(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx);
        return StatefulBuilder(
          builder: (ctx, setDialogState) => Dialog(
            insetPadding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        key: const Key('image-rotate-fullscreen'),
                        tooltip: _rotateTooltip(ctx),
                        onPressed: () {
                          _rotate();
                          setDialogState(() {});
                        },
                        icon: const Icon(Icons.rotate_right),
                      ),
                      IconButton(
                        tooltip: l10n.closeAction,
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: InteractiveViewer(
                    minScale: 1,
                    maxScale: 6,
                    child: RotatedBox(
                      quarterTurns: _turns,
                      child: _NetworkPlate(
                        url: image.publicUrl,
                        fit: BoxFit.contain,
                        decodeWidth: _fullscreenDecodeWidth,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// The plate turned by [_turns] quarter turns. A sideways page is shown in
  /// a square box of the card's width, so its height is bounded in the list.
  Widget _plate() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final turns = _turns % 4;
        if (turns == 0) return _NetworkPlate(url: image.publicUrl);
        if (turns.isEven) {
          return RotatedBox(
            quarterTurns: turns,
            child: _NetworkPlate(url: image.publicUrl),
          );
        }
        final side = constraints.maxWidth;
        return SizedBox(
          width: side,
          height: side,
          child: RotatedBox(
            quarterTurns: turns,
            child: _NetworkPlate(url: image.publicUrl, fit: BoxFit.contain),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final letter = image.isWiktenauer ? '' : (image.figureLabel ?? '').trim();
    final folio = image.isWiktenauer ? (image.folio ?? '').trim() : '';
    return Card(
      key: Key('passage-image-${image.imageId}'),
      margin: const EdgeInsets.only(top: 12, bottom: 8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (letter.isNotEmpty ||
              folio.isNotEmpty ||
              image.isUncertain ||
              image.isUnreviewed)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: Row(
                children: [
                  if (folio.isNotEmpty)
                    Text(
                      l10n.wiktenauerFolio(folio),
                      key: const Key('wiktenauer-folio'),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (letter.isNotEmpty)
                    Text(
                      l10n.figureLabel(letter),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (image.isUncertain) ...[
                    const SizedBox(width: 8),
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(l10n.imageAssignmentUncertain),
                    ),
                  ],
                  if (image.isUnreviewed) ...[
                    const SizedBox(width: 8),
                    Chip(
                      key: const Key('image-ai-chip'),
                      visualDensity: VisualDensity.compact,
                      label: Text(l10n.imageAiGenerated),
                    ),
                  ],
                ],
              ),
            ),
          InkWell(
            onTap: () => _openFullscreen(context),
            child: Semantics(
              button: true,
              label: l10n.imageOpenFullscreen,
              child: Stack(
                children: [
                  _plate(),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: IconButton.filledTonal(
                      key: const Key('image-rotate'),
                      tooltip: _rotateTooltip(context),
                      onPressed: _rotate,
                      icon: const Icon(Icons.rotate_right),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (image.isWiktenauer)
                  WiktenauerSourceBlock(image: image)
                else if (image.attribution != null)
                  AttributionWidget(
                    attribution: image.attribution!,
                    compact: true,
                    kind: AttributionKind.image,
                    archiveName: image.archiveName,
                  )
                else if (image.archiveName != null)
                  Text(l10n.attrPlainImagePublicDomain(image.archiveName!)),
                if (!image.isWiktenauer &&
                    image.viewerUrl != null &&
                    image.viewerUrl!.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      final uri = Uri.tryParse(image.viewerUrl!);
                      if (uri != null) {
                        launchUrl(uri, mode: LaunchMode.externalApplication);
                      }
                    },
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: Text(l10n.attrOpenSource),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Visible source line for images taken over from Wiktenauer: label, holding
/// library, licence as stated there, Wiktenauer page and File: page.
class WiktenauerSourceBlock extends StatelessWidget {
  const WiktenauerSourceBlock({super.key, required this.image});

  final PassageImageView image;

  Future<void> _open(String? url) async {
    final uri = Uri.tryParse(url ?? '');
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final a = image.attribution;
    final library = (image.archiveName ?? a?.author ?? '').trim();
    final license = (image.licenseCode ?? a?.licenseCode ?? '').trim();
    final pageUrl = a?.sourceUrl;
    return Column(
      key: const Key('wiktenauer-source'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.wiktenauerImageTitle,
          key: const Key('wiktenauer-title'),
          style: theme.textTheme.labelLarge,
        ),
        if (library.isNotEmpty)
          Text(
            l10n.wiktenauerLibrary(library),
            style: theme.textTheme.bodySmall,
          ),
        if (license.isNotEmpty)
          Text(
            l10n.wiktenauerLicense(license),
            style: theme.textTheme.bodySmall,
          ),
        if (image.isUnreviewed)
          Text(l10n.wiktenauerAiNote, style: theme.textTheme.bodySmall),
        Wrap(
          spacing: 4,
          children: [
            if (pageUrl != null && pageUrl.isNotEmpty)
              TextButton.icon(
                key: const Key('wiktenauer-page-link'),
                onPressed: () => _open(pageUrl),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(l10n.wiktenauerPageLink),
              ),
            if ((image.viewerUrl ?? '').isNotEmpty)
              TextButton.icon(
                key: const Key('wiktenauer-file-link'),
                onPressed: () => _open(image.viewerUrl),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(l10n.wiktenauerFileLink),
              ),
          ],
        ),
      ],
    );
  }
}

/// Archive scans can be several thousand pixels wide. Decoded at full size
/// they exhaust the GPU/image memory on iPhones and the page then stays
/// blank (worse after a rotation, which rebuilds the image). The inline plate
/// is therefore decoded at a screen-sized width, the zoom viewer a little
/// larger; the aspect ratio is kept.
const int _inlineDecodeWidth = 2000;
const int _fullscreenDecodeWidth = 3000;

class _NetworkPlate extends StatelessWidget {
  const _NetworkPlate({
    required this.url,
    this.fit = BoxFit.fitWidth,
    this.decodeWidth = _inlineDecodeWidth,
  });

  final String url;
  final BoxFit fit;
  final int decodeWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      cacheWidth: decodeWidth,
      filterQuality: FilterQuality.medium,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const SizedBox(
          height: 180,
          child: Center(child: CircularProgressIndicator()),
        );
      },
      errorBuilder: (context, error, stack) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Text(l10n.imageLoadError),
        );
      },
    );
  }
}
