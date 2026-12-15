import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:hema_app/ui/widgets/empty_state.dart';
import 'package:hema_app/ui/widgets/passage_image_widget.dart';

/// Reader for passages that sit directly under a work (no chapter).
class WorkPassagesScreen extends ConsumerWidget {
  const WorkPassagesScreen({
    super.key,
    required this.workId,
    this.focusPassageId,
  });

  final String workId;
  final String? focusPassageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final work = ref.watch(workDetailProvider(workId)).asData?.value;
    final passages = ref.watch(unchapteredPassagesProvider(workId));
    return Scaffold(
      appBar: AppBar(
        title: Text(work?.work.title ?? l10n.unchapteredPassagesTitle),
        actions: [
          TrainingAddAction.work(
            workId: workId,
            workTitle: work?.work.title ?? '',
            loosePassagesOnly: true,
          ),
          const LocaleToggleButton(),
          const AppMenuButton(),
        ],
      ),
      body: passages.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: e.toString()),
        data: (items) {
          if (items.isEmpty) {
            return CatalogEmptyOrLoading(
              emptyMessage: l10n.emptyPassages,
              refreshing: passages.isLoading,
            );
          }
          final focusIndex = items.indexWhere((p) => p.id == focusPassageId);
          final children = <Widget>[
            for (var i = 0; i < items.length; i++) ...[
              if (i == focusIndex)
                FocusedPassage(
                  key: Key('focused-passage-${items[i].id}'),
                  child: PassageCard(passage: items[i]),
                )
              else
                PassageCard(passage: items[i]),
              for (final img in items[i].images) PassageImageCard(image: img),
            ],
          ];
          const padding = EdgeInsets.fromLTRB(16, 16, 16, 96);
          if (focusIndex >= 0) {
            return SingleChildScrollView(
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            );
          }
          return ListView(
            key: const Key('work-passages-list'),
            padding: padding,
            children: children,
          );
        },
      ),
    );
  }
}
