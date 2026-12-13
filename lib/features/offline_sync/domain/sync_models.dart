import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/services/conflict_resolver.dart';

part 'sync_models.freezed.dart';

enum SyncPhase { idle, syncing, success, error }

@freezed
abstract class SyncMutationEntity with _$SyncMutationEntity {
  const factory SyncMutationEntity({
    required int id,
    required String entityId,
    required String entityType,
    required String mutationType,
    required String payloadJson,
    required String baseSnapshotJson,
    required int baseVersion,
    required String checksum,
    required int retryCount,
    String? lastError,
    required DateTime createdAt,
  }) = _SyncMutationEntity;
}

@freezed
abstract class ConflictLogEntity with _$ConflictLogEntity {
  const factory ConflictLogEntity({
    required int id,
    required String entityId,
    required String strategy,
    required String localPayloadJson,
    required String remotePayloadJson,
    required String resolvedPayloadJson,
    required String divergedFieldsJson,
    required DateTime resolvedAt,
  }) = _ConflictLogEntity;
}

@freezed
abstract class SyncDashboardState with _$SyncDashboardState {
  const factory SyncDashboardState({
    @Default(SyncPhase.idle) SyncPhase phase,
    @Default(ConflictStrategy.operationalTransform) ConflictStrategy strategy,
    @Default(0) int lastSyncedCount,
    @Default(0) int lastConflictsResolved,
    DateTime? lastSyncAt,
    String? lastMessage,
  }) = _SyncDashboardState;
}
