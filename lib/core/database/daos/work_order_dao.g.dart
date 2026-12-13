// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_order_dao.dart';

// ignore_for_file: type=lint
mixin _$WorkOrderDaoMixin on DatabaseAccessor<AppDatabase> {
  $WorkOrdersTable get workOrders => attachedDatabase.workOrders;
  $WorkOrderTasksTable get workOrderTasks => attachedDatabase.workOrderTasks;
  $EquipmentAssetsTable get equipmentAssets => attachedDatabase.equipmentAssets;
  $EvidenceAttachmentsTable get evidenceAttachments =>
      attachedDatabase.evidenceAttachments;
  WorkOrderDaoManager get managers => WorkOrderDaoManager(this);
}

class WorkOrderDaoManager {
  final _$WorkOrderDaoMixin _db;
  WorkOrderDaoManager(this._db);
  $$WorkOrdersTableTableManager get workOrders =>
      $$WorkOrdersTableTableManager(_db.attachedDatabase, _db.workOrders);
  $$WorkOrderTasksTableTableManager get workOrderTasks =>
      $$WorkOrderTasksTableTableManager(
        _db.attachedDatabase,
        _db.workOrderTasks,
      );
  $$EquipmentAssetsTableTableManager get equipmentAssets =>
      $$EquipmentAssetsTableTableManager(
        _db.attachedDatabase,
        _db.equipmentAssets,
      );
  $$EvidenceAttachmentsTableTableManager get evidenceAttachments =>
      $$EvidenceAttachmentsTableTableManager(
        _db.attachedDatabase,
        _db.evidenceAttachments,
      );
}
