import 'package:hema_app/l10n/generated/app_localizations.dart';

const kTechniqueCategories = <String>[
  'hau',
  'stueck',
  'leger',
  'versetzen',
  'bruch',
  'stich',
  'handarbeit',
  'other',
];

String categoryLabel(AppLocalizations l10n, String category) {
  return switch (category) {
    'hau' => l10n.categoryHau,
    'stueck' => l10n.categoryStueck,
    'leger' => l10n.categoryLeger,
    'versetzen' => l10n.categoryVersetzen,
    'bruch' => l10n.categoryBruch,
    'stich' => l10n.categoryStich,
    'handarbeit' => l10n.categoryHandarbeit,
    'other' => l10n.categoryOther,
    _ => category,
  };
}

String roleLabel(AppLocalizations l10n, String? role) {
  return switch (role) {
    'definition' => l10n.roleDefinition,
    'application' => l10n.roleApplication,
    'mention' => l10n.roleMention,
    _ => role ?? '',
  };
}
