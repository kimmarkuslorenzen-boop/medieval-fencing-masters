import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/help/help_screen.dart';
import 'package:url_launcher/url_launcher.dart';

/// Contact address for donations (PayPal) and suggestions (mail).
const kContactEmail = 'kim.lorenzen@gmx.net';

/// PayPal donation page for [kContactEmail], opened in the external browser.
final Uri kDonateUri = Uri.parse(
  'https://www.paypal.com/donate/?business=kim.lorenzen%40gmx.net'
  '&currency_code=EUR',
);

/// mailto: link with subject and the app version in the body.
Uri contactUri(AppLocalizations l10n) {
  String enc(String s) => Uri.encodeComponent(s);
  final body = l10n.contactBody(kAppVersionName, kAppBuildNumber);
  return Uri.parse(
    'mailto:$kContactEmail?subject=${enc(l10n.contactSubject)}'
    '&body=${enc(body)}',
  );
}

enum _MenuAction { help, donate, contact }

/// "Mehr" (⋮) in the top bars: Hilfe, Spenden, Kontakt & Anregungen.
/// One compact button, so the bar stays usable on phones.
class AppMenuButton extends StatelessWidget {
  const AppMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopupMenuButton<_MenuAction>(
      key: const Key('app-menu'),
      tooltip: l10n.topMenuTooltip,
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        switch (action) {
          case _MenuAction.help:
            Navigator.of(
              context,
              rootNavigator: true,
            ).push(MaterialPageRoute<void>(builder: (_) => const HelpScreen()));
          case _MenuAction.donate:
            showDonateSheet(context);
          case _MenuAction.contact:
            openContact(context);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          key: const Key('menu-help'),
          value: _MenuAction.help,
          child: ListTile(
            leading: const Icon(Icons.help_outline),
            title: Text(l10n.menuHelp),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        PopupMenuItem(
          key: const Key('menu-donate'),
          value: _MenuAction.donate,
          child: ListTile(
            leading: const Icon(Icons.favorite_outline),
            title: Text(l10n.menuDonate),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        PopupMenuItem(
          key: const Key('menu-contact'),
          value: _MenuAction.contact,
          child: ListTile(
            leading: const Icon(Icons.mail_outline),
            title: Text(l10n.menuContact),
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }
}

Future<bool> _launch(Uri uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}

/// Short info before leaving the app, then PayPal in the external browser.
Future<void> showDonateSheet(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final go = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.favorite_outline),
                const SizedBox(width: 8),
                Text(
                  l10n.donateSheetTitle,
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(l10n.donateSheetBody),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  key: const Key('donate-open'),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(l10n.donateOpen),
                  onPressed: () => Navigator.of(ctx).pop(true),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  if (go != true) return;
  final ok = await _launch(kDonateUri);
  if (!ok) {
    messenger?.showSnackBar(
      SnackBar(content: Text('${l10n.linkOpenFailed} $kDonateUri')),
    );
  }
}

/// Opens the mail app; if none can handle mailto, shows the address with a
/// copy button.
Future<void> openContact(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final ok = await _launch(contactUri(l10n));
  if (ok || !context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      key: const Key('contact-dialog'),
      title: Text(l10n.menuContact),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.contactNoMailApp),
          const SizedBox(height: 8),
          const SelectableText(
            kContactEmail,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(l10n.closeAction),
        ),
        FilledButton.icon(
          key: const Key('contact-copy'),
          icon: const Icon(Icons.copy),
          label: Text(l10n.contactCopy),
          onPressed: () async {
            await Clipboard.setData(const ClipboardData(text: kContactEmail));
            if (ctx.mounted) {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.maybeOf(context)
                  ?.showSnackBar(SnackBar(content: Text(l10n.contactCopied)));
            }
          },
        ),
      ],
    ),
  );
}
