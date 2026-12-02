import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class TrainingListScreen extends ConsumerWidget {
  const TrainingListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final sessions = ref.watch(trainingSessionsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.trainingTitle),
        actions: const [LocaleToggleButton(), SearchButton(), AccountButton()],
      ),
      body: sessions.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (items) {
          // Training is deferred; keep the tab so the 3-destination
          // shell stays stable, and show a modest "coming soon".
          if (items.isEmpty) {
            return EmptyState(
              message: l10n.trainingComingSoon,
              icon: Icons.sports_martial_arts_outlined,
            );
          }
          final dateFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final s = items[index];
              return Card(
                child: ListTile(
                  title: Text(s.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(dateFmt.format(s.startedAt.toLocal())),
                      if (s.notes != null && s.notes!.isNotEmpty)
                        Text(s.notes!),
                      Text(l10n.localOnly),
                    ],
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Kept for the later training release; hidden from the UI for now.
  // ignore: unused_element
  Future<void> _openCreateDialog(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final titleCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.createSession),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: InputDecoration(labelText: l10n.sessionTitleLabel),
                autofocus: true,
              ),
              TextField(
                controller: notesCtrl,
                decoration: InputDecoration(labelText: l10n.sessionNotesLabel),
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.save),
            ),
          ],
        );
      },
    );
    if (ok == true && titleCtrl.text.trim().isNotEmpty) {
      await ref
          .read(contentRepositoryProvider)
          .addTrainingSession(
            id: const Uuid().v4(),
            title: titleCtrl.text.trim(),
            startedAt: DateTime.now(),
            notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
          );
      ref.invalidate(trainingSessionsProvider);
      await ref.read(trainingSyncControllerProvider.notifier).sync();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.sessionCreated)));
      }
    }
    titleCtrl.dispose();
    notesCtrl.dispose();
  }
}
