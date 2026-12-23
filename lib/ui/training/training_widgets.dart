import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';
import 'package:hema_app/theme/text_kinds.dart';

/// Visible source + licence of a block's technique (or a clear marker
/// when there is no technique / it is a placeholder).
class BlockAttributionLine extends StatelessWidget {
  const BlockAttributionLine({super.key, required this.block});

  final BlockWithImages block;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final b = block.block;
    final style = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    if (block.isFree) {
      return Text(l10n.blockFreeLabel, style: style);
    }
    final parts = block.isPassage
        ? <String>[
            l10n.blockPassageKind,
            if (b.masterName != null) b.masterName!,
            if (b.workTitle != null) b.workTitle!,
          ]
        : <String>[
            if (b.masterName != null) b.masterName!,
            if (b.chapterTitle != null) b.chapterTitle!,
            if (b.folio != null) b.folio!,
          ];
    final hasAttribution = b.sourceName != null && b.licenseCode != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (block.isPlaceholder)
          Text(
            l10n.blockPlaceholderLabel,
            style: style?.copyWith(color: theme.colorScheme.error),
          ),
        if (parts.isNotEmpty) Text(parts.join(' · '), style: style),
        Text(
          hasAttribution
              ? l10n.licenseLine(b.sourceName!, b.licenseCode!)
              : l10n.attributionMissing,
          style: b.isAiGenerated
              ? TextKinds.style(context, TextKind.ai, base: style)
              : style,
        ),
      ],
    );
  }
}

String blockTitle(AppLocalizations l10n, BlockWithImages b) {
  if (b.isFree) {
    final own = b.block.techniqueName?.trim();
    if (own != null && own.isNotEmpty) return own;
    final note = b.block.note?.trim();
    if (note != null && note.isNotEmpty) {
      final first = note.split('\n').first;
      return first.length > 60 ? '${first.substring(0, 60)}…' : first;
    }
    return l10n.blockFreeLabel;
  }
  return b.block.techniqueName ?? b.block.techniqueSlug ?? '?';
}

/// Bottom bar for the mixed export selection (technique list + training).
class ExportSelectionBar extends ConsumerWidget {
  const ExportSelectionBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(exportSelectionProvider);
    if (!state.active) return const SizedBox.shrink();
    final count = state.selection.count;
    return Material(
      elevation: 6,
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              IconButton(
                key: const Key('selection-clear'),
                tooltip: l10n.selectionClear,
                icon: const Icon(Icons.close),
                onPressed: () =>
                    ref.read(exportSelectionProvider.notifier).clear(),
              ),
              Expanded(
                child: Text(
                  l10n.selectionCount(count),
                  key: const Key('selection-count'),
                ),
              ),
              FilledButton.icon(
                key: const Key('selection-export'),
                onPressed: count == 0
                    ? null
                    : () => exportTraining(
                        context,
                        ref,
                        state.selection,
                        onExported: () =>
                            ref.read(exportSelectionProvider.notifier).clear(),
                      ),
                icon: const Icon(Icons.ios_share),
                label: Text(l10n.exportSelection),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ImportedBadge extends StatelessWidget {
  const ImportedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        AppLocalizations.of(context).folderImportedBadge,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: scheme.onTertiaryContainer),
      ),
    );
  }
}

/// Compact, read-only row of a block shown outside its own folder (parent
/// level, "Alle Blöcke"). Tap opens the block; in selection mode it
/// toggles the export selection.
class BlockSummaryTile extends StatelessWidget {
  const BlockSummaryTile({
    super.key,
    required this.block,
    required this.onTap,
    this.selecting = false,
    this.selected = false,
    this.trailing,
  });

  final BlockWithImages block;
  final VoidCallback onTap;
  final bool selecting;
  final bool selected;

  /// Usually the block's ⋮ menu.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      color: block.isPlaceholder
          ? theme.colorScheme.errorContainer.withValues(alpha: 0.35)
          : null,
      child: ListTile(
        dense: true,
        onTap: onTap,
        leading: selecting
            ? Checkbox(value: selected, onChanged: (_) => onTap())
            : Icon(
                block.isFree
                    ? Icons.sticky_note_2_outlined
                    : block.isPlaceholder
                    ? Icons.help_outline
                    : block.isPassage
                    ? Icons.auto_stories_outlined
                    : Icons.sports_martial_arts_outlined,
                size: 20,
              ),
        title: Text(blockTitle(l10n, block)),
        subtitle: BlockAttributionLine(block: block),
        trailing: trailing,
      ),
    );
  }
}

/// Folder-path heading above a group of blocks (tap opens the folder).
class FolderGroupHeader extends StatelessWidget {
  const FolderGroupHeader({
    super.key,
    required this.path,
    required this.count,
    required this.onTap,
  });

  final String path;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
        child: Row(
          children: [
            Icon(
              Icons.folder_outlined,
              size: 18,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                path,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            Text('$count', style: theme.textTheme.labelMedium),
            const Icon(Icons.chevron_right, size: 18),
          ],
        ),
      ),
    );
  }
}
