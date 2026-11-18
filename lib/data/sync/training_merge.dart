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
}

class TrainingSyncReport {
  const TrainingSyncReport({
    this.uploaded = 0,
    this.downloaded = 0,
    this.deletedRemote = 0,
    this.skipped = 0,
    this.entriesUploaded = 0,
    this.entriesDownloaded = 0,
    this.error,
    this.skippedReason,
  });

  final int uploaded;
  final int downloaded;
  final int deletedRemote;
  final int skipped;
  final int entriesUploaded;
  final int entriesDownloaded;
  final String? error;
  final String? skippedReason;

  bool get isSuccess => error == null;
}
