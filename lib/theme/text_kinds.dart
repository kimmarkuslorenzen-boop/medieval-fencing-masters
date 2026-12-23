import 'package:flutter/material.dart';

/// Kind of a text, shown by colour and typeface instead of a label.
enum TextKind { original, ai, reviewed }

abstract final class TextKinds {
  static const _serif = 'Georgia';
  static const _serifFallback = ['Times New Roman', 'Noto Serif', 'serif'];

  /// AI text is shown for generated or still unreviewed wording.
  static TextKind forTranslation({
    required bool isAiGenerated,
    String? reviewStatus,
  }) {
    final ai =
        isAiGenerated || (reviewStatus?.toLowerCase() == 'unreviewed');
    return ai ? TextKind.ai : TextKind.reviewed;
  }

  /// Colour that stays readable on [background].
  static Color? color(TextKind kind, Color background) {
    final light = background.computeLuminance() > 0.45;
    switch (kind) {
      case TextKind.original:
        return light ? const Color(0xFF7A4A1D) : const Color(0xFFE3C08F);
      case TextKind.ai:
        return light ? const Color(0xFF534AB7) : const Color(0xFFAFA9EC);
      case TextKind.reviewed:
        return null;
    }
  }

  static Color barColor(TextKind kind, Color background, Color fallback) =>
      color(kind, background) ?? fallback;

  static TextStyle style(
    BuildContext context,
    TextKind kind, {
    TextStyle? base,
    Color? background,
  }) {
    final theme = Theme.of(context);
    final bg = background ?? theme.scaffoldBackgroundColor;
    final s = base ?? theme.textTheme.bodyMedium ?? const TextStyle();
    switch (kind) {
      case TextKind.original:
        return s.copyWith(
          color: color(kind, bg),
          fontFamily: _serif,
          fontFamilyFallback: _serifFallback,
        );
      case TextKind.ai:
        return s.copyWith(color: color(kind, bg), fontStyle: FontStyle.italic);
      case TextKind.reviewed:
        return s;
    }
  }
}

/// One legend per page: what the text colours and typefaces mean.
class TextKindLegend extends StatelessWidget {
  const TextKindLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final de = Localizations.localeOf(context).languageCode == 'de';
    final theme = Theme.of(context);
    Widget row(TextKind k, String label) => Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text(
              'Aa',
              style: TextKinds.style(
                context,
                k,
                base: theme.textTheme.titleMedium,
              ),
            ),
          ),
          Expanded(child: Text(label, style: theme.textTheme.bodySmall)),
        ],
      ),
    );
    return Padding(
      key: const Key('text-kind-legend'),
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          const SizedBox(height: 12),
          Text(
            de ? 'Textarten' : 'Text types',
            style: theme.textTheme.labelLarge,
          ),
          row(
            TextKind.original,
            de
                ? 'Originaltext und Transkription (Serifenschrift, braun)'
                : 'Original text and transcription (serif, brown)',
          ),
          row(
            TextKind.ai,
            de
                ? 'KI-generierter Text, nicht geprüft (kursiv, violett)'
                : 'AI-generated text, not reviewed (italic, violet)',
          ),
          row(
            TextKind.reviewed,
            de
                ? 'Geprüfte Übersetzung und andere Texte (normal)'
                : 'Reviewed translation and other texts (regular)',
          ),
        ],
      ),
    );
  }
}
