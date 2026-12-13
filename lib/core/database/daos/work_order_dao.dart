import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/work_orders_table.dart';

part 'work_order_dao.g.dart';

/// High-throughput DAO for 20,000+ local work orders, equipment assets,
/// checklist tasks, and evidence attachments.
@DriftAccessor(
  tables: [WorkOrders, WorkOrderTasks, EquipmentAssets, EvidenceAttachments],
)
class WorkOrderDao extends DatabaseAccessor<AppDatabase>
    with _$WorkOrderDaoMixin {
  WorkOrderDao(super.db);

  /// Streams paginated work orders filtered by search query, priority, or status.
  Stream<List<WorkOrder>> watchWorkOrders({
    String searchQuery = '',
    String? priorityFilter,
    String? statusFilter,
    int limit = 100,
    int offset = 0,
  }) {
    final query = select(workOrders);

    query.where((tbl) {
      Expression<bool> predicate = const Constant(true);

      if (priorityFilter != null && priorityFilter.isNotEmpty) {
        predicate = predicate & tbl.priority.equals(priorityFilter);
      }
      if (statusFilter != null && statusFilter.isNotEmpty) {
        predicate = predicate & tbl.status.equals(statusFilter);
      }
      final trimmed = searchQuery.trim();
      if (trimmed.isNotEmpty) {
        final pattern = '%$trimmed%';
        predicate =
            predicate &
            (tbl.id.like(pattern) |
                tbl.title.like(pattern) |
                tbl.sector.like(pattern));
      }
      return predicate;
    });

    query
      ..orderBy([
        (t) => OrderingTerm.asc(t.scheduledDate),
        (t) => OrderingTerm.desc(t.updatedAt),
      ])
      ..limit(limit, offset: offset);

    return query.watch();
  }

  /// Fetches a page of work orders synchronously/async for benchmarking or lazy load.
  Future<List<WorkOrder>> fetchWorkOrderPage({
    int limit = 100,
    int offset = 0,
    String? priorityFilter,
  }) {
    final query = select(workOrders);
    if (priorityFilter != null && priorityFilter.isNotEmpty) {
      query.where((t) => t.priority.equals(priorityFilter));
    }
    query
      ..orderBy([(t) => OrderingTerm.asc(t.scheduledDate)])
      ..limit(limit, offset: offset);
    return query.get();
  }

  Future<int> countWorkOrders() async {
    final countExp = workOrders.id.count();
    final query = selectOnly(workOrders)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Stream<int> watchWorkOrderCount() {
    final countExp = workOrders.id.count();
    final query = selectOnly(workOrders)..addColumns([countExp]);
    return query.watchSingle().map((row) => row.read(countExp) ?? 0);
  }

  Stream<WorkOrder?> watchWorkOrderById(String id) {
    return (select(
      workOrders,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Future<WorkOrder?> getWorkOrderById(String id) {
    return (select(
      workOrders,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<List<WorkOrderTask>> watchTasksForOrder(String workOrderId) {
    return (select(workOrderTasks)
          ..where((t) => t.workOrderId.equals(workOrderId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<List<WorkOrderTask>> getTasksForOrder(String workOrderId) {
    return (select(workOrderTasks)
          ..where((t) => t.workOrderId.equals(workOrderId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Stream<List<EvidenceAttachment>> watchEvidenceForOrder(String workOrderId) {
    return (select(evidenceAttachments)
          ..where((t) => t.workOrderId.equals(workOrderId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<void> upsertWorkOrder(WorkOrdersCompanion entry) async {
    await into(workOrders).insertOnConflictUpdate(entry);
  }

  Future<void> updateWorkOrderFields(
    String id,
    WorkOrdersCompanion entry,
  ) async {
    await (update(workOrders)..where((t) => t.id.equals(id))).write(entry);
  }

  Future<void> upsertTasks(List<WorkOrderTasksCompanion> entries) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(workOrderTasks, entries);
    });
  }

  Future<void> toggleTask({
    required String taskId,
    required bool isCompleted,
    required String technicianId,
  }) async {
    await (update(workOrderTasks)..where((t) => t.id.equals(taskId))).write(
      WorkOrderTasksCompanion(
        isCompleted: Value(isCompleted),
        completedBy: Value(isCompleted ? technicianId : null),
        completedAt: Value(isCompleted ? DateTime.now().toUtc() : null),
      ),
    );
  }

  Future<void> insertEvidence(EvidenceAttachmentsCompanion entry) async {
    await into(evidenceAttachments).insertOnConflictUpdate(entry);
  }

  Future<void> markWorkOrderSynced(String id, {int? serverVersion}) async {
    await (update(workOrders)..where((t) => t.id.equals(id))).write(
      WorkOrdersCompanion(
        isSynced: const Value(true),
        version: serverVersion != null
            ? Value(serverVersion)
            : const Value.absent(),
      ),
    );
  }

  Future<void> upsertEquipmentAsset(EquipmentAssetsCompanion entry) async {
    await into(equipmentAssets).insertOnConflictUpdate(entry);
  }

  Stream<List<EquipmentAsset>> watchEquipmentAssets() {
    return select(equipmentAssets).watch();
  }

  Future<EquipmentAsset?> findEquipmentByCode(String code) {
    final normalized = code.trim();
    return (select(equipmentAssets)..where(
          (t) =>
              t.barcodeValue.equals(normalized) |
              t.beaconUuid.equals(normalized) |
              t.id.equals(normalized),
        ))
        .getSingleOrNull();
  }

  Future<void> verifyEquipmentAsset(String assetId) async {
    await (update(equipmentAssets)..where((t) => t.id.equals(assetId))).write(
      EquipmentAssetsCompanion(
        isVerified: const Value(true),
        lastVerifiedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  /// Inserts thousands of work orders in an atomic SQLite batch for scale verification.
  Future<void> insertWorkOrdersBatch(List<WorkOrdersCompanion> entries) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(workOrders, entries);
    });
  }
}
