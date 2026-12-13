import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/work_orders_table.dart';

part 'sync_dao.g.dart';

/// DAO managing the offline FIFO mutation queue and OT conflict audit log.
@DriftAccessor(tables: [SyncMutations, ConflictLogs])
class SyncDao extends DatabaseAccessor<AppDatabase> with _$SyncDaoMixin {
  SyncDao(super.db);

  Future<int> enqueueMutation(SyncMutationsCompanion mutation) {
    return into(syncMutations).insert(mutation);
  }

  Future<List<SyncMutation>> getPendingMutations() {
    return (select(
      syncMutations,
    )..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).get();
  }

  Stream<List<SyncMutation>> watchPendingMutations() {
    return (select(
      syncMutations,
    )..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).watch();
  }

  Stream<int> watchPendingCount() {
    final countExp = syncMutations.id.count();
    final query = selectOnly(syncMutations)..addColumns([countExp]);
    return query.watchSingle().map((row) => row.read(countExp) ?? 0);
  }

  Future<void> removeMutation(int id) async {
    await (delete(syncMutations)..where((t) => t.id.equals(id))).go();
  }

  Future<void> recordRetryFailure(int id, String errorMessage) async {
    final existing = await (select(
      syncMutations,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing == null) return;
    await (update(syncMutations)..where((t) => t.id.equals(id))).write(
      SyncMutationsCompanion(
        retryCount: Value(existing.retryCount + 1),
        lastError: Value(errorMessage),
      ),
    );
  }

  Future<int> purgeMutations() {
    return delete(syncMutations).go();
  }

  Future<int> insertConflictLog(ConflictLogsCompanion entry) {
    return into(conflictLogs).insert(entry);
  }

  Stream<List<ConflictLog>> watchConflictLogs() {
    return (select(conflictLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.resolvedAt)])
          ..limit(50))
        .watch();
  }

  Future<int> purgeConflictLogs() {
    return delete(conflictLogs).go();
  }
}
