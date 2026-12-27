import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/data/local/bookmarks_repository.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/providers/providers.dart';

final trainingRepositoryProvider = Provider<TrainingRepository>((ref) {
  return TrainingRepository(ref.watch(hemaDatabaseProvider));
});

final trainingFoldersProvider = StreamProvider<List<FolderSummary>>((ref) {
  return ref.watch(trainingRepositoryProvider).watchFolders();
});

final trainingFolderProvider = StreamProvider.family<FolderDetail?, String>((
  ref,
  id,
) {
  return ref.watch(trainingRepositoryProvider).watchFolder(id);
});

final techniqueProgressProvider =
    StreamProvider<Map<String, TechniqueProgress>>((ref) {
      return ref.watch(trainingRepositoryProvider).watchProgress();
    });

/// Export selection across the technique list and the training tab
/// (mixed selection: techniques, folders and blocks together).
class ExportSelectionState {
  const ExportSelectionState({
    this.active = false,
    this.selection = const TrainingSelection(),
  });

  final bool active;
  final TrainingSelection selection;
}

class ExportSelectionController extends Notifier<ExportSelectionState> {
  @override
  ExportSelectionState build() => const ExportSelectionState();

  void start() =>
      state = ExportSelectionState(active: true, selection: state.selection);

  void clear() => state = const ExportSelectionState();

  void toggle({String? folderId, String? blockId, String? techniqueId}) {
    state = ExportSelectionState(
      active: true,
      selection: state.selection.toggle(
        folderId: folderId,
        blockId: blockId,
        techniqueId: techniqueId,
      ),
    );
  }
}

final exportSelectionProvider =
    NotifierProvider<ExportSelectionController, ExportSelectionState>(
      ExportSelectionController.new,
    );

/// Every folder with blocks (tree order, full paths) for "Alle Blöcke".
final trainingAllBlocksProvider = StreamProvider<List<NestedFolderBlocks>>((
  ref,
) {
  return ref.watch(trainingRepositoryProvider).watchAllBlocksGrouped();
});

final bookmarksRepositoryProvider = Provider<BookmarksRepository>((ref) {
  return BookmarksRepository(ref.watch(hemaDatabaseProvider));
});

final bookmarkMarksProvider = StreamProvider<Map<String, String>>((ref) {
  return ref.watch(bookmarksRepositoryProvider).watchMarks();
});

final bookmarkResumesProvider = StreamProvider<Map<String, String>>((ref) {
  return ref.watch(bookmarksRepositoryProvider).watchResumes();
});

final bookmarkListProvider = StreamProvider<List<Bookmark>>((ref) {
  return ref.watch(bookmarksRepositoryProvider).watchAll();
});
