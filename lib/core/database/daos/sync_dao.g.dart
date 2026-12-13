// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_dao.dart';

// ignore_for_file: type=lint
mixin _$SyncDaoMixin on DatabaseAccessor<AppDatabase> {
  $SyncMutationsTable get syncMutations => attachedDatabase.syncMutations;
  $ConflictLogsTable get conflictLogs => attachedDatabase.conflictLogs;
  SyncDaoManager get managers => SyncDaoManager(this);
}

class SyncDaoManager {
  final _$SyncDaoMixin _db;
  SyncDaoManager(this._db);
  $$SyncMutationsTableTableManager get syncMutations =>
      $$SyncMutationsTableTableManager(_db.attachedDatabase, _db.syncMutations);
  $$ConflictLogsTableTableManager get conflictLogs =>
      $$ConflictLogsTableTableManager(_db.attachedDatabase, _db.conflictLogs);
}
