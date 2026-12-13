import 'package:drift/native.dart';
import 'package:fieldops_pro/core/database/app_database.dart';
import 'package:fieldops_pro/core/network/api_client.dart';
import 'package:fieldops_pro/core/providers/core_providers.dart';
import 'package:fieldops_pro/core/services/location_service.dart';
import 'package:fieldops_pro/core/utils/demo_seed_service.dart';
import 'package:fieldops_pro/features/offline_sync/domain/sync_models.dart';
import 'package:fieldops_pro/features/offline_sync/presentation/sync_provider.dart';
import 'package:fieldops_pro/features/work_orders/data/work_order_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Offline Drift DB & Sync Engine', () {
    late AppDatabase db;
    late ApiClient api;
    late ProviderContainer container;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      api = ApiClient(useSimulatedGateway: true);
      container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          apiClientProvider.overrideWithValue(api),
          locationServiceProvider.overrideWithValue(SimulatedLocationService()),
        ],
      );
      await DemoSeedService(db: db, transport: api).seedIfEmpty();
    });

    tearDown(() async {
      container.dispose();
      await db.close();
    });

    test(
      'checklist toggle atomically updates order and enqueues mutation',
      () async {
        final beforeMutations = await db.getPendingMutations();
        final repo = WorkOrderRepository(
          db: db,
          locationService: SimulatedLocationService(),
        );

        await repo.toggleTaskAndQueueMutation(
          workOrderId: 'WO-9821-BC',
          taskId: 'WO-9821-BC-T3',
          isCompleted: true,
          technicianId: 'TECH-409',
        );

        final afterMutations = await db.getPendingMutations();
        expect(afterMutations.length, equals(beforeMutations.length + 1));

        final order = await db.workOrderDao.getWorkOrderById('WO-9821-BC');
        expect(order, isNotNull);
        expect(order!.isSynced, isFalse);
        expect(order.status, equals('in_progress'));
      },
    );

    test('offline sync defers while offline, then resolves 409 conflict via OT when online', () async {
      container.read(networkOnlineProvider.notifier).setOnline(false);
      await container.read(syncControllerProvider.notifier).processSyncQueue();

      expect(
        container.read(syncControllerProvider).phase,
        equals(SyncPhase.error),
      );
      expect((await db.getPendingMutations()).length, greaterThanOrEqualTo(2));

      container.read(networkOnlineProvider.notifier).setOnline(true);
      await container.read(syncControllerProvider.notifier).processSyncQueue();

      final syncState = container.read(syncControllerProvider);
      expect(syncState.phase, equals(SyncPhase.success));
      expect(syncState.lastConflictsResolved, greaterThanOrEqualTo(1));
      expect(await db.getPendingMutations(), isEmpty);

      final syncedOrder = await db.workOrderDao.getWorkOrderById('WO-9821-BC');
      expect(syncedOrder!.isSynced, isTrue);
    });

    test(
      'supports 20,000+ work orders batch insert and fast indexed query',
      () async {
        final seedService = DemoSeedService(db: db, transport: api);
        final elapsedMs = await seedService.seedScaleBenchmarkOrders(
          count: 20000,
        );
        expect(elapsedMs, lessThan(15000));

        final total = await db.workOrderDao.countWorkOrders();
        expect(total, greaterThanOrEqualTo(20004));

        final page = await db.workOrderDao.fetchWorkOrderPage(
          limit: 100,
          offset: 0,
          priorityFilter: 'critical',
        );
        expect(page.length, equals(100));
      },
    );
  });
}
