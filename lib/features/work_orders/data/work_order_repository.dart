import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/checksum_utils.dart';

/// Offline-first repository guaranteeing every mutation is atomically
/// persisted to Drift SQLite and enqueued in [SyncMutations].
class WorkOrderRepository {
  WorkOrderRepository({
    required this._db,
    required this._locationService,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final LocationService _locationService;
  final Uuid _uuid;

  Future<void> toggleTaskAndQueueMutation({
    required String workOrderId,
    required String taskId,
    required bool isCompleted,
    required String technicianId,
  }) async {
    await _db.transaction(() async {
      final order = await _db.workOrderDao.getWorkOrderById(workOrderId);
      if (order == null) return;

      final previousTasks = await _db.workOrderDao.getTasksForOrder(
        workOrderId,
      );
      final previousCompleted =
          previousTasks.where((t) => t.isCompleted).map((t) => t.id).toList()
            ..sort();

      await _db.workOrderDao.toggleTask(
        taskId: taskId,
        isCompleted: isCompleted,
        technicianId: technicianId,
      );

      final updatedTasks = await _db.workOrderDao.getTasksForOrder(workOrderId);
      final updatedCompleted =
          updatedTasks.where((t) => t.isCompleted).map((t) => t.id).toList()
            ..sort();

      final nextStatus =
          updatedCompleted.length == updatedTasks.length &&
              updatedTasks.isNotEmpty
          ? 'completed'
          : (updatedCompleted.isNotEmpty ? 'in_progress' : order.status);

      final nextVersion = order.version + 1;

      await _db.workOrderDao.updateWorkOrderFields(
        order.id,
        WorkOrdersCompanion(
          status: Value(nextStatus),
          version: Value(nextVersion),
          isSynced: const Value(false),
          updatedAt: Value(DateTime.now().toUtc()),
        ),
      );

      final baseSnapshot = {
        'status': order.status,
        'priority': order.priority,
        'completedTaskIds': previousCompleted,
        'notes': order.notes,
        'version': order.version,
      };
      final payload = {
        'status': nextStatus,
        'priority': order.priority,
        'completedTaskIds': updatedCompleted,
        'notes': order.notes,
        'version': nextVersion,
      };

      await _db.syncDao.enqueueMutation(
        SyncMutationsCompanion.insert(
          entityId: workOrderId,
          entityType: const Value('work_order'),
          mutationType: 'UPDATE',
          payloadJson: jsonEncode(payload),
          baseSnapshotJson: Value(jsonEncode(baseSnapshot)),
          baseVersion: Value(order.version),
          checksum: Value(ChecksumUtils.sha256OfMap(payload)),
          createdAt: DateTime.now().toUtc(),
        ),
      );
    });
  }

  Future<void> captureEvidenceAndQueue({
    required String workOrderId,
    required String kind,
    required String label,
    required String technicianId,
    String? equipmentId,
    int durationSeconds = 0,
    int byteSize = 1840200,
  }) async {
    final coord = await _locationService.getCurrentCoordinate();
    final evidenceId = 'EV-${_uuid.v4().substring(0, 8).toUpperCase()}';
    final filePath =
        '/app/docs/${workOrderId.toLowerCase()}_${evidenceId.toLowerCase()}.${kind == 'voice_memo' ? 'm4a' : 'jpg'}';
    final metadataJson = ChecksumUtils.buildEvidenceMetadataJson(
      technicianId: technicianId,
      coordinate: coord,
      captureKind: kind,
      equipmentId: equipmentId,
    );

    await _db.transaction(() async {
      await _db.workOrderDao.insertEvidence(
        EvidenceAttachmentsCompanion.insert(
          id: evidenceId,
          workOrderId: workOrderId,
          kind: kind,
          label: label,
          filePath: filePath,
          metadataJson: metadataJson,
          durationSeconds: Value(durationSeconds),
          byteSize: Value(byteSize),
          createdAt: DateTime.now().toUtc(),
        ),
      );

      final payload = {
        'evidenceId': evidenceId,
        'workOrderId': workOrderId,
        'kind': kind,
        'label': label,
        'uri': filePath,
        'sizeBytes': byteSize,
        'gpsLat': coord.latitude,
        'gpsLng': coord.longitude,
      };

      await _db.syncDao.enqueueMutation(
        SyncMutationsCompanion.insert(
          entityId: evidenceId,
          entityType: const Value('evidence'),
          mutationType: 'CREATE',
          payloadJson: jsonEncode(payload),
          baseVersion: const Value(1),
          checksum: Value(ChecksumUtils.sha256OfMap(payload)),
          createdAt: DateTime.now().toUtc(),
        ),
      );
    });
  }

  Future<void> saveWorkOrderNotesAndQueue({
    required String workOrderId,
    required String notes,
    required String status,
  }) async {
    await _db.transaction(() async {
      final order = await _db.workOrderDao.getWorkOrderById(workOrderId);
      if (order == null) return;
      final tasks = await _db.workOrderDao.getTasksForOrder(workOrderId);
      final completed =
          tasks.where((t) => t.isCompleted).map((t) => t.id).toList()..sort();

      final nextVersion = order.version + 1;
      await _db.workOrderDao.updateWorkOrderFields(
        order.id,
        WorkOrdersCompanion(
          notes: Value(notes),
          status: Value(status),
          version: Value(nextVersion),
          isSynced: const Value(false),
          updatedAt: Value(DateTime.now().toUtc()),
        ),
      );

      final baseSnapshot = {
        'status': order.status,
        'priority': order.priority,
        'completedTaskIds': completed,
        'notes': order.notes,
        'version': order.version,
      };
      final payload = {
        'status': status,
        'priority': order.priority,
        'completedTaskIds': completed,
        'notes': notes,
        'version': nextVersion,
      };

      await _db.syncDao.enqueueMutation(
        SyncMutationsCompanion.insert(
          entityId: workOrderId,
          entityType: const Value('work_order'),
          mutationType: 'UPDATE',
          payloadJson: jsonEncode(payload),
          baseSnapshotJson: Value(jsonEncode(baseSnapshot)),
          baseVersion: Value(order.version),
          checksum: Value(ChecksumUtils.sha256OfMap(payload)),
          createdAt: DateTime.now().toUtc(),
        ),
      );
    });
  }
}
