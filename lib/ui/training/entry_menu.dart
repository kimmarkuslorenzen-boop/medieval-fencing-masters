import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';

/// What the one ⋮ menu of the training area can do.
enum EntryAction {
  rename,
  delete,
  up,
  down,
  move,

  /// Extra items of a folder's own top-bar menu (below a divider).
  freeBlock,
  sortName,
  sortMaster,
  newSubfolder,
}

/// An extra item below the standard five.
typedef EntryExtra = ({EntryAction action, String name, String label});

/// The ⋮ menu of a training entry: identical for folders and for blocks
/// (techniques, passages, free blocks), on every level and in every list.
/// Items and order never change: Umbenennen, Löschen, Nach oben, Nach unten,
/// In anderen Ordner verschieben. Up/down are greyed out at the ends of the
/// list instead of disappearing, so the menu looks the same everywhere.
///
/// [kind] ('folder' / 'block') and [id] make the keys:
/// `$kind-menu-$id`, `$kind-rename-$id`, `$kind-delete-$id`, `$kind-up-$id`,
/// `$kind-down-$id`, `$kind-move-$id`.
class EntryMenuButton extends StatelessWidget {
  const EntryMenuButton({
    super.key,
    required this.kind,
    required this.id,
    required this.canMoveUp,
    required this.canMoveDown,
    required this.onAction,
    this.canMove = true,
    this.canRename = true,
    this.canDelete = true,
    this.extras = const [],
  });

  final String kind;
  final String id;
  final bool canMoveUp;
  final bool canMoveDown;
  final bool canMove;
  final bool canRename;
  final bool canDelete;
  final List<EntryExtra> extras;
  final void Function(EntryAction action) onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    PopupMenuItem<EntryAction> item(
      EntryAction a,
      String name,
      String label,
      IconData icon,
      bool enabled,
    ) {
      return PopupMenuItem<EntryAction>(
        value: a,
        key: Key('$kind-$name-$id'),
        enabled: enabled,
        child: Row(
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 12),
            Flexible(child: Text(label)),
          ],
        ),
      );
    }

    return PopupMenuButton<EntryAction>(
      key: Key('$kind-menu-$id'),
      padding: EdgeInsets.zero,
      tooltip: MaterialLocalizations.of(context).showMenuTooltip,
      onSelected: onAction,
      itemBuilder: (_) => [
        item(
          EntryAction.rename,
          'rename',
          l10n.entryRename,
          Icons.edit_outlined,
          canRename,
        ),
        item(
          EntryAction.delete,
          'delete',
          l10n.entryDelete,
          Icons.delete_outline,
          canDelete,
        ),
        item(
          EntryAction.up,
          'up',
          l10n.blockMoveUp,
          Icons.arrow_upward,
          canMoveUp,
        ),
        item(
          EntryAction.down,
          'down',
          l10n.blockMoveDown,
          Icons.arrow_downward,
          canMoveDown,
        ),
        item(
          EntryAction.move,
          'move',
          l10n.blockMoveToFolder,
          Icons.drive_file_move_outlined,
          canMove,
        ),
        if (extras.isNotEmpty) const PopupMenuDivider(),
        for (final e in extras)
          PopupMenuItem<EntryAction>(
            value: e.action,
            key: Key('$kind-${e.name}-$id'),
            child: Text(e.label),
          ),
      ],
    );
  }
}
