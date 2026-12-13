import '../../features/offline_sync/domain/sync_models.dart';
import '../../features/work_orders/domain/work_order_models.dart';
import 'app_database.dart';

extension WorkOrderMapper on WorkOrder {
  WorkOrderEntity toEntity() => WorkOrderEntity(
    id: id,
    title: title,
    description: description,
    status: status,
    priority: priority,
    sector: sector,
    equipmentId: equipmentId,
    assignedTechnician: assignedTechnician,
    notes: notes,
    latitude: latitude,
    longitude: longitude,
    version: version,
    scheduledDate: scheduledDate,
    isSynced: isSynced,
    updatedAt: updatedAt,
  );
}

extension WorkOrderTaskMapper on WorkOrderTask {
  WorkOrderTaskEntity toEntity() => WorkOrderTaskEntity(
    id: id,
    workOrderId: workOrderId,
    sortOrder: sortOrder,
    title: title,
    isCompleted: isCompleted,
    completedBy: completedBy,
    completedAt: completedAt,
  );
}

extension EquipmentAssetMapper on EquipmentAsset {
  EquipmentAssetEntity toEntity() => EquipmentAssetEntity(
    id: id,
    assetName: assetName,
    beaconUuid: beaconUuid,
    barcodeValue: barcodeValue,
    sector: sector,
    latitude: latitude,
    longitude: longitude,
    isVerified: isVerified,
    lastVerifiedAt: lastVerifiedAt,
  );
}

extension EvidenceAttachmentMapper on EvidenceAttachment {
  EvidenceEntity toEntity() => EvidenceEntity(
    id: id,
    workOrderId: workOrderId,
    kind: kind,
    label: label,
    filePath: filePath,
    metadataJson: metadataJson,
    durationSeconds: durationSeconds,
    byteSize: byteSize,
    createdAt: createdAt,
  );
}

extension SyncMutationMapper on SyncMutation {
  SyncMutationEntity toEntity() => SyncMutationEntity(
    id: id,
    entityId: entityId,
    entityType: entityType,
    mutationType: mutationType,
    payloadJson: payloadJson,
    baseSnapshotJson: baseSnapshotJson,
    baseVersion: baseVersion,
    checksum: checksum,
    retryCount: retryCount,
    lastError: lastError,
    createdAt: createdAt,
  );
}

extension ConflictLogMapper on ConflictLog {
  ConflictLogEntity toEntity() => ConflictLogEntity(
    id: id,
    entityId: entityId,
    strategy: strategy,
    localPayloadJson: localPayloadJson,
    remotePayloadJson: remotePayloadJson,
    resolvedPayloadJson: resolvedPayloadJson,
    divergedFieldsJson: divergedFieldsJson,
    resolvedAt: resolvedAt,
  );
}
