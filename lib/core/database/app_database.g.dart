// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WorkOrdersTable extends WorkOrders
    with TableInfo<$WorkOrdersTable, WorkOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectorMeta = const VerificationMeta('sector');
  @override
  late final GeneratedColumn<String> sector = GeneratedColumn<String>(
    'sector',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Sector 7 - Substation Alpha'),
  );
  static const VerificationMeta _equipmentIdMeta = const VerificationMeta(
    'equipmentId',
  );
  @override
  late final GeneratedColumn<String> equipmentId = GeneratedColumn<String>(
    'equipment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assignedTechnicianMeta =
      const VerificationMeta('assignedTechnician');
  @override
  late final GeneratedColumn<String> assignedTechnician =
      GeneratedColumn<String>(
        'assigned_technician',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('TECH-409'),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(37.7749),
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(-122.4194),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _scheduledDateMeta = const VerificationMeta(
    'scheduledDate',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledDate =
      GeneratedColumn<DateTime>(
        'scheduled_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    status,
    priority,
    sector,
    equipmentId,
    assignedTechnician,
    notes,
    latitude,
    longitude,
    version,
    scheduledDate,
    isSynced,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('sector')) {
      context.handle(
        _sectorMeta,
        sector.isAcceptableOrUnknown(data['sector']!, _sectorMeta),
      );
    }
    if (data.containsKey('equipment_id')) {
      context.handle(
        _equipmentIdMeta,
        equipmentId.isAcceptableOrUnknown(
          data['equipment_id']!,
          _equipmentIdMeta,
        ),
      );
    }
    if (data.containsKey('assigned_technician')) {
      context.handle(
        _assignedTechnicianMeta,
        assignedTechnician.isAcceptableOrUnknown(
          data['assigned_technician']!,
          _assignedTechnicianMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('scheduled_date')) {
      context.handle(
        _scheduledDateMeta,
        scheduledDate.isAcceptableOrUnknown(
          data['scheduled_date']!,
          _scheduledDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledDateMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkOrder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      sector: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sector'],
      )!,
      equipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment_id'],
      ),
      assignedTechnician: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_technician'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      scheduledDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_date'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WorkOrdersTable createAlias(String alias) {
    return $WorkOrdersTable(attachedDatabase, alias);
  }
}

class WorkOrder extends DataClass implements Insertable<WorkOrder> {
  final String id;
  final String title;
  final String description;
  final String status;
  final String priority;
  final String sector;
  final String? equipmentId;
  final String assignedTechnician;
  final String notes;
  final double latitude;
  final double longitude;
  final int version;
  final DateTime scheduledDate;
  final bool isSynced;
  final DateTime updatedAt;
  const WorkOrder({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.sector,
    this.equipmentId,
    required this.assignedTechnician,
    required this.notes,
    required this.latitude,
    required this.longitude,
    required this.version,
    required this.scheduledDate,
    required this.isSynced,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['status'] = Variable<String>(status);
    map['priority'] = Variable<String>(priority);
    map['sector'] = Variable<String>(sector);
    if (!nullToAbsent || equipmentId != null) {
      map['equipment_id'] = Variable<String>(equipmentId);
    }
    map['assigned_technician'] = Variable<String>(assignedTechnician);
    map['notes'] = Variable<String>(notes);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['version'] = Variable<int>(version);
    map['scheduled_date'] = Variable<DateTime>(scheduledDate);
    map['is_synced'] = Variable<bool>(isSynced);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WorkOrdersCompanion toCompanion(bool nullToAbsent) {
    return WorkOrdersCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      status: Value(status),
      priority: Value(priority),
      sector: Value(sector),
      equipmentId: equipmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentId),
      assignedTechnician: Value(assignedTechnician),
      notes: Value(notes),
      latitude: Value(latitude),
      longitude: Value(longitude),
      version: Value(version),
      scheduledDate: Value(scheduledDate),
      isSynced: Value(isSynced),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkOrder(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      priority: serializer.fromJson<String>(json['priority']),
      sector: serializer.fromJson<String>(json['sector']),
      equipmentId: serializer.fromJson<String?>(json['equipmentId']),
      assignedTechnician: serializer.fromJson<String>(
        json['assignedTechnician'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      version: serializer.fromJson<int>(json['version']),
      scheduledDate: serializer.fromJson<DateTime>(json['scheduledDate']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'status': serializer.toJson<String>(status),
      'priority': serializer.toJson<String>(priority),
      'sector': serializer.toJson<String>(sector),
      'equipmentId': serializer.toJson<String?>(equipmentId),
      'assignedTechnician': serializer.toJson<String>(assignedTechnician),
      'notes': serializer.toJson<String>(notes),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'version': serializer.toJson<int>(version),
      'scheduledDate': serializer.toJson<DateTime>(scheduledDate),
      'isSynced': serializer.toJson<bool>(isSynced),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WorkOrder copyWith({
    String? id,
    String? title,
    String? description,
    String? status,
    String? priority,
    String? sector,
    Value<String?> equipmentId = const Value.absent(),
    String? assignedTechnician,
    String? notes,
    double? latitude,
    double? longitude,
    int? version,
    DateTime? scheduledDate,
    bool? isSynced,
    DateTime? updatedAt,
  }) => WorkOrder(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    status: status ?? this.status,
    priority: priority ?? this.priority,
    sector: sector ?? this.sector,
    equipmentId: equipmentId.present ? equipmentId.value : this.equipmentId,
    assignedTechnician: assignedTechnician ?? this.assignedTechnician,
    notes: notes ?? this.notes,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    version: version ?? this.version,
    scheduledDate: scheduledDate ?? this.scheduledDate,
    isSynced: isSynced ?? this.isSynced,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WorkOrder copyWithCompanion(WorkOrdersCompanion data) {
    return WorkOrder(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      status: data.status.present ? data.status.value : this.status,
      priority: data.priority.present ? data.priority.value : this.priority,
      sector: data.sector.present ? data.sector.value : this.sector,
      equipmentId: data.equipmentId.present
          ? data.equipmentId.value
          : this.equipmentId,
      assignedTechnician: data.assignedTechnician.present
          ? data.assignedTechnician.value
          : this.assignedTechnician,
      notes: data.notes.present ? data.notes.value : this.notes,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      version: data.version.present ? data.version.value : this.version,
      scheduledDate: data.scheduledDate.present
          ? data.scheduledDate.value
          : this.scheduledDate,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkOrder(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('sector: $sector, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('assignedTechnician: $assignedTechnician, ')
          ..write('notes: $notes, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('version: $version, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('isSynced: $isSynced, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    status,
    priority,
    sector,
    equipmentId,
    assignedTechnician,
    notes,
    latitude,
    longitude,
    version,
    scheduledDate,
    isSynced,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkOrder &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.status == this.status &&
          other.priority == this.priority &&
          other.sector == this.sector &&
          other.equipmentId == this.equipmentId &&
          other.assignedTechnician == this.assignedTechnician &&
          other.notes == this.notes &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.version == this.version &&
          other.scheduledDate == this.scheduledDate &&
          other.isSynced == this.isSynced &&
          other.updatedAt == this.updatedAt);
}

class WorkOrdersCompanion extends UpdateCompanion<WorkOrder> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> status;
  final Value<String> priority;
  final Value<String> sector;
  final Value<String?> equipmentId;
  final Value<String> assignedTechnician;
  final Value<String> notes;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<int> version;
  final Value<DateTime> scheduledDate;
  final Value<bool> isSynced;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WorkOrdersCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    this.sector = const Value.absent(),
    this.equipmentId = const Value.absent(),
    this.assignedTechnician = const Value.absent(),
    this.notes = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.version = const Value.absent(),
    this.scheduledDate = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkOrdersCompanion.insert({
    required String id,
    required String title,
    required String description,
    required String status,
    required String priority,
    this.sector = const Value.absent(),
    this.equipmentId = const Value.absent(),
    this.assignedTechnician = const Value.absent(),
    this.notes = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.version = const Value.absent(),
    required DateTime scheduledDate,
    this.isSynced = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       description = Value(description),
       status = Value(status),
       priority = Value(priority),
       scheduledDate = Value(scheduledDate),
       updatedAt = Value(updatedAt);
  static Insertable<WorkOrder> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? status,
    Expression<String>? priority,
    Expression<String>? sector,
    Expression<String>? equipmentId,
    Expression<String>? assignedTechnician,
    Expression<String>? notes,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? version,
    Expression<DateTime>? scheduledDate,
    Expression<bool>? isSynced,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (priority != null) 'priority': priority,
      if (sector != null) 'sector': sector,
      if (equipmentId != null) 'equipment_id': equipmentId,
      if (assignedTechnician != null) 'assigned_technician': assignedTechnician,
      if (notes != null) 'notes': notes,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (version != null) 'version': version,
      if (scheduledDate != null) 'scheduled_date': scheduledDate,
      if (isSynced != null) 'is_synced': isSynced,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkOrdersCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? status,
    Value<String>? priority,
    Value<String>? sector,
    Value<String?>? equipmentId,
    Value<String>? assignedTechnician,
    Value<String>? notes,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<int>? version,
    Value<DateTime>? scheduledDate,
    Value<bool>? isSynced,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return WorkOrdersCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      sector: sector ?? this.sector,
      equipmentId: equipmentId ?? this.equipmentId,
      assignedTechnician: assignedTechnician ?? this.assignedTechnician,
      notes: notes ?? this.notes,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      version: version ?? this.version,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      isSynced: isSynced ?? this.isSynced,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (sector.present) {
      map['sector'] = Variable<String>(sector.value);
    }
    if (equipmentId.present) {
      map['equipment_id'] = Variable<String>(equipmentId.value);
    }
    if (assignedTechnician.present) {
      map['assigned_technician'] = Variable<String>(assignedTechnician.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (scheduledDate.present) {
      map['scheduled_date'] = Variable<DateTime>(scheduledDate.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkOrdersCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('sector: $sector, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('assignedTechnician: $assignedTechnician, ')
          ..write('notes: $notes, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('version: $version, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('isSynced: $isSynced, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkOrderTasksTable extends WorkOrderTasks
    with TableInfo<$WorkOrderTasksTable, WorkOrderTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkOrderTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workOrderIdMeta = const VerificationMeta(
    'workOrderId',
  );
  @override
  late final GeneratedColumn<String> workOrderId = GeneratedColumn<String>(
    'work_order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES work_orders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedByMeta = const VerificationMeta(
    'completedBy',
  );
  @override
  late final GeneratedColumn<String> completedBy = GeneratedColumn<String>(
    'completed_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workOrderId,
    sortOrder,
    title,
    isCompleted,
    completedBy,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_order_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkOrderTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('work_order_id')) {
      context.handle(
        _workOrderIdMeta,
        workOrderId.isAcceptableOrUnknown(
          data['work_order_id']!,
          _workOrderIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workOrderIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('completed_by')) {
      context.handle(
        _completedByMeta,
        completedBy.isAcceptableOrUnknown(
          data['completed_by']!,
          _completedByMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkOrderTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkOrderTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workOrderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_order_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_by'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $WorkOrderTasksTable createAlias(String alias) {
    return $WorkOrderTasksTable(attachedDatabase, alias);
  }
}

class WorkOrderTask extends DataClass implements Insertable<WorkOrderTask> {
  final String id;
  final String workOrderId;
  final int sortOrder;
  final String title;
  final bool isCompleted;
  final String? completedBy;
  final DateTime? completedAt;
  const WorkOrderTask({
    required this.id,
    required this.workOrderId,
    required this.sortOrder,
    required this.title,
    required this.isCompleted,
    this.completedBy,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['work_order_id'] = Variable<String>(workOrderId);
    map['sort_order'] = Variable<int>(sortOrder);
    map['title'] = Variable<String>(title);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedBy != null) {
      map['completed_by'] = Variable<String>(completedBy);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  WorkOrderTasksCompanion toCompanion(bool nullToAbsent) {
    return WorkOrderTasksCompanion(
      id: Value(id),
      workOrderId: Value(workOrderId),
      sortOrder: Value(sortOrder),
      title: Value(title),
      isCompleted: Value(isCompleted),
      completedBy: completedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(completedBy),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory WorkOrderTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkOrderTask(
      id: serializer.fromJson<String>(json['id']),
      workOrderId: serializer.fromJson<String>(json['workOrderId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      title: serializer.fromJson<String>(json['title']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedBy: serializer.fromJson<String?>(json['completedBy']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workOrderId': serializer.toJson<String>(workOrderId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'title': serializer.toJson<String>(title),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedBy': serializer.toJson<String?>(completedBy),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  WorkOrderTask copyWith({
    String? id,
    String? workOrderId,
    int? sortOrder,
    String? title,
    bool? isCompleted,
    Value<String?> completedBy = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
  }) => WorkOrderTask(
    id: id ?? this.id,
    workOrderId: workOrderId ?? this.workOrderId,
    sortOrder: sortOrder ?? this.sortOrder,
    title: title ?? this.title,
    isCompleted: isCompleted ?? this.isCompleted,
    completedBy: completedBy.present ? completedBy.value : this.completedBy,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  WorkOrderTask copyWithCompanion(WorkOrderTasksCompanion data) {
    return WorkOrderTask(
      id: data.id.present ? data.id.value : this.id,
      workOrderId: data.workOrderId.present
          ? data.workOrderId.value
          : this.workOrderId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      title: data.title.present ? data.title.value : this.title,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedBy: data.completedBy.present
          ? data.completedBy.value
          : this.completedBy,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkOrderTask(')
          ..write('id: $id, ')
          ..write('workOrderId: $workOrderId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedBy: $completedBy, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workOrderId,
    sortOrder,
    title,
    isCompleted,
    completedBy,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkOrderTask &&
          other.id == this.id &&
          other.workOrderId == this.workOrderId &&
          other.sortOrder == this.sortOrder &&
          other.title == this.title &&
          other.isCompleted == this.isCompleted &&
          other.completedBy == this.completedBy &&
          other.completedAt == this.completedAt);
}

class WorkOrderTasksCompanion extends UpdateCompanion<WorkOrderTask> {
  final Value<String> id;
  final Value<String> workOrderId;
  final Value<int> sortOrder;
  final Value<String> title;
  final Value<bool> isCompleted;
  final Value<String?> completedBy;
  final Value<DateTime?> completedAt;
  final Value<int> rowid;
  const WorkOrderTasksCompanion({
    this.id = const Value.absent(),
    this.workOrderId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.title = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedBy = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkOrderTasksCompanion.insert({
    required String id,
    required String workOrderId,
    required int sortOrder,
    required String title,
    this.isCompleted = const Value.absent(),
    this.completedBy = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workOrderId = Value(workOrderId),
       sortOrder = Value(sortOrder),
       title = Value(title);
  static Insertable<WorkOrderTask> custom({
    Expression<String>? id,
    Expression<String>? workOrderId,
    Expression<int>? sortOrder,
    Expression<String>? title,
    Expression<bool>? isCompleted,
    Expression<String>? completedBy,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workOrderId != null) 'work_order_id': workOrderId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (title != null) 'title': title,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedBy != null) 'completed_by': completedBy,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkOrderTasksCompanion copyWith({
    Value<String>? id,
    Value<String>? workOrderId,
    Value<int>? sortOrder,
    Value<String>? title,
    Value<bool>? isCompleted,
    Value<String?>? completedBy,
    Value<DateTime?>? completedAt,
    Value<int>? rowid,
  }) {
    return WorkOrderTasksCompanion(
      id: id ?? this.id,
      workOrderId: workOrderId ?? this.workOrderId,
      sortOrder: sortOrder ?? this.sortOrder,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      completedBy: completedBy ?? this.completedBy,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workOrderId.present) {
      map['work_order_id'] = Variable<String>(workOrderId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedBy.present) {
      map['completed_by'] = Variable<String>(completedBy.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkOrderTasksCompanion(')
          ..write('id: $id, ')
          ..write('workOrderId: $workOrderId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedBy: $completedBy, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EquipmentAssetsTable extends EquipmentAssets
    with TableInfo<$EquipmentAssetsTable, EquipmentAsset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquipmentAssetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetNameMeta = const VerificationMeta(
    'assetName',
  );
  @override
  late final GeneratedColumn<String> assetName = GeneratedColumn<String>(
    'asset_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beaconUuidMeta = const VerificationMeta(
    'beaconUuid',
  );
  @override
  late final GeneratedColumn<String> beaconUuid = GeneratedColumn<String>(
    'beacon_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _barcodeValueMeta = const VerificationMeta(
    'barcodeValue',
  );
  @override
  late final GeneratedColumn<String> barcodeValue = GeneratedColumn<String>(
    'barcode_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectorMeta = const VerificationMeta('sector');
  @override
  late final GeneratedColumn<String> sector = GeneratedColumn<String>(
    'sector',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  @override
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastVerifiedAtMeta = const VerificationMeta(
    'lastVerifiedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastVerifiedAt =
      GeneratedColumn<DateTime>(
        'last_verified_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    assetName,
    beaconUuid,
    barcodeValue,
    sector,
    latitude,
    longitude,
    isVerified,
    lastVerifiedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment_assets';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquipmentAsset> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('asset_name')) {
      context.handle(
        _assetNameMeta,
        assetName.isAcceptableOrUnknown(data['asset_name']!, _assetNameMeta),
      );
    } else if (isInserting) {
      context.missing(_assetNameMeta);
    }
    if (data.containsKey('beacon_uuid')) {
      context.handle(
        _beaconUuidMeta,
        beaconUuid.isAcceptableOrUnknown(data['beacon_uuid']!, _beaconUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_beaconUuidMeta);
    }
    if (data.containsKey('barcode_value')) {
      context.handle(
        _barcodeValueMeta,
        barcodeValue.isAcceptableOrUnknown(
          data['barcode_value']!,
          _barcodeValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_barcodeValueMeta);
    }
    if (data.containsKey('sector')) {
      context.handle(
        _sectorMeta,
        sector.isAcceptableOrUnknown(data['sector']!, _sectorMeta),
      );
    } else if (isInserting) {
      context.missing(_sectorMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
    }
    if (data.containsKey('last_verified_at')) {
      context.handle(
        _lastVerifiedAtMeta,
        lastVerifiedAt.isAcceptableOrUnknown(
          data['last_verified_at']!,
          _lastVerifiedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquipmentAsset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentAsset(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      assetName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_name'],
      )!,
      beaconUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}beacon_uuid'],
      )!,
      barcodeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode_value'],
      )!,
      sector: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sector'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      )!,
      lastVerifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_verified_at'],
      ),
    );
  }

  @override
  $EquipmentAssetsTable createAlias(String alias) {
    return $EquipmentAssetsTable(attachedDatabase, alias);
  }
}

class EquipmentAsset extends DataClass implements Insertable<EquipmentAsset> {
  final String id;
  final String assetName;
  final String beaconUuid;
  final String barcodeValue;
  final String sector;
  final double latitude;
  final double longitude;
  final bool isVerified;
  final DateTime? lastVerifiedAt;
  const EquipmentAsset({
    required this.id,
    required this.assetName,
    required this.beaconUuid,
    required this.barcodeValue,
    required this.sector,
    required this.latitude,
    required this.longitude,
    required this.isVerified,
    this.lastVerifiedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['asset_name'] = Variable<String>(assetName);
    map['beacon_uuid'] = Variable<String>(beaconUuid);
    map['barcode_value'] = Variable<String>(barcodeValue);
    map['sector'] = Variable<String>(sector);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['is_verified'] = Variable<bool>(isVerified);
    if (!nullToAbsent || lastVerifiedAt != null) {
      map['last_verified_at'] = Variable<DateTime>(lastVerifiedAt);
    }
    return map;
  }

  EquipmentAssetsCompanion toCompanion(bool nullToAbsent) {
    return EquipmentAssetsCompanion(
      id: Value(id),
      assetName: Value(assetName),
      beaconUuid: Value(beaconUuid),
      barcodeValue: Value(barcodeValue),
      sector: Value(sector),
      latitude: Value(latitude),
      longitude: Value(longitude),
      isVerified: Value(isVerified),
      lastVerifiedAt: lastVerifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastVerifiedAt),
    );
  }

  factory EquipmentAsset.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentAsset(
      id: serializer.fromJson<String>(json['id']),
      assetName: serializer.fromJson<String>(json['assetName']),
      beaconUuid: serializer.fromJson<String>(json['beaconUuid']),
      barcodeValue: serializer.fromJson<String>(json['barcodeValue']),
      sector: serializer.fromJson<String>(json['sector']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      isVerified: serializer.fromJson<bool>(json['isVerified']),
      lastVerifiedAt: serializer.fromJson<DateTime?>(json['lastVerifiedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'assetName': serializer.toJson<String>(assetName),
      'beaconUuid': serializer.toJson<String>(beaconUuid),
      'barcodeValue': serializer.toJson<String>(barcodeValue),
      'sector': serializer.toJson<String>(sector),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'isVerified': serializer.toJson<bool>(isVerified),
      'lastVerifiedAt': serializer.toJson<DateTime?>(lastVerifiedAt),
    };
  }

  EquipmentAsset copyWith({
    String? id,
    String? assetName,
    String? beaconUuid,
    String? barcodeValue,
    String? sector,
    double? latitude,
    double? longitude,
    bool? isVerified,
    Value<DateTime?> lastVerifiedAt = const Value.absent(),
  }) => EquipmentAsset(
    id: id ?? this.id,
    assetName: assetName ?? this.assetName,
    beaconUuid: beaconUuid ?? this.beaconUuid,
    barcodeValue: barcodeValue ?? this.barcodeValue,
    sector: sector ?? this.sector,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    isVerified: isVerified ?? this.isVerified,
    lastVerifiedAt: lastVerifiedAt.present
        ? lastVerifiedAt.value
        : this.lastVerifiedAt,
  );
  EquipmentAsset copyWithCompanion(EquipmentAssetsCompanion data) {
    return EquipmentAsset(
      id: data.id.present ? data.id.value : this.id,
      assetName: data.assetName.present ? data.assetName.value : this.assetName,
      beaconUuid: data.beaconUuid.present
          ? data.beaconUuid.value
          : this.beaconUuid,
      barcodeValue: data.barcodeValue.present
          ? data.barcodeValue.value
          : this.barcodeValue,
      sector: data.sector.present ? data.sector.value : this.sector,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
      lastVerifiedAt: data.lastVerifiedAt.present
          ? data.lastVerifiedAt.value
          : this.lastVerifiedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentAsset(')
          ..write('id: $id, ')
          ..write('assetName: $assetName, ')
          ..write('beaconUuid: $beaconUuid, ')
          ..write('barcodeValue: $barcodeValue, ')
          ..write('sector: $sector, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('isVerified: $isVerified, ')
          ..write('lastVerifiedAt: $lastVerifiedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    assetName,
    beaconUuid,
    barcodeValue,
    sector,
    latitude,
    longitude,
    isVerified,
    lastVerifiedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentAsset &&
          other.id == this.id &&
          other.assetName == this.assetName &&
          other.beaconUuid == this.beaconUuid &&
          other.barcodeValue == this.barcodeValue &&
          other.sector == this.sector &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.isVerified == this.isVerified &&
          other.lastVerifiedAt == this.lastVerifiedAt);
}

class EquipmentAssetsCompanion extends UpdateCompanion<EquipmentAsset> {
  final Value<String> id;
  final Value<String> assetName;
  final Value<String> beaconUuid;
  final Value<String> barcodeValue;
  final Value<String> sector;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<bool> isVerified;
  final Value<DateTime?> lastVerifiedAt;
  final Value<int> rowid;
  const EquipmentAssetsCompanion({
    this.id = const Value.absent(),
    this.assetName = const Value.absent(),
    this.beaconUuid = const Value.absent(),
    this.barcodeValue = const Value.absent(),
    this.sector = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.lastVerifiedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquipmentAssetsCompanion.insert({
    required String id,
    required String assetName,
    required String beaconUuid,
    required String barcodeValue,
    required String sector,
    required double latitude,
    required double longitude,
    this.isVerified = const Value.absent(),
    this.lastVerifiedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       assetName = Value(assetName),
       beaconUuid = Value(beaconUuid),
       barcodeValue = Value(barcodeValue),
       sector = Value(sector),
       latitude = Value(latitude),
       longitude = Value(longitude);
  static Insertable<EquipmentAsset> custom({
    Expression<String>? id,
    Expression<String>? assetName,
    Expression<String>? beaconUuid,
    Expression<String>? barcodeValue,
    Expression<String>? sector,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<bool>? isVerified,
    Expression<DateTime>? lastVerifiedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (assetName != null) 'asset_name': assetName,
      if (beaconUuid != null) 'beacon_uuid': beaconUuid,
      if (barcodeValue != null) 'barcode_value': barcodeValue,
      if (sector != null) 'sector': sector,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (isVerified != null) 'is_verified': isVerified,
      if (lastVerifiedAt != null) 'last_verified_at': lastVerifiedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquipmentAssetsCompanion copyWith({
    Value<String>? id,
    Value<String>? assetName,
    Value<String>? beaconUuid,
    Value<String>? barcodeValue,
    Value<String>? sector,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<bool>? isVerified,
    Value<DateTime?>? lastVerifiedAt,
    Value<int>? rowid,
  }) {
    return EquipmentAssetsCompanion(
      id: id ?? this.id,
      assetName: assetName ?? this.assetName,
      beaconUuid: beaconUuid ?? this.beaconUuid,
      barcodeValue: barcodeValue ?? this.barcodeValue,
      sector: sector ?? this.sector,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isVerified: isVerified ?? this.isVerified,
      lastVerifiedAt: lastVerifiedAt ?? this.lastVerifiedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (assetName.present) {
      map['asset_name'] = Variable<String>(assetName.value);
    }
    if (beaconUuid.present) {
      map['beacon_uuid'] = Variable<String>(beaconUuid.value);
    }
    if (barcodeValue.present) {
      map['barcode_value'] = Variable<String>(barcodeValue.value);
    }
    if (sector.present) {
      map['sector'] = Variable<String>(sector.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (lastVerifiedAt.present) {
      map['last_verified_at'] = Variable<DateTime>(lastVerifiedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentAssetsCompanion(')
          ..write('id: $id, ')
          ..write('assetName: $assetName, ')
          ..write('beaconUuid: $beaconUuid, ')
          ..write('barcodeValue: $barcodeValue, ')
          ..write('sector: $sector, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('isVerified: $isVerified, ')
          ..write('lastVerifiedAt: $lastVerifiedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EvidenceAttachmentsTable extends EvidenceAttachments
    with TableInfo<$EvidenceAttachmentsTable, EvidenceAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvidenceAttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workOrderIdMeta = const VerificationMeta(
    'workOrderId',
  );
  @override
  late final GeneratedColumn<String> workOrderId = GeneratedColumn<String>(
    'work_order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES work_orders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _byteSizeMeta = const VerificationMeta(
    'byteSize',
  );
  @override
  late final GeneratedColumn<int> byteSize = GeneratedColumn<int>(
    'byte_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workOrderId,
    kind,
    label,
    filePath,
    metadataJson,
    durationSeconds,
    byteSize,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evidence_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<EvidenceAttachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('work_order_id')) {
      context.handle(
        _workOrderIdMeta,
        workOrderId.isAcceptableOrUnknown(
          data['work_order_id']!,
          _workOrderIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workOrderIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_metadataJsonMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('byte_size')) {
      context.handle(
        _byteSizeMeta,
        byteSize.isAcceptableOrUnknown(data['byte_size']!, _byteSizeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EvidenceAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EvidenceAttachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workOrderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_order_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      byteSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}byte_size'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EvidenceAttachmentsTable createAlias(String alias) {
    return $EvidenceAttachmentsTable(attachedDatabase, alias);
  }
}

class EvidenceAttachment extends DataClass
    implements Insertable<EvidenceAttachment> {
  final String id;
  final String workOrderId;
  final String kind;
  final String label;
  final String filePath;
  final String metadataJson;
  final int durationSeconds;
  final int byteSize;
  final DateTime createdAt;
  const EvidenceAttachment({
    required this.id,
    required this.workOrderId,
    required this.kind,
    required this.label,
    required this.filePath,
    required this.metadataJson,
    required this.durationSeconds,
    required this.byteSize,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['work_order_id'] = Variable<String>(workOrderId);
    map['kind'] = Variable<String>(kind);
    map['label'] = Variable<String>(label);
    map['file_path'] = Variable<String>(filePath);
    map['metadata_json'] = Variable<String>(metadataJson);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['byte_size'] = Variable<int>(byteSize);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EvidenceAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return EvidenceAttachmentsCompanion(
      id: Value(id),
      workOrderId: Value(workOrderId),
      kind: Value(kind),
      label: Value(label),
      filePath: Value(filePath),
      metadataJson: Value(metadataJson),
      durationSeconds: Value(durationSeconds),
      byteSize: Value(byteSize),
      createdAt: Value(createdAt),
    );
  }

  factory EvidenceAttachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EvidenceAttachment(
      id: serializer.fromJson<String>(json['id']),
      workOrderId: serializer.fromJson<String>(json['workOrderId']),
      kind: serializer.fromJson<String>(json['kind']),
      label: serializer.fromJson<String>(json['label']),
      filePath: serializer.fromJson<String>(json['filePath']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      byteSize: serializer.fromJson<int>(json['byteSize']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workOrderId': serializer.toJson<String>(workOrderId),
      'kind': serializer.toJson<String>(kind),
      'label': serializer.toJson<String>(label),
      'filePath': serializer.toJson<String>(filePath),
      'metadataJson': serializer.toJson<String>(metadataJson),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'byteSize': serializer.toJson<int>(byteSize),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EvidenceAttachment copyWith({
    String? id,
    String? workOrderId,
    String? kind,
    String? label,
    String? filePath,
    String? metadataJson,
    int? durationSeconds,
    int? byteSize,
    DateTime? createdAt,
  }) => EvidenceAttachment(
    id: id ?? this.id,
    workOrderId: workOrderId ?? this.workOrderId,
    kind: kind ?? this.kind,
    label: label ?? this.label,
    filePath: filePath ?? this.filePath,
    metadataJson: metadataJson ?? this.metadataJson,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    byteSize: byteSize ?? this.byteSize,
    createdAt: createdAt ?? this.createdAt,
  );
  EvidenceAttachment copyWithCompanion(EvidenceAttachmentsCompanion data) {
    return EvidenceAttachment(
      id: data.id.present ? data.id.value : this.id,
      workOrderId: data.workOrderId.present
          ? data.workOrderId.value
          : this.workOrderId,
      kind: data.kind.present ? data.kind.value : this.kind,
      label: data.label.present ? data.label.value : this.label,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      byteSize: data.byteSize.present ? data.byteSize.value : this.byteSize,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EvidenceAttachment(')
          ..write('id: $id, ')
          ..write('workOrderId: $workOrderId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('filePath: $filePath, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('byteSize: $byteSize, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workOrderId,
    kind,
    label,
    filePath,
    metadataJson,
    durationSeconds,
    byteSize,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EvidenceAttachment &&
          other.id == this.id &&
          other.workOrderId == this.workOrderId &&
          other.kind == this.kind &&
          other.label == this.label &&
          other.filePath == this.filePath &&
          other.metadataJson == this.metadataJson &&
          other.durationSeconds == this.durationSeconds &&
          other.byteSize == this.byteSize &&
          other.createdAt == this.createdAt);
}

class EvidenceAttachmentsCompanion extends UpdateCompanion<EvidenceAttachment> {
  final Value<String> id;
  final Value<String> workOrderId;
  final Value<String> kind;
  final Value<String> label;
  final Value<String> filePath;
  final Value<String> metadataJson;
  final Value<int> durationSeconds;
  final Value<int> byteSize;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const EvidenceAttachmentsCompanion({
    this.id = const Value.absent(),
    this.workOrderId = const Value.absent(),
    this.kind = const Value.absent(),
    this.label = const Value.absent(),
    this.filePath = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.byteSize = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EvidenceAttachmentsCompanion.insert({
    required String id,
    required String workOrderId,
    required String kind,
    required String label,
    required String filePath,
    required String metadataJson,
    this.durationSeconds = const Value.absent(),
    this.byteSize = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workOrderId = Value(workOrderId),
       kind = Value(kind),
       label = Value(label),
       filePath = Value(filePath),
       metadataJson = Value(metadataJson),
       createdAt = Value(createdAt);
  static Insertable<EvidenceAttachment> custom({
    Expression<String>? id,
    Expression<String>? workOrderId,
    Expression<String>? kind,
    Expression<String>? label,
    Expression<String>? filePath,
    Expression<String>? metadataJson,
    Expression<int>? durationSeconds,
    Expression<int>? byteSize,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workOrderId != null) 'work_order_id': workOrderId,
      if (kind != null) 'kind': kind,
      if (label != null) 'label': label,
      if (filePath != null) 'file_path': filePath,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (byteSize != null) 'byte_size': byteSize,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EvidenceAttachmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? workOrderId,
    Value<String>? kind,
    Value<String>? label,
    Value<String>? filePath,
    Value<String>? metadataJson,
    Value<int>? durationSeconds,
    Value<int>? byteSize,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return EvidenceAttachmentsCompanion(
      id: id ?? this.id,
      workOrderId: workOrderId ?? this.workOrderId,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      filePath: filePath ?? this.filePath,
      metadataJson: metadataJson ?? this.metadataJson,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      byteSize: byteSize ?? this.byteSize,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workOrderId.present) {
      map['work_order_id'] = Variable<String>(workOrderId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (byteSize.present) {
      map['byte_size'] = Variable<int>(byteSize.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvidenceAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('workOrderId: $workOrderId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('filePath: $filePath, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('byteSize: $byteSize, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMutationsTable extends SyncMutations
    with TableInfo<$SyncMutationsTable, SyncMutation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMutationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('work_order'),
  );
  static const VerificationMeta _mutationTypeMeta = const VerificationMeta(
    'mutationType',
  );
  @override
  late final GeneratedColumn<String> mutationType = GeneratedColumn<String>(
    'mutation_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseSnapshotJsonMeta = const VerificationMeta(
    'baseSnapshotJson',
  );
  @override
  late final GeneratedColumn<String> baseSnapshotJson = GeneratedColumn<String>(
    'base_snapshot_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _baseVersionMeta = const VerificationMeta(
    'baseVersion',
  );
  @override
  late final GeneratedColumn<int> baseVersion = GeneratedColumn<int>(
    'base_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _checksumMeta = const VerificationMeta(
    'checksum',
  );
  @override
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
    'checksum',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityId,
    entityType,
    mutationType,
    payloadJson,
    baseSnapshotJson,
    baseVersion,
    checksum,
    retryCount,
    lastError,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_mutations';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncMutation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    }
    if (data.containsKey('mutation_type')) {
      context.handle(
        _mutationTypeMeta,
        mutationType.isAcceptableOrUnknown(
          data['mutation_type']!,
          _mutationTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mutationTypeMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('base_snapshot_json')) {
      context.handle(
        _baseSnapshotJsonMeta,
        baseSnapshotJson.isAcceptableOrUnknown(
          data['base_snapshot_json']!,
          _baseSnapshotJsonMeta,
        ),
      );
    }
    if (data.containsKey('base_version')) {
      context.handle(
        _baseVersionMeta,
        baseVersion.isAcceptableOrUnknown(
          data['base_version']!,
          _baseVersionMeta,
        ),
      );
    }
    if (data.containsKey('checksum')) {
      context.handle(
        _checksumMeta,
        checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncMutation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMutation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      mutationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mutation_type'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      baseSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_snapshot_json'],
      )!,
      baseVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_version'],
      )!,
      checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checksum'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncMutationsTable createAlias(String alias) {
    return $SyncMutationsTable(attachedDatabase, alias);
  }
}

class SyncMutation extends DataClass implements Insertable<SyncMutation> {
  final int id;
  final String entityId;
  final String entityType;
  final String mutationType;
  final String payloadJson;
  final String baseSnapshotJson;
  final int baseVersion;
  final String checksum;
  final int retryCount;
  final String? lastError;
  final DateTime createdAt;
  const SyncMutation({
    required this.id,
    required this.entityId,
    required this.entityType,
    required this.mutationType,
    required this.payloadJson,
    required this.baseSnapshotJson,
    required this.baseVersion,
    required this.checksum,
    required this.retryCount,
    this.lastError,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_id'] = Variable<String>(entityId);
    map['entity_type'] = Variable<String>(entityType);
    map['mutation_type'] = Variable<String>(mutationType);
    map['payload_json'] = Variable<String>(payloadJson);
    map['base_snapshot_json'] = Variable<String>(baseSnapshotJson);
    map['base_version'] = Variable<int>(baseVersion);
    map['checksum'] = Variable<String>(checksum);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncMutationsCompanion toCompanion(bool nullToAbsent) {
    return SyncMutationsCompanion(
      id: Value(id),
      entityId: Value(entityId),
      entityType: Value(entityType),
      mutationType: Value(mutationType),
      payloadJson: Value(payloadJson),
      baseSnapshotJson: Value(baseSnapshotJson),
      baseVersion: Value(baseVersion),
      checksum: Value(checksum),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncMutation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMutation(
      id: serializer.fromJson<int>(json['id']),
      entityId: serializer.fromJson<String>(json['entityId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      mutationType: serializer.fromJson<String>(json['mutationType']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      baseSnapshotJson: serializer.fromJson<String>(json['baseSnapshotJson']),
      baseVersion: serializer.fromJson<int>(json['baseVersion']),
      checksum: serializer.fromJson<String>(json['checksum']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityId': serializer.toJson<String>(entityId),
      'entityType': serializer.toJson<String>(entityType),
      'mutationType': serializer.toJson<String>(mutationType),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'baseSnapshotJson': serializer.toJson<String>(baseSnapshotJson),
      'baseVersion': serializer.toJson<int>(baseVersion),
      'checksum': serializer.toJson<String>(checksum),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncMutation copyWith({
    int? id,
    String? entityId,
    String? entityType,
    String? mutationType,
    String? payloadJson,
    String? baseSnapshotJson,
    int? baseVersion,
    String? checksum,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
  }) => SyncMutation(
    id: id ?? this.id,
    entityId: entityId ?? this.entityId,
    entityType: entityType ?? this.entityType,
    mutationType: mutationType ?? this.mutationType,
    payloadJson: payloadJson ?? this.payloadJson,
    baseSnapshotJson: baseSnapshotJson ?? this.baseSnapshotJson,
    baseVersion: baseVersion ?? this.baseVersion,
    checksum: checksum ?? this.checksum,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncMutation copyWithCompanion(SyncMutationsCompanion data) {
    return SyncMutation(
      id: data.id.present ? data.id.value : this.id,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      mutationType: data.mutationType.present
          ? data.mutationType.value
          : this.mutationType,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      baseSnapshotJson: data.baseSnapshotJson.present
          ? data.baseSnapshotJson.value
          : this.baseSnapshotJson,
      baseVersion: data.baseVersion.present
          ? data.baseVersion.value
          : this.baseVersion,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMutation(')
          ..write('id: $id, ')
          ..write('entityId: $entityId, ')
          ..write('entityType: $entityType, ')
          ..write('mutationType: $mutationType, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('baseSnapshotJson: $baseSnapshotJson, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('checksum: $checksum, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityId,
    entityType,
    mutationType,
    payloadJson,
    baseSnapshotJson,
    baseVersion,
    checksum,
    retryCount,
    lastError,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMutation &&
          other.id == this.id &&
          other.entityId == this.entityId &&
          other.entityType == this.entityType &&
          other.mutationType == this.mutationType &&
          other.payloadJson == this.payloadJson &&
          other.baseSnapshotJson == this.baseSnapshotJson &&
          other.baseVersion == this.baseVersion &&
          other.checksum == this.checksum &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncMutationsCompanion extends UpdateCompanion<SyncMutation> {
  final Value<int> id;
  final Value<String> entityId;
  final Value<String> entityType;
  final Value<String> mutationType;
  final Value<String> payloadJson;
  final Value<String> baseSnapshotJson;
  final Value<int> baseVersion;
  final Value<String> checksum;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  const SyncMutationsCompanion({
    this.id = const Value.absent(),
    this.entityId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.mutationType = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.baseSnapshotJson = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.checksum = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncMutationsCompanion.insert({
    this.id = const Value.absent(),
    required String entityId,
    this.entityType = const Value.absent(),
    required String mutationType,
    required String payloadJson,
    this.baseSnapshotJson = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.checksum = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
  }) : entityId = Value(entityId),
       mutationType = Value(mutationType),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<SyncMutation> custom({
    Expression<int>? id,
    Expression<String>? entityId,
    Expression<String>? entityType,
    Expression<String>? mutationType,
    Expression<String>? payloadJson,
    Expression<String>? baseSnapshotJson,
    Expression<int>? baseVersion,
    Expression<String>? checksum,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityId != null) 'entity_id': entityId,
      if (entityType != null) 'entity_type': entityType,
      if (mutationType != null) 'mutation_type': mutationType,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (baseSnapshotJson != null) 'base_snapshot_json': baseSnapshotJson,
      if (baseVersion != null) 'base_version': baseVersion,
      if (checksum != null) 'checksum': checksum,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncMutationsCompanion copyWith({
    Value<int>? id,
    Value<String>? entityId,
    Value<String>? entityType,
    Value<String>? mutationType,
    Value<String>? payloadJson,
    Value<String>? baseSnapshotJson,
    Value<int>? baseVersion,
    Value<String>? checksum,
    Value<int>? retryCount,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
  }) {
    return SyncMutationsCompanion(
      id: id ?? this.id,
      entityId: entityId ?? this.entityId,
      entityType: entityType ?? this.entityType,
      mutationType: mutationType ?? this.mutationType,
      payloadJson: payloadJson ?? this.payloadJson,
      baseSnapshotJson: baseSnapshotJson ?? this.baseSnapshotJson,
      baseVersion: baseVersion ?? this.baseVersion,
      checksum: checksum ?? this.checksum,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (mutationType.present) {
      map['mutation_type'] = Variable<String>(mutationType.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (baseSnapshotJson.present) {
      map['base_snapshot_json'] = Variable<String>(baseSnapshotJson.value);
    }
    if (baseVersion.present) {
      map['base_version'] = Variable<int>(baseVersion.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMutationsCompanion(')
          ..write('id: $id, ')
          ..write('entityId: $entityId, ')
          ..write('entityType: $entityType, ')
          ..write('mutationType: $mutationType, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('baseSnapshotJson: $baseSnapshotJson, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('checksum: $checksum, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ConflictLogsTable extends ConflictLogs
    with TableInfo<$ConflictLogsTable, ConflictLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConflictLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strategyMeta = const VerificationMeta(
    'strategy',
  );
  @override
  late final GeneratedColumn<String> strategy = GeneratedColumn<String>(
    'strategy',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPayloadJsonMeta = const VerificationMeta(
    'localPayloadJson',
  );
  @override
  late final GeneratedColumn<String> localPayloadJson = GeneratedColumn<String>(
    'local_payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remotePayloadJsonMeta = const VerificationMeta(
    'remotePayloadJson',
  );
  @override
  late final GeneratedColumn<String> remotePayloadJson =
      GeneratedColumn<String>(
        'remote_payload_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _resolvedPayloadJsonMeta =
      const VerificationMeta('resolvedPayloadJson');
  @override
  late final GeneratedColumn<String> resolvedPayloadJson =
      GeneratedColumn<String>(
        'resolved_payload_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _divergedFieldsJsonMeta =
      const VerificationMeta('divergedFieldsJson');
  @override
  late final GeneratedColumn<String> divergedFieldsJson =
      GeneratedColumn<String>(
        'diverged_fields_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityId,
    strategy,
    localPayloadJson,
    remotePayloadJson,
    resolvedPayloadJson,
    divergedFieldsJson,
    resolvedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conflict_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConflictLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('strategy')) {
      context.handle(
        _strategyMeta,
        strategy.isAcceptableOrUnknown(data['strategy']!, _strategyMeta),
      );
    } else if (isInserting) {
      context.missing(_strategyMeta);
    }
    if (data.containsKey('local_payload_json')) {
      context.handle(
        _localPayloadJsonMeta,
        localPayloadJson.isAcceptableOrUnknown(
          data['local_payload_json']!,
          _localPayloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localPayloadJsonMeta);
    }
    if (data.containsKey('remote_payload_json')) {
      context.handle(
        _remotePayloadJsonMeta,
        remotePayloadJson.isAcceptableOrUnknown(
          data['remote_payload_json']!,
          _remotePayloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remotePayloadJsonMeta);
    }
    if (data.containsKey('resolved_payload_json')) {
      context.handle(
        _resolvedPayloadJsonMeta,
        resolvedPayloadJson.isAcceptableOrUnknown(
          data['resolved_payload_json']!,
          _resolvedPayloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resolvedPayloadJsonMeta);
    }
    if (data.containsKey('diverged_fields_json')) {
      context.handle(
        _divergedFieldsJsonMeta,
        divergedFieldsJson.isAcceptableOrUnknown(
          data['diverged_fields_json']!,
          _divergedFieldsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_divergedFieldsJsonMeta);
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_resolvedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConflictLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConflictLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      strategy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strategy'],
      )!,
      localPayloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_payload_json'],
      )!,
      remotePayloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_payload_json'],
      )!,
      resolvedPayloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolved_payload_json'],
      )!,
      divergedFieldsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diverged_fields_json'],
      )!,
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      )!,
    );
  }

  @override
  $ConflictLogsTable createAlias(String alias) {
    return $ConflictLogsTable(attachedDatabase, alias);
  }
}

class ConflictLog extends DataClass implements Insertable<ConflictLog> {
  final int id;
  final String entityId;
  final String strategy;
  final String localPayloadJson;
  final String remotePayloadJson;
  final String resolvedPayloadJson;
  final String divergedFieldsJson;
  final DateTime resolvedAt;
  const ConflictLog({
    required this.id,
    required this.entityId,
    required this.strategy,
    required this.localPayloadJson,
    required this.remotePayloadJson,
    required this.resolvedPayloadJson,
    required this.divergedFieldsJson,
    required this.resolvedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_id'] = Variable<String>(entityId);
    map['strategy'] = Variable<String>(strategy);
    map['local_payload_json'] = Variable<String>(localPayloadJson);
    map['remote_payload_json'] = Variable<String>(remotePayloadJson);
    map['resolved_payload_json'] = Variable<String>(resolvedPayloadJson);
    map['diverged_fields_json'] = Variable<String>(divergedFieldsJson);
    map['resolved_at'] = Variable<DateTime>(resolvedAt);
    return map;
  }

  ConflictLogsCompanion toCompanion(bool nullToAbsent) {
    return ConflictLogsCompanion(
      id: Value(id),
      entityId: Value(entityId),
      strategy: Value(strategy),
      localPayloadJson: Value(localPayloadJson),
      remotePayloadJson: Value(remotePayloadJson),
      resolvedPayloadJson: Value(resolvedPayloadJson),
      divergedFieldsJson: Value(divergedFieldsJson),
      resolvedAt: Value(resolvedAt),
    );
  }

  factory ConflictLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConflictLog(
      id: serializer.fromJson<int>(json['id']),
      entityId: serializer.fromJson<String>(json['entityId']),
      strategy: serializer.fromJson<String>(json['strategy']),
      localPayloadJson: serializer.fromJson<String>(json['localPayloadJson']),
      remotePayloadJson: serializer.fromJson<String>(json['remotePayloadJson']),
      resolvedPayloadJson: serializer.fromJson<String>(
        json['resolvedPayloadJson'],
      ),
      divergedFieldsJson: serializer.fromJson<String>(
        json['divergedFieldsJson'],
      ),
      resolvedAt: serializer.fromJson<DateTime>(json['resolvedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityId': serializer.toJson<String>(entityId),
      'strategy': serializer.toJson<String>(strategy),
      'localPayloadJson': serializer.toJson<String>(localPayloadJson),
      'remotePayloadJson': serializer.toJson<String>(remotePayloadJson),
      'resolvedPayloadJson': serializer.toJson<String>(resolvedPayloadJson),
      'divergedFieldsJson': serializer.toJson<String>(divergedFieldsJson),
      'resolvedAt': serializer.toJson<DateTime>(resolvedAt),
    };
  }

  ConflictLog copyWith({
    int? id,
    String? entityId,
    String? strategy,
    String? localPayloadJson,
    String? remotePayloadJson,
    String? resolvedPayloadJson,
    String? divergedFieldsJson,
    DateTime? resolvedAt,
  }) => ConflictLog(
    id: id ?? this.id,
    entityId: entityId ?? this.entityId,
    strategy: strategy ?? this.strategy,
    localPayloadJson: localPayloadJson ?? this.localPayloadJson,
    remotePayloadJson: remotePayloadJson ?? this.remotePayloadJson,
    resolvedPayloadJson: resolvedPayloadJson ?? this.resolvedPayloadJson,
    divergedFieldsJson: divergedFieldsJson ?? this.divergedFieldsJson,
    resolvedAt: resolvedAt ?? this.resolvedAt,
  );
  ConflictLog copyWithCompanion(ConflictLogsCompanion data) {
    return ConflictLog(
      id: data.id.present ? data.id.value : this.id,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      strategy: data.strategy.present ? data.strategy.value : this.strategy,
      localPayloadJson: data.localPayloadJson.present
          ? data.localPayloadJson.value
          : this.localPayloadJson,
      remotePayloadJson: data.remotePayloadJson.present
          ? data.remotePayloadJson.value
          : this.remotePayloadJson,
      resolvedPayloadJson: data.resolvedPayloadJson.present
          ? data.resolvedPayloadJson.value
          : this.resolvedPayloadJson,
      divergedFieldsJson: data.divergedFieldsJson.present
          ? data.divergedFieldsJson.value
          : this.divergedFieldsJson,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConflictLog(')
          ..write('id: $id, ')
          ..write('entityId: $entityId, ')
          ..write('strategy: $strategy, ')
          ..write('localPayloadJson: $localPayloadJson, ')
          ..write('remotePayloadJson: $remotePayloadJson, ')
          ..write('resolvedPayloadJson: $resolvedPayloadJson, ')
          ..write('divergedFieldsJson: $divergedFieldsJson, ')
          ..write('resolvedAt: $resolvedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityId,
    strategy,
    localPayloadJson,
    remotePayloadJson,
    resolvedPayloadJson,
    divergedFieldsJson,
    resolvedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConflictLog &&
          other.id == this.id &&
          other.entityId == this.entityId &&
          other.strategy == this.strategy &&
          other.localPayloadJson == this.localPayloadJson &&
          other.remotePayloadJson == this.remotePayloadJson &&
          other.resolvedPayloadJson == this.resolvedPayloadJson &&
          other.divergedFieldsJson == this.divergedFieldsJson &&
          other.resolvedAt == this.resolvedAt);
}

class ConflictLogsCompanion extends UpdateCompanion<ConflictLog> {
  final Value<int> id;
  final Value<String> entityId;
  final Value<String> strategy;
  final Value<String> localPayloadJson;
  final Value<String> remotePayloadJson;
  final Value<String> resolvedPayloadJson;
  final Value<String> divergedFieldsJson;
  final Value<DateTime> resolvedAt;
  const ConflictLogsCompanion({
    this.id = const Value.absent(),
    this.entityId = const Value.absent(),
    this.strategy = const Value.absent(),
    this.localPayloadJson = const Value.absent(),
    this.remotePayloadJson = const Value.absent(),
    this.resolvedPayloadJson = const Value.absent(),
    this.divergedFieldsJson = const Value.absent(),
    this.resolvedAt = const Value.absent(),
  });
  ConflictLogsCompanion.insert({
    this.id = const Value.absent(),
    required String entityId,
    required String strategy,
    required String localPayloadJson,
    required String remotePayloadJson,
    required String resolvedPayloadJson,
    required String divergedFieldsJson,
    required DateTime resolvedAt,
  }) : entityId = Value(entityId),
       strategy = Value(strategy),
       localPayloadJson = Value(localPayloadJson),
       remotePayloadJson = Value(remotePayloadJson),
       resolvedPayloadJson = Value(resolvedPayloadJson),
       divergedFieldsJson = Value(divergedFieldsJson),
       resolvedAt = Value(resolvedAt);
  static Insertable<ConflictLog> custom({
    Expression<int>? id,
    Expression<String>? entityId,
    Expression<String>? strategy,
    Expression<String>? localPayloadJson,
    Expression<String>? remotePayloadJson,
    Expression<String>? resolvedPayloadJson,
    Expression<String>? divergedFieldsJson,
    Expression<DateTime>? resolvedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityId != null) 'entity_id': entityId,
      if (strategy != null) 'strategy': strategy,
      if (localPayloadJson != null) 'local_payload_json': localPayloadJson,
      if (remotePayloadJson != null) 'remote_payload_json': remotePayloadJson,
      if (resolvedPayloadJson != null)
        'resolved_payload_json': resolvedPayloadJson,
      if (divergedFieldsJson != null)
        'diverged_fields_json': divergedFieldsJson,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
    });
  }

  ConflictLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? entityId,
    Value<String>? strategy,
    Value<String>? localPayloadJson,
    Value<String>? remotePayloadJson,
    Value<String>? resolvedPayloadJson,
    Value<String>? divergedFieldsJson,
    Value<DateTime>? resolvedAt,
  }) {
    return ConflictLogsCompanion(
      id: id ?? this.id,
      entityId: entityId ?? this.entityId,
      strategy: strategy ?? this.strategy,
      localPayloadJson: localPayloadJson ?? this.localPayloadJson,
      remotePayloadJson: remotePayloadJson ?? this.remotePayloadJson,
      resolvedPayloadJson: resolvedPayloadJson ?? this.resolvedPayloadJson,
      divergedFieldsJson: divergedFieldsJson ?? this.divergedFieldsJson,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (strategy.present) {
      map['strategy'] = Variable<String>(strategy.value);
    }
    if (localPayloadJson.present) {
      map['local_payload_json'] = Variable<String>(localPayloadJson.value);
    }
    if (remotePayloadJson.present) {
      map['remote_payload_json'] = Variable<String>(remotePayloadJson.value);
    }
    if (resolvedPayloadJson.present) {
      map['resolved_payload_json'] = Variable<String>(
        resolvedPayloadJson.value,
      );
    }
    if (divergedFieldsJson.present) {
      map['diverged_fields_json'] = Variable<String>(divergedFieldsJson.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConflictLogsCompanion(')
          ..write('id: $id, ')
          ..write('entityId: $entityId, ')
          ..write('strategy: $strategy, ')
          ..write('localPayloadJson: $localPayloadJson, ')
          ..write('remotePayloadJson: $remotePayloadJson, ')
          ..write('resolvedPayloadJson: $resolvedPayloadJson, ')
          ..write('divergedFieldsJson: $divergedFieldsJson, ')
          ..write('resolvedAt: $resolvedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WorkOrdersTable workOrders = $WorkOrdersTable(this);
  late final $WorkOrderTasksTable workOrderTasks = $WorkOrderTasksTable(this);
  late final $EquipmentAssetsTable equipmentAssets = $EquipmentAssetsTable(
    this,
  );
  late final $EvidenceAttachmentsTable evidenceAttachments =
      $EvidenceAttachmentsTable(this);
  late final $SyncMutationsTable syncMutations = $SyncMutationsTable(this);
  late final $ConflictLogsTable conflictLogs = $ConflictLogsTable(this);
  late final Index idxWorkOrdersStatusPriority = Index(
    'idx_work_orders_status_priority',
    'CREATE INDEX idx_work_orders_status_priority ON work_orders (status, priority)',
  );
  late final Index idxWorkOrdersUpdatedAt = Index(
    'idx_work_orders_updated_at',
    'CREATE INDEX idx_work_orders_updated_at ON work_orders (updated_at)',
  );
  late final Index idxWorkOrdersSector = Index(
    'idx_work_orders_sector',
    'CREATE INDEX idx_work_orders_sector ON work_orders (sector)',
  );
  late final Index idxTasksWorkOrder = Index(
    'idx_tasks_work_order',
    'CREATE INDEX idx_tasks_work_order ON work_order_tasks (work_order_id, sort_order)',
  );
  late final Index idxEvidenceWorkOrder = Index(
    'idx_evidence_work_order',
    'CREATE INDEX idx_evidence_work_order ON evidence_attachments (work_order_id)',
  );
  late final Index idxSyncMutationsCreated = Index(
    'idx_sync_mutations_created',
    'CREATE INDEX idx_sync_mutations_created ON sync_mutations (created_at)',
  );
  late final WorkOrderDao workOrderDao = WorkOrderDao(this as AppDatabase);
  late final SyncDao syncDao = SyncDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    workOrders,
    workOrderTasks,
    equipmentAssets,
    evidenceAttachments,
    syncMutations,
    conflictLogs,
    idxWorkOrdersStatusPriority,
    idxWorkOrdersUpdatedAt,
    idxWorkOrdersSector,
    idxTasksWorkOrder,
    idxEvidenceWorkOrder,
    idxSyncMutationsCreated,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'work_orders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('work_order_tasks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'work_orders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('evidence_attachments', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$WorkOrdersTableCreateCompanionBuilder = WorkOrdersCompanion Function({
  required String id,
  required String title,
  required String description,
  required String status,
  required String priority,
  Value<String> sector,
  Value<String?> equipmentId,
  Value<String> assignedTechnician,
  Value<String> notes,
  Value<double> latitude,
  Value<double> longitude,
  Value<int> version,
  required DateTime scheduledDate,
  Value<bool> isSynced,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$WorkOrdersTableUpdateCompanionBuilder = WorkOrdersCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> description,
  Value<String> status,
  Value<String> priority,
  Value<String> sector,
  Value<String?> equipmentId,
  Value<String> assignedTechnician,
  Value<String> notes,
  Value<double> latitude,
  Value<double> longitude,
  Value<int> version,
  Value<DateTime> scheduledDate,
  Value<bool> isSynced,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$WorkOrdersTableReferences
    extends BaseReferences<_$AppDatabase, $WorkOrdersTable, WorkOrder> {
  $$WorkOrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WorkOrderTasksTable, List<WorkOrderTask>>
  _workOrderTasksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workOrderTasks,
    aliasName: 'work_orders__id__work_order_tasks__work_order_id',
  );

  $$WorkOrderTasksTableProcessedTableManager get workOrderTasksRefs {
    final manager = $$WorkOrderTasksTableTableManager(
      $_db,
      $_db.workOrderTasks,
    ).filter((f) => f.workOrderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workOrderTasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EvidenceAttachmentsTable,
    List<EvidenceAttachment>
  >
  _evidenceAttachmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.evidenceAttachments,
        aliasName: 'work_orders__id__evidence_attachments__work_order_id',
      );

  $$EvidenceAttachmentsTableProcessedTableManager get evidenceAttachmentsRefs {
    final manager = $$EvidenceAttachmentsTableTableManager(
      $_db,
      $_db.evidenceAttachments,
    ).filter((f) => f.workOrderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _evidenceAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $WorkOrdersTable> {
  $$WorkOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sector => $composableBuilder(
    column: $table.sector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipmentId => $composableBuilder(
    column: $table.equipmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assignedTechnician => $composableBuilder(
    column: $table.assignedTechnician,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> workOrderTasksRefs(
    Expression<bool> Function($$WorkOrderTasksTableFilterComposer f) f,
  ) {
    final $$WorkOrderTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workOrderTasks,
      getReferencedColumn: (t) => t.workOrderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrderTasksTableFilterComposer(
            $db: $db,
            $table: $db.workOrderTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> evidenceAttachmentsRefs(
    Expression<bool> Function($$EvidenceAttachmentsTableFilterComposer f) f,
  ) {
    final $$EvidenceAttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evidenceAttachments,
      getReferencedColumn: (t) => t.workOrderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvidenceAttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.evidenceAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkOrdersTable> {
  $$WorkOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sector => $composableBuilder(
    column: $table.sector,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipmentId => $composableBuilder(
    column: $table.equipmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignedTechnician => $composableBuilder(
    column: $table.assignedTechnician,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkOrdersTable> {
  $$WorkOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get sector =>
      $composableBuilder(column: $table.sector, builder: (column) => column);

  GeneratedColumn<String> get equipmentId => $composableBuilder(
    column: $table.equipmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assignedTechnician => $composableBuilder(
    column: $table.assignedTechnician,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> workOrderTasksRefs<T extends Object>(
    Expression<T> Function($$WorkOrderTasksTableAnnotationComposer a) f,
  ) {
    final $$WorkOrderTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workOrderTasks,
      getReferencedColumn: (t) => t.workOrderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrderTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.workOrderTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> evidenceAttachmentsRefs<T extends Object>(
    Expression<T> Function($$EvidenceAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$EvidenceAttachmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.evidenceAttachments,
          getReferencedColumn: (t) => t.workOrderId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EvidenceAttachmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.evidenceAttachments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WorkOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkOrdersTable,
          WorkOrder,
          $$WorkOrdersTableFilterComposer,
          $$WorkOrdersTableOrderingComposer,
          $$WorkOrdersTableAnnotationComposer,
          $$WorkOrdersTableCreateCompanionBuilder,
          $$WorkOrdersTableUpdateCompanionBuilder,
          (WorkOrder, $$WorkOrdersTableReferences),
          WorkOrder,
          PrefetchHooks Function({
            bool workOrderTasksRefs,
            bool evidenceAttachmentsRefs,
          })
        > {
  $$WorkOrdersTableTableManager(_$AppDatabase db, $WorkOrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> sector = const Value.absent(),
                Value<String?> equipmentId = const Value.absent(),
                Value<String> assignedTechnician = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> scheduledDate = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkOrdersCompanion(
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
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String description,
                required String status,
                required String priority,
                Value<String> sector = const Value.absent(),
                Value<String?> equipmentId = const Value.absent(),
                Value<String> assignedTechnician = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<int> version = const Value.absent(),
                required DateTime scheduledDate,
                Value<bool> isSynced = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkOrdersCompanion.insert(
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
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkOrdersTable, WorkOrder>(table),
                  $$WorkOrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({workOrderTasksRefs = false, evidenceAttachmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workOrderTasksRefs) db.workOrderTasks,
                    if (evidenceAttachmentsRefs) db.evidenceAttachments,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workOrderTasksRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkOrder,
                          $WorkOrdersTable,
                          WorkOrderTask,
                          $WorkOrderTasksTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorkOrdersTableReferences
                              ._workOrderTasksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).workOrderTasksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'work_order_id',
                          typedResults: items,
                        ),
                      if (evidenceAttachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkOrder,
                          $WorkOrdersTable,
                          EvidenceAttachment,
                          $EvidenceAttachmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorkOrdersTableReferences
                              ._evidenceAttachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).evidenceAttachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'work_order_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorkOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkOrdersTable,
      WorkOrder,
      $$WorkOrdersTableFilterComposer,
      $$WorkOrdersTableOrderingComposer,
      $$WorkOrdersTableAnnotationComposer,
      $$WorkOrdersTableCreateCompanionBuilder,
      $$WorkOrdersTableUpdateCompanionBuilder,
      (WorkOrder, $$WorkOrdersTableReferences),
      WorkOrder,
      PrefetchHooks Function({
        bool workOrderTasksRefs,
        bool evidenceAttachmentsRefs,
      })
    >;
typedef $$WorkOrderTasksTableCreateCompanionBuilder =
    WorkOrderTasksCompanion Function({
      required String id,
      required String workOrderId,
      required int sortOrder,
      required String title,
      Value<bool> isCompleted,
      Value<String?> completedBy,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });
typedef $$WorkOrderTasksTableUpdateCompanionBuilder =
    WorkOrderTasksCompanion Function({
      Value<String> id,
      Value<String> workOrderId,
      Value<int> sortOrder,
      Value<String> title,
      Value<bool> isCompleted,
      Value<String?> completedBy,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });

final class $$WorkOrderTasksTableReferences
    extends BaseReferences<_$AppDatabase, $WorkOrderTasksTable, WorkOrderTask> {
  $$WorkOrderTasksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorkOrdersTable _workOrderIdTable(_$AppDatabase db) => db.workOrders
      .createAlias('work_order_tasks__work_order_id__work_orders__id');

  $$WorkOrdersTableProcessedTableManager get workOrderId {
    final $_column = $_itemColumn<String>('work_order_id')!;

    final manager = $$WorkOrdersTableTableManager(
      $_db,
      $_db.workOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WorkOrderTasksTableFilterComposer
    extends Composer<_$AppDatabase, $WorkOrderTasksTable> {
  $$WorkOrderTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedBy => $composableBuilder(
    column: $table.completedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkOrdersTableFilterComposer get workOrderId {
    final $$WorkOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workOrderId,
      referencedTable: $db.workOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrdersTableFilterComposer(
            $db: $db,
            $table: $db.workOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkOrderTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkOrderTasksTable> {
  $$WorkOrderTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedBy => $composableBuilder(
    column: $table.completedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkOrdersTableOrderingComposer get workOrderId {
    final $$WorkOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workOrderId,
      referencedTable: $db.workOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.workOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkOrderTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkOrderTasksTable> {
  $$WorkOrderTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completedBy => $composableBuilder(
    column: $table.completedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$WorkOrdersTableAnnotationComposer get workOrderId {
    final $$WorkOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workOrderId,
      referencedTable: $db.workOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.workOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkOrderTasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkOrderTasksTable,
          WorkOrderTask,
          $$WorkOrderTasksTableFilterComposer,
          $$WorkOrderTasksTableOrderingComposer,
          $$WorkOrderTasksTableAnnotationComposer,
          $$WorkOrderTasksTableCreateCompanionBuilder,
          $$WorkOrderTasksTableUpdateCompanionBuilder,
          (WorkOrderTask, $$WorkOrderTasksTableReferences),
          WorkOrderTask,
          PrefetchHooks Function({bool workOrderId})
        > {
  $$WorkOrderTasksTableTableManager(
    _$AppDatabase db,
    $WorkOrderTasksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkOrderTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkOrderTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkOrderTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workOrderId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> completedBy = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkOrderTasksCompanion(
                id: id,
                workOrderId: workOrderId,
                sortOrder: sortOrder,
                title: title,
                isCompleted: isCompleted,
                completedBy: completedBy,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workOrderId,
                required int sortOrder,
                required String title,
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> completedBy = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkOrderTasksCompanion.insert(
                id: id,
                workOrderId: workOrderId,
                sortOrder: sortOrder,
                title: title,
                isCompleted: isCompleted,
                completedBy: completedBy,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkOrderTasksTable, WorkOrderTask>(table),
                  $$WorkOrderTasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workOrderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workOrderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workOrderId,
                        referencedTable: $$WorkOrderTasksTableReferences
                            ._workOrderIdTable(db),
                        referencedColumn: $$WorkOrderTasksTableReferences
                            ._workOrderIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WorkOrderTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkOrderTasksTable,
      WorkOrderTask,
      $$WorkOrderTasksTableFilterComposer,
      $$WorkOrderTasksTableOrderingComposer,
      $$WorkOrderTasksTableAnnotationComposer,
      $$WorkOrderTasksTableCreateCompanionBuilder,
      $$WorkOrderTasksTableUpdateCompanionBuilder,
      (WorkOrderTask, $$WorkOrderTasksTableReferences),
      WorkOrderTask,
      PrefetchHooks Function({bool workOrderId})
    >;
typedef $$EquipmentAssetsTableCreateCompanionBuilder =
    EquipmentAssetsCompanion Function({
      required String id,
      required String assetName,
      required String beaconUuid,
      required String barcodeValue,
      required String sector,
      required double latitude,
      required double longitude,
      Value<bool> isVerified,
      Value<DateTime?> lastVerifiedAt,
      Value<int> rowid,
    });
typedef $$EquipmentAssetsTableUpdateCompanionBuilder =
    EquipmentAssetsCompanion Function({
      Value<String> id,
      Value<String> assetName,
      Value<String> beaconUuid,
      Value<String> barcodeValue,
      Value<String> sector,
      Value<double> latitude,
      Value<double> longitude,
      Value<bool> isVerified,
      Value<DateTime?> lastVerifiedAt,
      Value<int> rowid,
    });

class $$EquipmentAssetsTableFilterComposer
    extends Composer<_$AppDatabase, $EquipmentAssetsTable> {
  $$EquipmentAssetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetName => $composableBuilder(
    column: $table.assetName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beaconUuid => $composableBuilder(
    column: $table.beaconUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barcodeValue => $composableBuilder(
    column: $table.barcodeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sector => $composableBuilder(
    column: $table.sector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastVerifiedAt => $composableBuilder(
    column: $table.lastVerifiedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EquipmentAssetsTableOrderingComposer
    extends Composer<_$AppDatabase, $EquipmentAssetsTable> {
  $$EquipmentAssetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetName => $composableBuilder(
    column: $table.assetName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beaconUuid => $composableBuilder(
    column: $table.beaconUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barcodeValue => $composableBuilder(
    column: $table.barcodeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sector => $composableBuilder(
    column: $table.sector,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastVerifiedAt => $composableBuilder(
    column: $table.lastVerifiedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EquipmentAssetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquipmentAssetsTable> {
  $$EquipmentAssetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get assetName =>
      $composableBuilder(column: $table.assetName, builder: (column) => column);

  GeneratedColumn<String> get beaconUuid => $composableBuilder(
    column: $table.beaconUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get barcodeValue => $composableBuilder(
    column: $table.barcodeValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sector =>
      $composableBuilder(column: $table.sector, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastVerifiedAt => $composableBuilder(
    column: $table.lastVerifiedAt,
    builder: (column) => column,
  );
}

class $$EquipmentAssetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquipmentAssetsTable,
          EquipmentAsset,
          $$EquipmentAssetsTableFilterComposer,
          $$EquipmentAssetsTableOrderingComposer,
          $$EquipmentAssetsTableAnnotationComposer,
          $$EquipmentAssetsTableCreateCompanionBuilder,
          $$EquipmentAssetsTableUpdateCompanionBuilder,
          (
            EquipmentAsset,
            BaseReferences<
              _$AppDatabase,
              $EquipmentAssetsTable,
              EquipmentAsset
            >,
          ),
          EquipmentAsset,
          PrefetchHooks Function()
        > {
  $$EquipmentAssetsTableTableManager(
    _$AppDatabase db,
    $EquipmentAssetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquipmentAssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquipmentAssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquipmentAssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> assetName = const Value.absent(),
                Value<String> beaconUuid = const Value.absent(),
                Value<String> barcodeValue = const Value.absent(),
                Value<String> sector = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
                Value<DateTime?> lastVerifiedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquipmentAssetsCompanion(
                id: id,
                assetName: assetName,
                beaconUuid: beaconUuid,
                barcodeValue: barcodeValue,
                sector: sector,
                latitude: latitude,
                longitude: longitude,
                isVerified: isVerified,
                lastVerifiedAt: lastVerifiedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String assetName,
                required String beaconUuid,
                required String barcodeValue,
                required String sector,
                required double latitude,
                required double longitude,
                Value<bool> isVerified = const Value.absent(),
                Value<DateTime?> lastVerifiedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquipmentAssetsCompanion.insert(
                id: id,
                assetName: assetName,
                beaconUuid: beaconUuid,
                barcodeValue: barcodeValue,
                sector: sector,
                latitude: latitude,
                longitude: longitude,
                isVerified: isVerified,
                lastVerifiedAt: lastVerifiedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquipmentAssetsTable, EquipmentAsset>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $EquipmentAssetsTable,
                    EquipmentAsset
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EquipmentAssetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquipmentAssetsTable,
      EquipmentAsset,
      $$EquipmentAssetsTableFilterComposer,
      $$EquipmentAssetsTableOrderingComposer,
      $$EquipmentAssetsTableAnnotationComposer,
      $$EquipmentAssetsTableCreateCompanionBuilder,
      $$EquipmentAssetsTableUpdateCompanionBuilder,
      (
        EquipmentAsset,
        BaseReferences<_$AppDatabase, $EquipmentAssetsTable, EquipmentAsset>,
      ),
      EquipmentAsset,
      PrefetchHooks Function()
    >;
typedef $$EvidenceAttachmentsTableCreateCompanionBuilder =
    EvidenceAttachmentsCompanion Function({
      required String id,
      required String workOrderId,
      required String kind,
      required String label,
      required String filePath,
      required String metadataJson,
      Value<int> durationSeconds,
      Value<int> byteSize,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$EvidenceAttachmentsTableUpdateCompanionBuilder =
    EvidenceAttachmentsCompanion Function({
      Value<String> id,
      Value<String> workOrderId,
      Value<String> kind,
      Value<String> label,
      Value<String> filePath,
      Value<String> metadataJson,
      Value<int> durationSeconds,
      Value<int> byteSize,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$EvidenceAttachmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EvidenceAttachmentsTable,
          EvidenceAttachment
        > {
  $$EvidenceAttachmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorkOrdersTable _workOrderIdTable(_$AppDatabase db) => db.workOrders
      .createAlias('evidence_attachments__work_order_id__work_orders__id');

  $$WorkOrdersTableProcessedTableManager get workOrderId {
    final $_column = $_itemColumn<String>('work_order_id')!;

    final manager = $$WorkOrdersTableTableManager(
      $_db,
      $_db.workOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EvidenceAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $EvidenceAttachmentsTable> {
  $$EvidenceAttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkOrdersTableFilterComposer get workOrderId {
    final $$WorkOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workOrderId,
      referencedTable: $db.workOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrdersTableFilterComposer(
            $db: $db,
            $table: $db.workOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvidenceAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $EvidenceAttachmentsTable> {
  $$EvidenceAttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkOrdersTableOrderingComposer get workOrderId {
    final $$WorkOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workOrderId,
      referencedTable: $db.workOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.workOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvidenceAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvidenceAttachmentsTable> {
  $$EvidenceAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get byteSize =>
      $composableBuilder(column: $table.byteSize, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$WorkOrdersTableAnnotationComposer get workOrderId {
    final $$WorkOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workOrderId,
      referencedTable: $db.workOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.workOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvidenceAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EvidenceAttachmentsTable,
          EvidenceAttachment,
          $$EvidenceAttachmentsTableFilterComposer,
          $$EvidenceAttachmentsTableOrderingComposer,
          $$EvidenceAttachmentsTableAnnotationComposer,
          $$EvidenceAttachmentsTableCreateCompanionBuilder,
          $$EvidenceAttachmentsTableUpdateCompanionBuilder,
          (EvidenceAttachment, $$EvidenceAttachmentsTableReferences),
          EvidenceAttachment,
          PrefetchHooks Function({bool workOrderId})
        > {
  $$EvidenceAttachmentsTableTableManager(
    _$AppDatabase db,
    $EvidenceAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvidenceAttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvidenceAttachmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EvidenceAttachmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workOrderId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int> byteSize = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EvidenceAttachmentsCompanion(
                id: id,
                workOrderId: workOrderId,
                kind: kind,
                label: label,
                filePath: filePath,
                metadataJson: metadataJson,
                durationSeconds: durationSeconds,
                byteSize: byteSize,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workOrderId,
                required String kind,
                required String label,
                required String filePath,
                required String metadataJson,
                Value<int> durationSeconds = const Value.absent(),
                Value<int> byteSize = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => EvidenceAttachmentsCompanion.insert(
                id: id,
                workOrderId: workOrderId,
                kind: kind,
                label: label,
                filePath: filePath,
                metadataJson: metadataJson,
                durationSeconds: durationSeconds,
                byteSize: byteSize,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EvidenceAttachmentsTable, EvidenceAttachment>(
                    table,
                  ),
                  $$EvidenceAttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workOrderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workOrderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workOrderId,
                        referencedTable: $$EvidenceAttachmentsTableReferences
                            ._workOrderIdTable(db),
                        referencedColumn: $$EvidenceAttachmentsTableReferences
                            ._workOrderIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EvidenceAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EvidenceAttachmentsTable,
      EvidenceAttachment,
      $$EvidenceAttachmentsTableFilterComposer,
      $$EvidenceAttachmentsTableOrderingComposer,
      $$EvidenceAttachmentsTableAnnotationComposer,
      $$EvidenceAttachmentsTableCreateCompanionBuilder,
      $$EvidenceAttachmentsTableUpdateCompanionBuilder,
      (EvidenceAttachment, $$EvidenceAttachmentsTableReferences),
      EvidenceAttachment,
      PrefetchHooks Function({bool workOrderId})
    >;
typedef $$SyncMutationsTableCreateCompanionBuilder =
    SyncMutationsCompanion Function({
      Value<int> id,
      required String entityId,
      Value<String> entityType,
      required String mutationType,
      required String payloadJson,
      Value<String> baseSnapshotJson,
      Value<int> baseVersion,
      Value<String> checksum,
      Value<int> retryCount,
      Value<String?> lastError,
      required DateTime createdAt,
    });
typedef $$SyncMutationsTableUpdateCompanionBuilder =
    SyncMutationsCompanion Function({
      Value<int> id,
      Value<String> entityId,
      Value<String> entityType,
      Value<String> mutationType,
      Value<String> payloadJson,
      Value<String> baseSnapshotJson,
      Value<int> baseVersion,
      Value<String> checksum,
      Value<int> retryCount,
      Value<String?> lastError,
      Value<DateTime> createdAt,
    });

class $$SyncMutationsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMutationsTable> {
  $$SyncMutationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mutationType => $composableBuilder(
    column: $table.mutationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get baseSnapshotJson => $composableBuilder(
    column: $table.baseSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncMutationsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMutationsTable> {
  $$SyncMutationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mutationType => $composableBuilder(
    column: $table.mutationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseSnapshotJson => $composableBuilder(
    column: $table.baseSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncMutationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMutationsTable> {
  $$SyncMutationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mutationType => $composableBuilder(
    column: $table.mutationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get baseSnapshotJson => $composableBuilder(
    column: $table.baseSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checksum =>
      $composableBuilder(column: $table.checksum, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncMutationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncMutationsTable,
          SyncMutation,
          $$SyncMutationsTableFilterComposer,
          $$SyncMutationsTableOrderingComposer,
          $$SyncMutationsTableAnnotationComposer,
          $$SyncMutationsTableCreateCompanionBuilder,
          $$SyncMutationsTableUpdateCompanionBuilder,
          (
            SyncMutation,
            BaseReferences<_$AppDatabase, $SyncMutationsTable, SyncMutation>,
          ),
          SyncMutation,
          PrefetchHooks Function()
        > {
  $$SyncMutationsTableTableManager(_$AppDatabase db, $SyncMutationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMutationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMutationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMutationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> mutationType = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> baseSnapshotJson = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<String> checksum = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncMutationsCompanion(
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
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityId,
                Value<String> entityType = const Value.absent(),
                required String mutationType,
                required String payloadJson,
                Value<String> baseSnapshotJson = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<String> checksum = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
              }) => SyncMutationsCompanion.insert(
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
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncMutationsTable, SyncMutation>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncMutationsTable,
                    SyncMutation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncMutationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncMutationsTable,
      SyncMutation,
      $$SyncMutationsTableFilterComposer,
      $$SyncMutationsTableOrderingComposer,
      $$SyncMutationsTableAnnotationComposer,
      $$SyncMutationsTableCreateCompanionBuilder,
      $$SyncMutationsTableUpdateCompanionBuilder,
      (
        SyncMutation,
        BaseReferences<_$AppDatabase, $SyncMutationsTable, SyncMutation>,
      ),
      SyncMutation,
      PrefetchHooks Function()
    >;
typedef $$ConflictLogsTableCreateCompanionBuilder =
    ConflictLogsCompanion Function({
      Value<int> id,
      required String entityId,
      required String strategy,
      required String localPayloadJson,
      required String remotePayloadJson,
      required String resolvedPayloadJson,
      required String divergedFieldsJson,
      required DateTime resolvedAt,
    });
typedef $$ConflictLogsTableUpdateCompanionBuilder =
    ConflictLogsCompanion Function({
      Value<int> id,
      Value<String> entityId,
      Value<String> strategy,
      Value<String> localPayloadJson,
      Value<String> remotePayloadJson,
      Value<String> resolvedPayloadJson,
      Value<String> divergedFieldsJson,
      Value<DateTime> resolvedAt,
    });

class $$ConflictLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ConflictLogsTable> {
  $$ConflictLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strategy => $composableBuilder(
    column: $table.strategy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPayloadJson => $composableBuilder(
    column: $table.localPayloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remotePayloadJson => $composableBuilder(
    column: $table.remotePayloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolvedPayloadJson => $composableBuilder(
    column: $table.resolvedPayloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get divergedFieldsJson => $composableBuilder(
    column: $table.divergedFieldsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConflictLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConflictLogsTable> {
  $$ConflictLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strategy => $composableBuilder(
    column: $table.strategy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPayloadJson => $composableBuilder(
    column: $table.localPayloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remotePayloadJson => $composableBuilder(
    column: $table.remotePayloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolvedPayloadJson => $composableBuilder(
    column: $table.resolvedPayloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get divergedFieldsJson => $composableBuilder(
    column: $table.divergedFieldsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConflictLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConflictLogsTable> {
  $$ConflictLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get strategy =>
      $composableBuilder(column: $table.strategy, builder: (column) => column);

  GeneratedColumn<String> get localPayloadJson => $composableBuilder(
    column: $table.localPayloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remotePayloadJson => $composableBuilder(
    column: $table.remotePayloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resolvedPayloadJson => $composableBuilder(
    column: $table.resolvedPayloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get divergedFieldsJson => $composableBuilder(
    column: $table.divergedFieldsJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );
}

class $$ConflictLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConflictLogsTable,
          ConflictLog,
          $$ConflictLogsTableFilterComposer,
          $$ConflictLogsTableOrderingComposer,
          $$ConflictLogsTableAnnotationComposer,
          $$ConflictLogsTableCreateCompanionBuilder,
          $$ConflictLogsTableUpdateCompanionBuilder,
          (
            ConflictLog,
            BaseReferences<_$AppDatabase, $ConflictLogsTable, ConflictLog>,
          ),
          ConflictLog,
          PrefetchHooks Function()
        > {
  $$ConflictLogsTableTableManager(_$AppDatabase db, $ConflictLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConflictLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConflictLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConflictLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> strategy = const Value.absent(),
                Value<String> localPayloadJson = const Value.absent(),
                Value<String> remotePayloadJson = const Value.absent(),
                Value<String> resolvedPayloadJson = const Value.absent(),
                Value<String> divergedFieldsJson = const Value.absent(),
                Value<DateTime> resolvedAt = const Value.absent(),
              }) => ConflictLogsCompanion(
                id: id,
                entityId: entityId,
                strategy: strategy,
                localPayloadJson: localPayloadJson,
                remotePayloadJson: remotePayloadJson,
                resolvedPayloadJson: resolvedPayloadJson,
                divergedFieldsJson: divergedFieldsJson,
                resolvedAt: resolvedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityId,
                required String strategy,
                required String localPayloadJson,
                required String remotePayloadJson,
                required String resolvedPayloadJson,
                required String divergedFieldsJson,
                required DateTime resolvedAt,
              }) => ConflictLogsCompanion.insert(
                id: id,
                entityId: entityId,
                strategy: strategy,
                localPayloadJson: localPayloadJson,
                remotePayloadJson: remotePayloadJson,
                resolvedPayloadJson: resolvedPayloadJson,
                divergedFieldsJson: divergedFieldsJson,
                resolvedAt: resolvedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConflictLogsTable, ConflictLog>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConflictLogsTable,
                    ConflictLog
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConflictLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConflictLogsTable,
      ConflictLog,
      $$ConflictLogsTableFilterComposer,
      $$ConflictLogsTableOrderingComposer,
      $$ConflictLogsTableAnnotationComposer,
      $$ConflictLogsTableCreateCompanionBuilder,
      $$ConflictLogsTableUpdateCompanionBuilder,
      (
        ConflictLog,
        BaseReferences<_$AppDatabase, $ConflictLogsTable, ConflictLog>,
      ),
      ConflictLog,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WorkOrdersTableTableManager get workOrders =>
      $$WorkOrdersTableTableManager(_db, _db.workOrders);
  $$WorkOrderTasksTableTableManager get workOrderTasks =>
      $$WorkOrderTasksTableTableManager(_db, _db.workOrderTasks);
  $$EquipmentAssetsTableTableManager get equipmentAssets =>
      $$EquipmentAssetsTableTableManager(_db, _db.equipmentAssets);
  $$EvidenceAttachmentsTableTableManager get evidenceAttachments =>
      $$EvidenceAttachmentsTableTableManager(_db, _db.evidenceAttachments);
  $$SyncMutationsTableTableManager get syncMutations =>
      $$SyncMutationsTableTableManager(_db, _db.syncMutations);
  $$ConflictLogsTableTableManager get conflictLogs =>
      $$ConflictLogsTableTableManager(_db, _db.conflictLogs);
}
