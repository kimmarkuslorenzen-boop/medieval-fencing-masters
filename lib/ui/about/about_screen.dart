import 'package:flutter/material.dart';
import 'package:hema_app/config/app_version.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';

/// "Über die App": name, icon and the visible version ("Version 1.0").
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/branding/about_icon.png',
                  width: 112,
                  height: 112,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              kAppName,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.aboutVersion(kAppVersionName),
              key: const Key('about-version'),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            Text(
              l10n.aboutBuild(kAppBuildNumber),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
            Text(l10n.aboutText),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              key: const Key('about-licenses'),
              icon: const Icon(Icons.description_outlined),
              label: Text(l10n.aboutLicenses),
              onPressed: () => showLicensePage(
                context: context,
                applicationName: kAppName,
                applicationVersion: l10n.aboutVersion(kAppVersionName),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Info button in the app bars (where the account button used to be).
class AboutButton extends StatelessWidget {
  const AboutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      key: const Key('about-button'),
      tooltip: AppLocalizations.of(context).aboutTitle,
      icon: const Icon(Icons.info_outline),
      onPressed: () => Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const AboutScreen())),
    );
  }
}
