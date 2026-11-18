import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/sync/training_merge.dart';

void main() {
  const merge = TrainingMerge();

  test('local-only sessions are uploaded', () {
    final d = merge.session(hasLocal: true, hasRemote: false);
    expect(d.action, MergeAction.upload);
  });

  test('remote-only sessions are downloaded', () {
    final d = merge.session(hasLocal: false, hasRemote: true);
    expect(d.action, MergeAction.download);
  });

  test('last-write-wins uses updated_at', () {
    final earlier = DateTime.utc(2026, 11, 18, 10);
    final later = DateTime.utc(2026, 11, 18, 12);
    expect(
      merge
          .session(
            hasLocal: true,
            hasRemote: true,
            localUpdated: later,
            remoteUpdated: earlier,
          )
          .action,
      MergeAction.upload,
    );
    expect(
      merge
          .session(
            hasLocal: true,
            hasRemote: true,
            localUpdated: earlier,
            remoteUpdated: later,
          )
          .action,
      MergeAction.download,
    );
    expect(
      merge
          .session(
            hasLocal: true,
            hasRemote: true,
            localUpdated: later,
            remoteUpdated: later,
          )
          .action,
      MergeAction.skip,
    );
  });

  test('pending delete wins over timestamps', () {
    final d = merge.session(
      hasLocal: true,
      hasRemote: true,
      localUpdated: DateTime.utc(2026, 11, 18, 20),
      remoteUpdated: DateTime.utc(2026, 11, 18, 10),
      pendingRemoteDelete: true,
    );
    expect(d.action, MergeAction.deleteRemote);
  });
}
