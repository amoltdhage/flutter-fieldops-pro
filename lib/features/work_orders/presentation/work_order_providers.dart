import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_mappers.dart';
import '../../../core/providers/core_providers.dart';
import '../data/work_order_repository.dart';
import '../domain/work_order_models.dart';

part 'work_order_providers.g.dart';

@Riverpod(keepAlive: true)
WorkOrderRepository workOrderRepository(Ref ref) {
  return WorkOrderRepository(
    db: ref.watch(appDatabaseProvider),
    locationService: ref.watch(locationServiceProvider),
  );
}

@riverpod
class WorkOrderFilter extends _$WorkOrderFilter {
  @override
  WorkOrderFilterState build() => const WorkOrderFilterState();

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query, pageSize: 100);
  }

  void setPriorityFilter(String? priority) {
    state = state.copyWith(priorityFilter: priority, pageSize: 100);
  }

  void setStatusFilter(String? status) {
    state = state.copyWith(statusFilter: status, pageSize: 100);
  }

  void loadMore() {
    state = state.copyWith(pageSize: state.pageSize + 100);
  }
}

@riverpod
Stream<List<WorkOrderEntity>> workOrderList(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  final filter = ref.watch(workOrderFilterProvider);
  return db.workOrderDao
      .watchWorkOrders(
        searchQuery: filter.searchQuery,
        priorityFilter: filter.priorityFilter,
        statusFilter: filter.statusFilter,
        limit: filter.pageSize,
      )
      .map((rows) => rows.map((r) => r.toEntity()).toList());
}

@riverpod
Stream<int> totalWorkOrderCount(Ref ref) {
  return ref.watch(appDatabaseProvider).workOrderDao.watchWorkOrderCount();
}

@riverpod
Stream<WorkOrderEntity?> workOrderDetail(Ref ref, String workOrderId) {
  return ref
      .watch(appDatabaseProvider)
      .workOrderDao
      .watchWorkOrderById(workOrderId)
      .map((row) => row?.toEntity());
}

@riverpod
Stream<List<WorkOrderTaskEntity>> workOrderChecklist(
  Ref ref,
  String workOrderId,
) {
  return ref
      .watch(appDatabaseProvider)
      .workOrderDao
      .watchTasksForOrder(workOrderId)
      .map((rows) => rows.map((r) => r.toEntity()).toList());
}

@riverpod
Stream<List<EvidenceEntity>> workOrderEvidence(Ref ref, String workOrderId) {
  return ref
      .watch(appDatabaseProvider)
      .workOrderDao
      .watchEvidenceForOrder(workOrderId)
      .map((rows) => rows.map((r) => r.toEntity()).toList());
}
