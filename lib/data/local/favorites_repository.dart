import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';

/// Discriminators for [LocalFavorites.targetType].
abstract final class FavoriteTargets {
  static const master = 'master';
  static const technique = 'technique';
}

/// Local star toggles. Rows are never hard-deleted so a later account sync
/// can merge them with last-write-wins on `updatedAt`.
class FavoritesRepository {
  FavoritesRepository(this.db, {DateTime Function()? clock})
    : _clock = clock ?? (() => DateTime.now().toUtc());

  final HemaDatabase db;
  final DateTime Function() _clock;

  Stream<Set<String>> watchIds(String targetType) {
    final q = db.select(db.localFavorites)
      ..where((t) => t.targetType.equals(targetType) & t.isFavorite);
    return q.watch().map((rows) => {for (final r in rows) r.targetId});
  }

  Future<Set<String>> ids(String targetType) async {
    final rows = await (db.select(
      db.localFavorites,
    )..where((t) => t.targetType.equals(targetType) & t.isFavorite)).get();
    return {for (final r in rows) r.targetId};
  }

  Future<void> setFavorite(String targetType, String targetId, bool value) {
    return db
        .into(db.localFavorites)
        .insertOnConflictUpdate(
          LocalFavoritesCompanion.insert(
            targetType: targetType,
            targetId: targetId,
            isFavorite: Value(value),
            updatedAt: _clock(),
            pendingRemoteSync: const Value(true),
          ),
        );
  }

  Future<bool> toggle(String targetType, String targetId) async {
    final row =
        await (db.select(db.localFavorites)..where(
              (t) =>
                  t.targetType.equals(targetType) & t.targetId.equals(targetId),
            ))
            .getSingleOrNull();
    final next = !(row?.isFavorite ?? false);
    await setFavorite(targetType, targetId, next);
    return next;
  }
}

/// Stable partition: favourites first, each group keeps the incoming order.
List<T> favoritesFirst<T>(
  List<T> items,
  Set<String> favoriteIds,
  String Function(T) idOf,
) {
  if (favoriteIds.isEmpty) return items;
  return [
    ...items.where((i) => favoriteIds.contains(idOf(i))),
    ...items.where((i) => !favoriteIds.contains(idOf(i))),
  ];
}
