import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart'
    show LocalSessionEntry, LocalTrainingSession;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/training/training_widgets.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:intl/intl.dart';

class _SessionData {
  const _SessionData(this.session, this.entries, this.blocks);

  final LocalTrainingSession session;
  final List<LocalSessionEntry> entries;
  final Map<String, BlockWithImages> blocks;
}

/// A run of a folder: the blocks in saved order, tick them off, finish.
/// Progress is written on the technique, not the block.
class SessionScreen extends ConsumerStatefulWidget {
  const SessionScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  ConsumerState<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends ConsumerState<SessionScreen> {
  late Future<_SessionData?> _load = _fetch();
  final _done = <String>{};

  Future<_SessionData?> _fetch() async {
    final repo = ref.read(trainingRepositoryProvider);
    final s = await repo.getSession(widget.sessionId);
    if (s == null) return null;
    final entries = await repo.sessionEntries(s.id);
    final blocks = <String, BlockWithImages>{};
    for (final e in entries) {
      if (e.blockId == null) continue;
      final b = await repo.getBlock(e.blockId!);
      if (b != null) blocks[e.blockId!] = b;
    }
    return _SessionData(s, entries, blocks);
  }

  Future<void> _finish(_SessionData data) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final techniques = {
      for (final e in data.entries)
        if (_done.contains(e.id) && e.techniqueId != null) e.techniqueId!,
    };
    await ref
        .read(trainingRepositoryProvider)
        .finishSession(widget.sessionId, doneTechniqueIds: techniques);
    ref.invalidate(trainingSessionsProvider);
    ref.read(trainingSyncControllerProvider.notifier).sync();
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.sessionFinished(techniques.length))),
    );
    final folderId = data.session.folderId;
    if (folderId != null) {
      router.go('/training/folders/$folderId');
    } else {
      setState(() => _load = _fetch());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return FutureBuilder<_SessionData?>(
      future: _load,
      builder: (context, snap) {
        if (!snap.hasData && snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final data = snap.data;
        if (data == null) {
          return Scaffold(
            appBar: AppBar(),
            body: EmptyState(message: l10n.sessionTitle),
          );
        }
        final ended = data.session.endedAt != null;
        final total = data.entries.length;
        final doneCount = data.entries
            .where((e) => _done.contains(e.id))
            .length;
        final dateFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
        return Scaffold(
          appBar: AppBar(
            title: Text('${l10n.sessionTitle}: ${data.session.title}'),
          ),
          bottomNavigationBar: ended
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: FilledButton.icon(
                      key: const Key('session-finish'),
                      onPressed: () => _finish(data),
                      icon: const Icon(Icons.flag_outlined),
                      label: Text(l10n.sessionFinish),
                    ),
                  ),
                ),
          body: ListView(
            key: const Key('session-list'),
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            children: [
              Text(
                dateFmt.format(data.session.startedAt.toLocal()),
                style: theme.textTheme.bodySmall,
              ),
              if (!ended) ...[
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: total == 0 ? 0 : doneCount / total,
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.sessionStep(
                    (doneCount + 1).clamp(1, total == 0 ? 1 : total),
                    total,
                  ),
                  key: const Key('session-step'),
                ),
              ],
              const SizedBox(height: 8),
              for (final (i, e) in data.entries.indexed)
                _entryCard(
                  context,
                  i,
                  e,
                  data.blocks[e.blockId],
                  ended,
                  data.entries,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _entryCard(
    BuildContext context,
    int i,
    LocalSessionEntry e,
    BlockWithImages? b,
    bool ended,
    List<LocalSessionEntry> all,
  ) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final done = _done.contains(e.id);
    final firstOpen =
        !ended &&
        !done &&
        all.firstWhere((x) => !_done.contains(x.id), orElse: () => e).id ==
            e.id;
    final note = e.notes?.trim();
    return Card(
      key: Key('session-entry-$i'),
      color: firstOpen ? theme.colorScheme.primaryContainer : null,
      child: CheckboxListTile(
        value: ended ? null : done,
        tristate: ended,
        onChanged: ended
            ? null
            : (v) => setState(
                () => v == true ? _done.add(e.id) : _done.remove(e.id),
              ),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          '${i + 1}. ${b == null ? (e.techniqueId ?? l10n.blockFreeLabel) : blockTitle(l10n, b)}',
          style: done
              ? const TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (b != null) BlockAttributionLine(block: b),
            if (note != null && note.isNotEmpty && !(b?.isFree ?? false))
              Text(note, style: const TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}
