import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../network/api_client.dart';
import '../utils/checksum_utils.dart';

/// Seeds realistic mission-critical Sector 7 work orders, equipment assets,
/// pending offline mutations, and optional 20,000-row stress datasets.
class DemoSeedService {
  DemoSeedService({required this._db, required this._transport});

  final AppDatabase _db;
  final SyncRemoteTransport _transport;

  Future<void> seedIfEmpty() async {
    final existingCount = await _db.workOrderDao.countWorkOrders();
    if (existingCount > 0) return;

    final now = DateTime.now().toUtc();

    await _db.transaction(() async {
      // Seed Equipment Assets for BLE + QR/Barcode verification
      await _db.workOrderDao.upsertEquipmentAsset(
        EquipmentAssetsCompanion.insert(
          id: 'EQ-TURBINE-04',
          assetName: 'Turbine Generator Unit #4',
          beaconUuid: 'UUID-9821-BC01',
          barcodeValue: 'EQ-TURBINE-04',
          sector: 'Sector 7 - Substation Alpha',
          latitude: 37.77495,
          longitude: -122.41938,
        ),
      );
      await _db.workOrderDao.upsertEquipmentAsset(
        EquipmentAssetsCompanion.insert(
          id: 'EQ-VALVE-B',
          assetName: 'Hydraulic Valve Assembly B',
          beaconUuid: 'UUID-4410-AX02',
          barcodeValue: 'EQ-VALVE-B',
          sector: 'Sector 7 - Substation Alpha',
          latitude: 37.77512,
          longitude: -122.41895,
        ),
      );
      await _db.workOrderDao.upsertEquipmentAsset(
        EquipmentAssetsCompanion.insert(
          id: 'EQ-XFMR-09',
          assetName: 'Substation Transformer T-09',
          beaconUuid: 'UUID-7731-TX09',
          barcodeValue: 'EQ-XFMR-09',
          sector: 'Sector 7 - Substation Alpha',
          latitude: 37.77461,
          longitude: -122.41982,
        ),
      );
      await _db.workOrderDao.upsertEquipmentAsset(
        EquipmentAssetsCompanion.insert(
          id: 'EQ-CRYO-03',
          assetName: 'Cryo Coolant Manifold #3',
          beaconUuid: 'UUID-1180-CM03',
          barcodeValue: 'EQ-CRYO-03',
          sector: 'Sector 8 - North Relay',
          latitude: 37.77544,
          longitude: -122.42010,
        ),
      );

      // Seed Core Priority Work Orders
      final seedOrders = [
        WorkOrdersCompanion.insert(
          id: 'WO-9821-BC',
          title: 'Turbine Generator #4 Thermal Fault',
          description: 'High-bearing thermal spike (+18.4°C delta) detected on rotor housing. Lockout/tagout required prior to lubrication.',
          status: 'en_route',
          priority: 'critical',
          sector: const Value('Sector 7 - Substation Alpha'),
          equipmentId: const Value('EQ-TURBINE-04'),
          notes: const Value('Initial thermal camera baseline captured.'),
          latitude: const Value(37.77495),
          longitude: const Value(-122.41938),
          version: const Value(2),
          scheduledDate: now.add(const Duration(hours: 1)),
          isSynced: const Value(false),
          updatedAt: now.subtract(const Duration(minutes: 12)),
        ),
        WorkOrdersCompanion.insert(
          id: 'WO-9822-TX',
          title: 'Substation Transformer T-09 Inspection',
          description: 'Quarterly dielectric oil sampling and bushing infrared verification.',
          status: 'pending',
          priority: 'high',
          sector: const Value('Sector 7 - Substation Alpha'),
          equipmentId: const Value('EQ-XFMR-09'),
          latitude: const Value(37.77461),
          longitude: const Value(-122.41982),
          version: const Value(1),
          scheduledDate: now.add(const Duration(hours: 3)),
          isSynced: const Value(true),
          updatedAt: now.subtract(const Duration(minutes: 35)),
        ),
        WorkOrdersCompanion.insert(
          id: 'WO-9823-HV',
          title: 'Hydraulic Valve Assembly B Seal Check',
          description: 'Verify actuator pressure baseline (2,400 PSI) and inspect primary O-ring.',
          status: 'in_progress',
          priority: 'medium',
          sector: const Value('Sector 7 - Substation Alpha'),
          equipmentId: const Value('EQ-VALVE-B'),
          latitude: const Value(37.77512),
          longitude: const Value(-122.41895),
          version: const Value(1),
          scheduledDate: now.add(const Duration(hours: 5)),
          isSynced: const Value(true),
          updatedAt: now.subtract(const Duration(hours: 1)),
        ),
        WorkOrdersCompanion.insert(
          id: 'WO-9824-CM',
          title: 'Cryo Coolant Manifold #3 Flow Calibration',
          description: 'Recalibrate ultrasonic flow meter and upload telemetry baseline.',
          status: 'completed',
          priority: 'low',
          sector: const Value('Sector 8 - North Relay'),
          equipmentId: const Value('EQ-CRYO-03'),
          latitude: const Value(37.77544),
          longitude: const Value(-122.42010),
          version: const Value(3),
          scheduledDate: now.subtract(const Duration(hours: 2)),
          isSynced: const Value(true),
          updatedAt: now.subtract(const Duration(hours: 2)),
        ),
      ];

      await _db.workOrderDao.insertWorkOrdersBatch(seedOrders);

      // Seed Checklists
      await _db.workOrderDao.upsertTasks([
        WorkOrderTasksCompanion.insert(
          id: 'WO-9821-BC-T1',
          workOrderId: 'WO-9821-BC',
          sortOrder: 1,
          title: 'Power down primary rotor & verify LOTO tag',
          isCompleted: const Value(true),
          completedBy: const Value('TECH-409'),
          completedAt: Value(now.subtract(const Duration(minutes: 14))),
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9821-BC-T2',
          workOrderId: 'WO-9821-BC',
          sortOrder: 2,
          title: 'Inspect bearing housing for thermal cracking',
          isCompleted: const Value(true),
          completedBy: const Value('TECH-409'),
          completedAt: Value(now.subtract(const Duration(minutes: 12))),
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9821-BC-T3',
          workOrderId: 'WO-9821-BC',
          sortOrder: 3,
          title: 'Apply high-temp lithium grease',
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9821-BC-T4',
          workOrderId: 'WO-9821-BC',
          sortOrder: 4,
          title: 'Record pressure gauge baseline',
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9822-TX-T1',
          workOrderId: 'WO-9822-TX',
          sortOrder: 1,
          title: 'Verify transformer grounding braid continuity',
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9822-TX-T2',
          workOrderId: 'WO-9822-TX',
          sortOrder: 2,
          title: 'Capture IR thermography scan on HV bushings',
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9823-HV-T1',
          workOrderId: 'WO-9823-HV',
          sortOrder: 1,
          title: 'Isolate hydraulic bypass loop',
          isCompleted: const Value(true),
          completedBy: const Value('TECH-409'),
          completedAt: Value(now.subtract(const Duration(minutes: 45))),
        ),
        WorkOrderTasksCompanion.insert(
          id: 'WO-9823-HV-T2',
          workOrderId: 'WO-9823-HV',
          sortOrder: 2,
          title: 'Confirm 2,400 PSI zero-leak hold for 180s',
        ),
      ]);

      // Seed Initial Evidence Attachments on WO-9821-BC
      await _db.workOrderDao.insertEvidence(
        EvidenceAttachmentsCompanion.insert(
          id: 'EV-9821-01',
          workOrderId: 'WO-9821-BC',
          kind: 'photo',
          label: 'Thermal Rotor Scan',
          filePath: '/app/docs/thermal_rotor_01.jpg',
          metadataJson: jsonEncode({
            'technicianId': 'TECH-409',
            'gpsLat': 37.77495,
            'gpsLng': -122.41938,
            'peakTempC': 89.4,
            'exifVerified': true,
          }),
          byteSize: const Value(2411724),
          createdAt: now.subtract(const Duration(minutes: 18)),
        ),
      );
      await _db.workOrderDao.insertEvidence(
        EvidenceAttachmentsCompanion.insert(
          id: 'EV-9821-02',
          workOrderId: 'WO-9821-BC',
          kind: 'voice_memo',
          label: 'Bearing Acoustic Inspection',
          filePath: '/app/docs/bearing_audio_01.m4a',
          metadataJson: jsonEncode({
            'technicianId': 'TECH-409',
            'codec': 'AAC-LC',
            'sampleRateHz': 44100,
          }),
          durationSeconds: const Value(92),
          byteSize: const Value(612400),
          createdAt: now.subtract(const Duration(minutes: 15)),
        ),
      );

      // Seed Queued Offline Mutations for Sync Inspector demo & OT testing
      final baseSnapshot = {
        'status': 'pending',
        'priority': 'critical',
        'completedTaskIds': <String>[],
        'notes': 'Dispatch issued.',
        'version': 1,
      };
      final localPayload = {
        'status': 'in_progress',
        'priority': 'critical',
        'completedTaskIds': ['WO-9821-BC-T1', 'WO-9821-BC-T2'],
        'notes': 'Dispatch issued.\nVerified rotor LOTO & thermal spike.',
        'version': 2,
      };

      await _db.syncDao.enqueueMutation(
        SyncMutationsCompanion.insert(
          entityId: 'WO-9821-BC',
          entityType: const Value('work_order'),
          mutationType: 'UPDATE',
          payloadJson: jsonEncode(localPayload),
          baseSnapshotJson: Value(jsonEncode(baseSnapshot)),
          baseVersion: const Value(1),
          checksum: Value(ChecksumUtils.sha256OfMap(localPayload)),
          retryCount: const Value(0),
          createdAt: now.subtract(const Duration(minutes: 12)),
        ),
      );

      final evidencePayload = {
        'evidenceId': 'EV-9821-01',
        'uri': '/app/docs/thermal_rotor_01.jpg',
        'sizeBytes': 2411724,
      };
      await _db.syncDao.enqueueMutation(
        SyncMutationsCompanion.insert(
          entityId: 'Evidence-Photo-01',
          entityType: const Value('evidence'),
          mutationType: 'CREATE',
          payloadJson: jsonEncode(evidencePayload),
          baseVersion: const Value(1),
          checksum: Value(ChecksumUtils.sha256OfMap(evidencePayload)),
          retryCount: const Value(1),
          createdAt: now.subtract(const Duration(minutes: 18)),
        ),
      );
    });

    // Seed a concurrent server edit on WO-9821-BC so Operational Transform
    // conflict resolution can be demonstrated immediately!
    _transport.seedRemoteConflict(
      entityId: 'WO-9821-BC',
      serverVersion: 3,
      remoteTimestamp: now.subtract(const Duration(minutes: 6)),
      remotePayload: {
        'status': 'en_route',
        'priority': 'critical',
        'completedTaskIds': ['WO-9821-BC-T3'],
        'notes': 'Dispatch issued.\nControl room approved lithium grease spec.',
        'version': 3,
      },
    );
  }

