import 'package:freezed_annotation/freezed_annotation.dart';

part 'work_order_models.freezed.dart';
part 'work_order_models.g.dart';

enum WorkOrderPriority {
  critical('critical', 'CRITICAL'),
  high('high', 'HIGH'),
  medium('medium', 'MEDIUM'),
  low('low', 'LOW');

  const WorkOrderPriority(this.wireValue, this.label);

  final String wireValue;
  final String label;

  static WorkOrderPriority fromWire(String value) {
    return WorkOrderPriority.values.firstWhere(
      (p) => p.wireValue == value.toLowerCase(),
      orElse: () => WorkOrderPriority.medium,
    );
  }
}

enum WorkOrderStatus {
  pending('pending', 'Pending Review'),
  enRoute('en_route', 'En Route'),
  inProgress('in_progress', 'In Progress'),
  completed('completed', 'Completed');

  const WorkOrderStatus(this.wireValue, this.label);

  final String wireValue;
  final String label;

  static WorkOrderStatus fromWire(String value) {
    return WorkOrderStatus.values.firstWhere(
      (s) => s.wireValue == value.toLowerCase(),
      orElse: () => WorkOrderStatus.pending,
    );
  }
}

@freezed
abstract class WorkOrderEntity with _$WorkOrderEntity {
  const factory WorkOrderEntity({
    required String id,
    required String title,
    required String description,
    required String status,
    required String priority,
    required String sector,
    String? equipmentId,
    required String assignedTechnician,
    required String notes,
    required double latitude,
    required double longitude,
    required int version,
    required DateTime scheduledDate,
    required bool isSynced,
    required DateTime updatedAt,
  }) = _WorkOrderEntity;

  factory WorkOrderEntity.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderEntityFromJson(json);
}

@freezed
abstract class WorkOrderTaskEntity with _$WorkOrderTaskEntity {
  const factory WorkOrderTaskEntity({
    required String id,
    required String workOrderId,
    required int sortOrder,
    required String title,
    required bool isCompleted,
    String? completedBy,
    DateTime? completedAt,
  }) = _WorkOrderTaskEntity;

  factory WorkOrderTaskEntity.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderTaskEntityFromJson(json);
}

@freezed
abstract class EquipmentAssetEntity with _$EquipmentAssetEntity {
  const factory EquipmentAssetEntity({
    required String id,
    required String assetName,
    required String beaconUuid,
    required String barcodeValue,
    required String sector,
    required double latitude,
    required double longitude,
    required bool isVerified,
    DateTime? lastVerifiedAt,
  }) = _EquipmentAssetEntity;

  factory EquipmentAssetEntity.fromJson(Map<String, dynamic> json) =>
      _$EquipmentAssetEntityFromJson(json);
}

@freezed
abstract class EvidenceEntity with _$EvidenceEntity {
  const factory EvidenceEntity({
    required String id,
    required String workOrderId,
    required String kind,
    required String label,
    required String filePath,
    required String metadataJson,
    required int durationSeconds,
    required int byteSize,
    required DateTime createdAt,
  }) = _EvidenceEntity;

  factory EvidenceEntity.fromJson(Map<String, dynamic> json) =>
      _$EvidenceEntityFromJson(json);
}

@freezed
abstract class WorkOrderFilterState with _$WorkOrderFilterState {
  const factory WorkOrderFilterState({
    @Default('') String searchQuery,
    String? priorityFilter,
    String? statusFilter,
    @Default(100) int pageSize,
  }) = _WorkOrderFilterState;

  factory WorkOrderFilterState.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderFilterStateFromJson(json);
}
