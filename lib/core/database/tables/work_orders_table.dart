import 'package:drift/drift.dart';

/// Primary work orders persisted locally in Drift SQLite.
@TableIndex(
  name: 'idx_work_orders_status_priority',
  columns: {#status, #priority},
)
@TableIndex(name: 'idx_work_orders_updated_at', columns: {#updatedAt})
@TableIndex(name: 'idx_work_orders_sector', columns: {#sector})
class WorkOrders extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  TextColumn get description => text()();
  TextColumn get status =>
      text()(); // pending, en_route, in_progress, completed
  TextColumn get priority => text()(); // low, medium, high, critical
  TextColumn get sector =>
      text().withDefault(const Constant('Sector 7 - Substation Alpha'))();
  TextColumn get equipmentId => text().nullable()();
  TextColumn get assignedTechnician =>
      text().withDefault(const Constant('TECH-409'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().withDefault(const Constant(37.7749))();
  RealColumn get longitude => real().withDefault(const Constant(-122.4194))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get scheduledDate => dateTime()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Ordered checklist steps attached to a work order.
@TableIndex(name: 'idx_tasks_work_order', columns: {#workOrderId, #sortOrder})
class WorkOrderTasks extends Table {
  TextColumn get id => text()();
  TextColumn get workOrderId =>
      text().references(WorkOrders, #id, onDelete: KeyAction.cascade)();
  IntColumn get sortOrder => integer()();
  TextColumn get title => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get completedBy => text().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Industrial equipment assets discoverable via BLE beacon or QR/Barcode.
class EquipmentAssets extends Table {
  TextColumn get id => text()();
  TextColumn get assetName => text()();
  TextColumn get beaconUuid => text()();
  TextColumn get barcodeValue => text()();
  TextColumn get sector => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  BoolColumn get isVerified => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastVerifiedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Field evidence attachments (stamped photos, voice memos, signatures).
@TableIndex(name: 'idx_evidence_work_order', columns: {#workOrderId})
class EvidenceAttachments extends Table {
  TextColumn get id => text()();
  TextColumn get workOrderId =>
      text().references(WorkOrders, #id, onDelete: KeyAction.cascade)();
  TextColumn get kind => text()(); // photo, voice_memo, signature
  TextColumn get label => text()();
  TextColumn get filePath => text()();
  TextColumn get metadataJson => text()(); // EXIF: GPS, timestamp, techId
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
  IntColumn get byteSize => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Outbound offline mutation queue for deterministic FIFO replay & OT merge.
@TableIndex(name: 'idx_sync_mutations_created', columns: {#createdAt})
class SyncMutations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityId => text()();
  TextColumn get entityType =>
      text().withDefault(const Constant('work_order'))();
  TextColumn get mutationType => text()(); // CREATE, UPDATE, DELETE
  TextColumn get payloadJson => text()();
  TextColumn get baseSnapshotJson => text().withDefault(const Constant('{}'))();
  IntColumn get baseVersion => integer().withDefault(const Constant(1))();
  TextColumn get checksum => text().withDefault(const Constant(''))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Persisted log of resolved or inspected synchronization conflicts.
class ConflictLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityId => text()();
  TextColumn get strategy => text()(); // operational_transform, last_write_wins
  TextColumn get localPayloadJson => text()();
  TextColumn get remotePayloadJson => text()();
  TextColumn get resolvedPayloadJson => text()();
  TextColumn get divergedFieldsJson => text()();
  DateTimeColumn get resolvedAt => dateTime()();
}
