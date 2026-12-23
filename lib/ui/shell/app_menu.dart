import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/config/features.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/tips/tip_store.dart';
import 'package:hema_app/ui/help/help_screen.dart';
import 'package:hema_app/ui/shell/tip_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

/// Contact address for suggestions (mail).
const kContactEmail = 'kim.lorenzen@gmx.net';

/// mailto: link with subject and the app version in the body.
Uri contactUri(AppLocalizations l10n) {
  String enc(String s) => Uri.encodeComponent(s);
  final body = l10n.contactBody(kAppVersionName, kAppBuildNumber);
  return Uri.parse(
    'mailto:$kContactEmail?subject=${enc(l10n.contactSubject)}'
    '&body=${enc(body)}',
  );
}

enum _MenuAction { help, tip, contact }

/// An entry a page adds at the top of the "⋮" menu (language switch, sync,
/// selection, import/export ...), so the bar itself only keeps the few
/// icons that are needed all the time.
class AppMenuAction {
  const AppMenuAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.key,
    this.enabled = true,
  });

  final Key? key;
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool enabled;
}

/// "Mehr" (⋮) in the top bars: Hilfe, Entwickler unterstützen (Trinkgeld, nur
/// Android/iOS), Kontakt & Anregungen.
/// One compact button, so the bar stays usable on phones.
class AppMenuButton extends StatelessWidget {
  const AppMenuButton({super.key, this.actions = const []});

  /// Page specific entries, shown above Hilfe/Trinkgeld/Kontakt.
  final List<AppMenuAction> actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopupMenuButton<Object>(
      key: const Key('app-menu'),
      tooltip: l10n.topMenuTooltip,
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        if (action is AppMenuAction) {
          action.onTap();
          return;
        }
        switch (action as _MenuAction) {
          case _MenuAction.help:
            Navigator.of(
              context,
              rootNavigator: true,
            ).push(MaterialPageRoute<void>(builder: (_) => const HelpScreen()));
          case _MenuAction.tip:
            showTipSheet(context);
          case _MenuAction.contact:
            openContact(context);
        }
      },
      itemBuilder: (context) => [
        for (final a in actions)
          PopupMenuItem<Object>(
            key: a.key,
            value: a,
            enabled: a.enabled,
            child: ListTile(
              leading: Icon(a.icon),
              title: Text(a.label),
              enabled: a.enabled,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        if (actions.isNotEmpty) const PopupMenuDivider(),
        PopupMenuItem(
          key: const Key('menu-help'),
          value: _MenuAction.help,
          child: ListTile(
            leading: const Icon(Icons.help_outline),
            title: Text(l10n.menuHelp),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        if (kShowTips && tipsSupportedOnThisPlatform)
          PopupMenuItem(
            key: const Key('menu-tip'),
            value: _MenuAction.tip,
            child: ListTile(
              leading: const Icon(Icons.favorite_outline),
              title: Text(l10n.menuTip),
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
