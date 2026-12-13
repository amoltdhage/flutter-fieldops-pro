import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/sync_dao.dart';
import 'daos/work_order_dao.dart';
import 'tables/work_orders_table.dart';

part 'app_database.g.dart';

/// Offline-first encrypted-ready Drift SQLite database configured with WAL mode,
/// foreign keys, and high-throughput composite indexes for 20,000+ work orders.
@DriftDatabase(
  tables: [
    WorkOrders,
    WorkOrderTasks,
    EquipmentAssets,
    EvidenceAttachments,
    SyncMutations,
    ConflictLogs,
  ],
  daos: [WorkOrderDao, SyncDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Constructor for isolated unit/widget/integration tests using in-memory SQLite.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
      await customStatement('PRAGMA journal_mode = WAL;');
      await customStatement('PRAGMA synchronous = NORMAL;');
    },
  );

  /// Queries unsynced mutations queued locally in FIFO order.
  Future<List<SyncMutation>> getPendingMutations() {
    return syncDao.getPendingMutations();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'fieldops_secure.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
