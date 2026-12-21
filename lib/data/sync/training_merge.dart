/// True when the local copy may be replaced or removed by the sync: it is
/// still exactly the row the merge decision was based on ([snapshot]), or
/// both are absent. Drift rows compare every column, so an edit made while
/// the sync talked to the server is noticed even within the same second
/// (timestamps are stored in whole seconds). Review finding H4.
bool mayOverwrite(Object? current, Object? snapshot) => current == snapshot;

/// Timestamp for a row that changed while it was being uploaded: now, but
/// at least one second after [server] (local timestamps have whole-second
/// resolution). The next run then uploads the newer local state instead of
/// downloading the older server copy (H4).
DateTime laterThan(DateTime? server) {
  final now = DateTime.now().toUtc();
  if (server == null) return now;
  final min = server.toUtc().add(const Duration(seconds: 1));
  return now.isAfter(min) ? now : min;
}

/// Last-write-wins decision for a single record, compared by [updatedAt].
enum MergeAction { upload, download, skip, deleteRemote, deleteLocal }

class MergeDecision {
  const MergeDecision(this.action, {this.reason});

  final MergeAction action;
  final String? reason;
}

/// Pure merge rules, unit-tested without a network.
class TrainingMerge {
  const TrainingMerge();

  MergeDecision session({
    required bool hasLocal,
    required bool hasRemote,
    DateTime? localUpdated,
    DateTime? remoteUpdated,
    bool pendingRemoteSync = false,
    bool pendingRemoteDelete = false,
  }) {
    if (pendingRemoteDelete) {
      if (hasRemote) return const MergeDecision(MergeAction.deleteRemote);
      return const MergeDecision(MergeAction.deleteLocal);
    }
    if (hasLocal && !hasRemote) {
      return const MergeDecision(MergeAction.upload, reason: 'local-only');
    }
    if (!hasLocal && hasRemote) {
      return const MergeDecision(MergeAction.download, reason: 'remote-only');
    }
    if (!hasLocal && !hasRemote) {
      return const MergeDecision(MergeAction.skip);
    }
    final local = localUpdated?.toUtc();
    final remote = remoteUpdated?.toUtc();
    if (local == null && remote == null) {
      return pendingRemoteSync
          ? const MergeDecision(MergeAction.upload)
          : const MergeDecision(MergeAction.skip);
    }
    if (local == null) return const MergeDecision(MergeAction.download);
    if (remote == null) return const MergeDecision(MergeAction.upload);
    if (local.isAfter(remote)) {
      return const MergeDecision(MergeAction.upload, reason: 'local-newer');
    }
    if (remote.isAfter(local)) {
      return const MergeDecision(MergeAction.download, reason: 'remote-newer');
    }
    // Equal timestamps: still upload if the local row was marked dirty, else skip.
    if (pendingRemoteSync) {
      return const MergeDecision(MergeAction.upload, reason: 'pending');
    }
    return const MergeDecision(MergeAction.skip, reason: 'equal');
  }

  /// Folders, blocks and progress (schema v10). Like [session], but a row
  /// that was synced before ([wasSynced]) and is now missing remotely was
  /// deleted on another device: it is removed locally instead of being
  /// re-uploaded, unless it has unsynced local edits.
  MergeDecision record({
    required bool hasLocal,
    required bool hasRemote,
    DateTime? localUpdated,
    DateTime? remoteUpdated,
    bool pendingRemoteSync = false,
    bool pendingRemoteDelete = false,
    bool wasSynced = false,
  }) {
    if (hasLocal &&
        !hasRemote &&
        wasSynced &&
        !pendingRemoteSync &&
        !pendingRemoteDelete) {
      return const MergeDecision(
        MergeAction.deleteLocal,
        reason: 'deleted-remotely',
      );
    }
    return session(
      hasLocal: hasLocal,
      hasRemote: hasRemote,
      localUpdated: localUpdated,
      remoteUpdated: remoteUpdated,
      pendingRemoteSync: pendingRemoteSync,
      pendingRemoteDelete: pendingRemoteDelete,
    );
  }
}

/// Counts of the folder part of a training sync.
class FolderSyncCounts {
  int uploaded = 0;
  int downloaded = 0;
  int deletedRemote = 0;
  int deletedLocal = 0;
  int imagesUploaded = 0;
  int imagesDownloaded = 0;

  int get total =>
      uploaded +
      downloaded +
      deletedRemote +
      deletedLocal +
      imagesUploaded +
      imagesDownloaded;
}

class TrainingSyncReport {
  const TrainingSyncReport({
    this.uploaded = 0,
    this.downloaded = 0,
    this.deletedRemote = 0,
    this.skipped = 0,
    this.entriesUploaded = 0,
    this.entriesDownloaded = 0,
    this.foldersUploaded = 0,
    this.foldersDownloaded = 0,
    this.error,
    this.skippedReason,
  });

  final int uploaded;
  final int downloaded;
  final int deletedRemote;
  final int skipped;
  final int entriesUploaded;
  final int entriesDownloaded;

  /// Folders, blocks, block photos and progress rows (schema v10).
  final int foldersUploaded;
  final int foldersDownloaded;
  final String? error;
  final String? skippedReason;

  bool get isSuccess => error == null;
}
