import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/theme/app_theme.dart';

/// Visible marker for editorial/AI wording that has not been reviewed.
/// Display-only: review_status in the database is left unchanged.
class AiGeneratedLabel extends StatelessWidget {
  const AiGeneratedLabel({
    super.key,
    required this.isAiGenerated,
    this.reviewStatus,
    this.customLabel,
  });

  final bool isAiGenerated;
  final String? reviewStatus;
  final String? customLabel;

  bool get visible {
    if (isAiGenerated) return true;
    final status = reviewStatus?.toLowerCase();
    return status == 'unreviewed';
  }

  /// Always the short parenthesized label. Catalog custom labels and the
  /// unreviewed status stay in the data model but are not shown in the chip.
  String text(AppLocalizations l10n) => l10n.aiGenerated;

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink(key: Key('ai-label-hidden'));
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      key: const Key('ai-generated-label'),
      decoration: BoxDecoration(
        color: AppTheme.aiLabelFill,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Text(
          text(l10n),
          style: const TextStyle(
            color: AppTheme.ink,
            fontWeight: FontWeight.w600,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
