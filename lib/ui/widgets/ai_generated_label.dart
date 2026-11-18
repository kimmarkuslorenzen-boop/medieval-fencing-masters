import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/theme/app_theme.dart';

/// Visible marker for editorial/AI wording that has not been reviewed.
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

  String text(AppLocalizations l10n) {
    final status = reviewStatus?.toLowerCase();
    if (isAiGenerated && status == 'unreviewed') return l10n.aiUnreviewed;
    if (customLabel != null && customLabel!.isNotEmpty) return customLabel!;
    if (isAiGenerated) return l10n.aiGenerated;
    if (status == 'unreviewed') return l10n.aiUnreviewed;
    return l10n.aiGenerated;
  }

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink(key: Key('ai-label-hidden'));
    final l10n = AppLocalizations.of(context);
    return Chip(
      key: const Key('ai-generated-label'),
      visualDensity: VisualDensity.compact,
      backgroundColor: AppTheme.rust.withValues(alpha: 0.15),
      side: const BorderSide(color: AppTheme.rust),
      avatar: const Icon(Icons.warning_amber_rounded, size: 16, color: AppTheme.rust),
      label: Text(
        text(l10n),
        style: const TextStyle(color: AppTheme.rust, fontWeight: FontWeight.w600),
      ),
    );
  }
}
