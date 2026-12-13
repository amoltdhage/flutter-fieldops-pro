// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_order_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkOrderEntity _$WorkOrderEntityFromJson(Map<String, dynamic> json) =>
    _WorkOrderEntity(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      priority: json['priority'] as String,
      sector: json['sector'] as String,
      equipmentId: json['equipmentId'] as String?,
      assignedTechnician: json['assignedTechnician'] as String,
      notes: json['notes'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      version: (json['version'] as num).toInt(),
      scheduledDate: DateTime.parse(json['scheduledDate'] as String),
      isSynced: json['isSynced'] as bool,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$WorkOrderEntityToJson(_WorkOrderEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
      'priority': instance.priority,
      'sector': instance.sector,
      'equipmentId': instance.equipmentId,
      'assignedTechnician': instance.assignedTechnician,
      'notes': instance.notes,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'version': instance.version,
      'scheduledDate': instance.scheduledDate.toIso8601String(),
      'isSynced': instance.isSynced,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

_WorkOrderTaskEntity _$WorkOrderTaskEntityFromJson(Map<String, dynamic> json) =>
    _WorkOrderTaskEntity(
      id: json['id'] as String,
      workOrderId: json['workOrderId'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool,
      completedBy: json['completedBy'] as String?,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$WorkOrderTaskEntityToJson(
  _WorkOrderTaskEntity instance,
) => <String, dynamic>{
  'id': instance.id,
  'workOrderId': instance.workOrderId,
  'sortOrder': instance.sortOrder,
  'title': instance.title,
  'isCompleted': instance.isCompleted,
  'completedBy': instance.completedBy,
  'completedAt': instance.completedAt?.toIso8601String(),
};

_EquipmentAssetEntity _$EquipmentAssetEntityFromJson(
  Map<String, dynamic> json,
) => _EquipmentAssetEntity(
  id: json['id'] as String,
  assetName: json['assetName'] as String,
  beaconUuid: json['beaconUuid'] as String,
  barcodeValue: json['barcodeValue'] as String,
  sector: json['sector'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  isVerified: json['isVerified'] as bool,
  lastVerifiedAt: json['lastVerifiedAt'] == null
      ? null
      : DateTime.parse(json['lastVerifiedAt'] as String),
);

Map<String, dynamic> _$EquipmentAssetEntityToJson(
  _EquipmentAssetEntity instance,
) => <String, dynamic>{
  'id': instance.id,
  'assetName': instance.assetName,
  'beaconUuid': instance.beaconUuid,
  'barcodeValue': instance.barcodeValue,
  'sector': instance.sector,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'isVerified': instance.isVerified,
  'lastVerifiedAt': instance.lastVerifiedAt?.toIso8601String(),
};

_EvidenceEntity _$EvidenceEntityFromJson(Map<String, dynamic> json) =>
    _EvidenceEntity(
      id: json['id'] as String,
      workOrderId: json['workOrderId'] as String,
      kind: json['kind'] as String,
      label: json['label'] as String,
      filePath: json['filePath'] as String,
      metadataJson: json['metadataJson'] as String,
      durationSeconds: (json['durationSeconds'] as num).toInt(),
      byteSize: (json['byteSize'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$EvidenceEntityToJson(_EvidenceEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workOrderId': instance.workOrderId,
      'kind': instance.kind,
      'label': instance.label,
      'filePath': instance.filePath,
      'metadataJson': instance.metadataJson,
      'durationSeconds': instance.durationSeconds,
      'byteSize': instance.byteSize,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_WorkOrderFilterState _$WorkOrderFilterStateFromJson(
  Map<String, dynamic> json,
) => _WorkOrderFilterState(
  searchQuery: json['searchQuery'] as String? ?? '',
  priorityFilter: json['priorityFilter'] as String?,
  statusFilter: json['statusFilter'] as String?,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 100,
);

Map<String, dynamic> _$WorkOrderFilterStateToJson(
  _WorkOrderFilterState instance,
) => <String, dynamic>{
  'searchQuery': instance.searchQuery,
  'priorityFilter': instance.priorityFilter,
  'statusFilter': instance.statusFilter,
  'pageSize': instance.pageSize,
};