  /// Generates [count] indexed work orders in batched SQLite transactions
  /// and returns elapsed milliseconds for scale benchmarking (e.g., 20,000 rows).
  Future<int> seedScaleBenchmarkOrders({int count = 20000}) async {
    final stopwatch = Stopwatch()..start();
    final now = DateTime.now().toUtc();
    const priorities = ['critical', 'high', 'medium', 'low'];
    const statuses = ['pending', 'en_route', 'in_progress', 'completed'];
    const sectors = [
      'Sector 7 - Substation Alpha',
      'Sector 8 - North Relay',
      'Sector 3 - Aviation Hangar',
      'Sector 11 - Telecom Tower West',
    ];

    const chunkSize = 2000;
    for (var start = 0; start < count; start += chunkSize) {
      final end = (start + chunkSize < count) ? start + chunkSize : count;
      final batchEntries = <WorkOrdersCompanion>[];
      for (var i = start; i < end; i++) {
        final code = (10000 + i).toString();
        batchEntries.add(
          WorkOrdersCompanion.insert(
            id: 'WO-BENCH-$code',
            title: 'Asset Inspection #${i + 1} — Relay Diagnostic',
            description:
                'Automated enterprise telemetry inspection batch item #$i.',
            status: statuses[i % statuses.length],
            priority: priorities[i % priorities.length],
            sector: Value(sectors[i % sectors.length]),
            equipmentId: const Value('EQ-TURBINE-04'),
            latitude: Value(37.7740 + ((i % 200) * 0.0001)),
            longitude: Value(-122.4210 + ((i % 200) * 0.0001)),
            scheduledDate: now.add(Duration(minutes: i * 5)),
            isSynced: Value(i % 7 != 0),
            updatedAt: now.subtract(Duration(minutes: i % 500)),
          ),
        );
      }
      await _db.workOrderDao.insertWorkOrdersBatch(batchEntries);
    }

    stopwatch.stop();
    return stopwatch.elapsedMilliseconds;
  }
}
