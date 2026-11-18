import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

/// Opens the on-device SQLite database. Tests can pass a [QueryExecutor]
/// such as `NativeDatabase.memory()` from `package:drift/native.dart`.
///
/// This file must stay free of `dart:ffi` / `package:drift/native.dart`
/// imports so a web compile is possible (Drift then uses wasm).
QueryExecutor openConnection({QueryExecutor? override}) {
  if (override != null) return override;
  return driftDatabase(
    name: 'hema',
    native: const DriftNativeOptions(),
    web: kIsWeb
        ? DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          )
        : null,
  );
}
