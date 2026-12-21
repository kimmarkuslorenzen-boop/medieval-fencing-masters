import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/training_remote.dart';

/// Binds the on-device training data to one account (review finding
/// C1/S2/B3).
///
/// Training data is stored without a user id. Before this guard, signing
/// in with a second account on the same device made the sync treat the
/// first account's synced rows as "deleted elsewhere" (local delete) and
/// upload its unsynced rows into the second account.
///
/// Rules:
/// * The first account that syncs on this device becomes the owner.
/// * A different account never syncs these rows: nothing is uploaded,
///   downloaded or deleted ([reasonMismatch]).
/// * Data from before this guard (synced rows but no owner recorded) is
///   bound only if the server proves that at least one of those rows
///   belongs to the signed-in account; otherwise sync stays off
///   ([reasonUnknown]).
class TrainingAccountGuard {
  TrainingAccountGuard({required HemaDatabase database, required this.remote})
    : _db = database;

  static const ownerKey = 'training_owner_user_id';
  static const reasonMismatch = 'account-mismatch';
  static const reasonUnknown = 'account-unknown';

  final HemaDatabase _db;
  final TrainingRemote remote;

  /// Null when [userId] may sync the local training data, otherwise the
  /// reason why not.
  Future<String?> check(String userId) async {
    final owner = await _db.readKv(ownerKey);
    if (owner == userId) return null;
    if (owner != null) return reasonMismatch;

    final synced = await _db.syncedTrainingIds();
    if (synced.folderIds.isNotEmpty || synced.sessionIds.isNotEmpty) {
      final proof = await _ownsAny(synced.folderIds, synced.sessionIds);
      if (!proof) return reasonUnknown;
    }
    await _db.writeKv(ownerKey, userId);
    return null;
  }

  Future<bool> _ownsAny(List<String> folderIds, List<String> sessionIds) async {
    // Row-level security limits every select to the signed-in user.
    if (folderIds.isNotEmpty) {
      final rows = await remote.selectIn(
        'training_folders',
        'id',
        folderIds.take(200).toList(),
      );
      if (rows.isNotEmpty) return true;
    }
    if (sessionIds.isNotEmpty) {
      final rows = await remote.selectIn(
        'training_sessions',
        'id',
        sessionIds.take(200).toList(),
      );
      if (rows.isNotEmpty) return true;
    }
    return false;
  }

  /// Account the local training data belongs to, if any.
  Future<String?> owner() => _db.readKv(ownerKey);
}
