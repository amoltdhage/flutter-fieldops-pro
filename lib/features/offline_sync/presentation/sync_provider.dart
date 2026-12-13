import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_mappers.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/conflict_resolver.dart';
import '../domain/sync_models.dart';

part 'sync_provider.g.dart';

@riverpod
Stream<List<SyncMutationEntity>> pendingMutations(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .syncDao
      .watchPendingMutations()
      .map((rows) => rows.map((r) => r.toEntity()).toList());
}

@riverpod
Stream<int> pendingMutationCount(Ref ref) {
  return ref.watch(appDatabaseProvider).syncDao.watchPendingCount();
}

@riverpod
Stream<List<ConflictLogEntity>> conflictLogs(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .syncDao
      .watchConflictLogs()
      .map((rows) => rows.map((r) => r.toEntity()).toList());
}

@Riverpod(keepAlive: true)
class SyncController extends _$SyncController {
  @override
  SyncDashboardState build() => const SyncDashboardState();

  void setStrategy(ConflictStrategy strategy) {
    state = state.copyWith(strategy: strategy);
  }

  Future<void> processSyncQueue() async {
    final db = ref.read(appDatabaseProvider);
    final api = ref.read(apiClientProvider);
    final resolver = ref.read(conflictResolverProvider);
    final isOnline = ref.read(networkOnlineProvider);

    if (!isOnline) {
      state = state.copyWith(
        phase: SyncPhase.error,
        lastMessage: 'Sync deferred: Device is in Offline Cached Mode.',
      );
      return;
    }

    state = state.copyWith(
      phase: SyncPhase.syncing,
      lastMessage: 'Replaying FIFO SQLite mutation queue...',
    );

    var syncedCount = 0;
    var conflictCount = 0;

    try {
      final mutations = await db.syncDao.getPendingMutations();

      for (final mutation in mutations) {
        final localPayload =
            jsonDecode(mutation.payloadJson) as Map<String, dynamic>;
        final baseSnapshot =
            jsonDecode(mutation.baseSnapshotJson) as Map<String, dynamic>;

        try {
          var response = await api.pushMutation(
            entityId: mutation.entityId,
            mutationType: mutation.mutationType,
            payload: localPayload,
            baseVersion: mutation.baseVersion,
            clientTimestamp: mutation.createdAt,
          );

          if (response.conflictDetected && response.remotePayload != null) {
            final resolution = resolver.resolve(
              strategy: state.strategy,
              base: baseSnapshot,
              local: localPayload,
              remote: response.remotePayload!,
              localTimestamp: mutation.createdAt,
              remoteTimestamp:
                  response.remoteTimestamp ?? DateTime.now().toUtc(),
            );

            await db.syncDao.insertConflictLog(
              ConflictLogsCompanion.insert(
                entityId: mutation.entityId,
                strategy: state.strategy.wireValue,
                localPayloadJson: jsonEncode(localPayload),
                remotePayloadJson: jsonEncode(response.remotePayload),
                resolvedPayloadJson: jsonEncode(resolution.resolvedPayload),
                divergedFieldsJson: jsonEncode(resolution.divergedFields),
                resolvedAt: DateTime.now().toUtc(),
              ),
            );

            // Re-push the OT/LWW resolved payload against the latest server version.
            response = await api.pushMutation(
              entityId: mutation.entityId,
              mutationType: mutation.mutationType,
              payload: resolution.resolvedPayload,
              baseVersion: response.serverVersion,
              clientTimestamp: DateTime.now().toUtc(),
            );

            if (mutation.entityType == 'work_order') {
              await _applyResolvedWorkOrderLocally(
                db: db,
                workOrderId: mutation.entityId,
                resolvedPayload: resolution.resolvedPayload,
                serverVersion: response.serverVersion,
              );
            }
            conflictCount++;
          } else if (mutation.entityType == 'work_order') {
            await db.workOrderDao.markWorkOrderSynced(
              mutation.entityId,
              serverVersion: response.serverVersion,
            );
          }

          if (response.statusCode == 200) {
            await db.syncDao.removeMutation(mutation.id);
            syncedCount++;
          }
        } catch (err) {
          await db.syncDao.recordRetryFailure(mutation.id, err.toString());
          state = state.copyWith(
            phase: SyncPhase.error,
            lastSyncedCount: syncedCount,
            lastConflictsResolved: conflictCount,
            lastMessage: 'Sync interrupted on ${mutation.entityId}: $err',
          );
          return;
        }
      }

      state = state.copyWith(
        phase: SyncPhase.success,
        lastSyncedCount: syncedCount,
        lastConflictsResolved: conflictCount,
        lastSyncAt: DateTime.now().toUtc(),
        lastMessage: syncedCount == 0
            ? 'All local records are up to date.'
            : 'Synced $syncedCount mutation(s) ($conflictCount OT/LWW merge).',
      );
    } catch (err) {
      state = state.copyWith(
        phase: SyncPhase.error,
        lastMessage: 'Sync engine failure: $err',
      );
    }
  }

  Future<void> _applyResolvedWorkOrderLocally({
    required AppDatabase db,
    required String workOrderId,
    required Map<String, dynamic> resolvedPayload,
    required int serverVersion,
  }) async {
    final existing = await db.workOrderDao.getWorkOrderById(workOrderId);
    if (existing == null) return;

    await db.workOrderDao.updateWorkOrderFields(
      workOrderId,
      WorkOrdersCompanion(
        status: Value(resolvedPayload['status']?.toString() ?? existing.status),
        notes: Value(resolvedPayload['notes']?.toString() ?? existing.notes),
        version: Value(serverVersion),
        isSynced: const Value(true),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> purgeQueue() async {
    final db = ref.read(appDatabaseProvider);
    await db.syncDao.purgeMutations();
    state = state.copyWith(
      phase: SyncPhase.idle,
      lastMessage: 'Local mutation queue purged.',
    );
  }
}
