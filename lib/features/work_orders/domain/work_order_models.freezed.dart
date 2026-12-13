// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_order_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkOrderEntity {

 String get id; String get title; String get description; String get status; String get priority; String get sector; String? get equipmentId; String get assignedTechnician; String get notes; double get latitude; double get longitude; int get version; DateTime get scheduledDate; bool get isSynced; DateTime get updatedAt;
/// Create a copy of WorkOrderEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkOrderEntityCopyWith<WorkOrderEntity> get copyWith => _$WorkOrderEntityCopyWithImpl<WorkOrderEntity>(this as WorkOrderEntity, _$identity);

  /// Serializes this WorkOrderEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkOrderEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkOrderEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.sector, _this.sector) || other.sector == _this.sector)&&(identical(other.equipmentId, _this.equipmentId) || other.equipmentId == _this.equipmentId)&&(identical(other.assignedTechnician, _this.assignedTechnician) || other.assignedTechnician == _this.assignedTechnician)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.scheduledDate, _this.scheduledDate) || other.scheduledDate == _this.scheduledDate)&&(identical(other.isSynced, _this.isSynced) || other.isSynced == _this.isSynced)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkOrderEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.status,_this.priority,_this.sector,_this.equipmentId,_this.assignedTechnician,_this.notes,_this.latitude,_this.longitude,_this.version,_this.scheduledDate,_this.isSynced,_this.updatedAt);
}

@override
String toString() {
  final _this = this as WorkOrderEntity;
  return 'WorkOrderEntity(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, status: ${_this.status}, priority: ${_this.priority}, sector: ${_this.sector}, equipmentId: ${_this.equipmentId}, assignedTechnician: ${_this.assignedTechnician}, notes: ${_this.notes}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, version: ${_this.version}, scheduledDate: ${_this.scheduledDate}, isSynced: ${_this.isSynced}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $WorkOrderEntityCopyWith<$Res>  {
  factory $WorkOrderEntityCopyWith(WorkOrderEntity value, $Res Function(WorkOrderEntity) _then) = _$WorkOrderEntityCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, String status, String priority, String sector, String? equipmentId, String assignedTechnician, String notes, double latitude, double longitude, int version, DateTime scheduledDate, bool isSynced, DateTime updatedAt
});




}
/// @nodoc
class _$WorkOrderEntityCopyWithImpl<$Res>
    implements $WorkOrderEntityCopyWith<$Res> {
  _$WorkOrderEntityCopyWithImpl(this._self, this._then);

  final WorkOrderEntity _self;
  final $Res Function(WorkOrderEntity) _then;

/// Create a copy of WorkOrderEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? status = null,Object? priority = null,Object? sector = null,Object? equipmentId = freezed,Object? assignedTechnician = null,Object? notes = null,Object? latitude = null,Object? longitude = null,Object? version = null,Object? scheduledDate = null,Object? isSynced = null,Object? updatedAt = null,}) {
  return _then(WorkOrderEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as String,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,assignedTechnician: null == assignedTechnician ? _self.assignedTechnician : assignedTechnician // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime,isSynced: null == isSynced ? _self.isSynced : isSynced // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkOrderEntity].
extension WorkOrderEntityPatterns on WorkOrderEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkOrderEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkOrderEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkOrderEntity value)  $default,){
final _that = this;
switch (_that) {
case _WorkOrderEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkOrderEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WorkOrderEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String status,  String priority,  String sector,  String? equipmentId,  String assignedTechnician,  String notes,  double latitude,  double longitude,  int version,  DateTime scheduledDate,  bool isSynced,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkOrderEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.priority,_that.sector,_that.equipmentId,_that.assignedTechnician,_that.notes,_that.latitude,_that.longitude,_that.version,_that.scheduledDate,_that.isSynced,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String status,  String priority,  String sector,  String? equipmentId,  String assignedTechnician,  String notes,  double latitude,  double longitude,  int version,  DateTime scheduledDate,  bool isSynced,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WorkOrderEntity():
return $default(_that.id,_that.title,_that.description,_that.status,_that.priority,_that.sector,_that.equipmentId,_that.assignedTechnician,_that.notes,_that.latitude,_that.longitude,_that.version,_that.scheduledDate,_that.isSynced,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  String status,  String priority,  String sector,  String? equipmentId,  String assignedTechnician,  String notes,  double latitude,  double longitude,  int version,  DateTime scheduledDate,  bool isSynced,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkOrderEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.priority,_that.sector,_that.equipmentId,_that.assignedTechnician,_that.notes,_that.latitude,_that.longitude,_that.version,_that.scheduledDate,_that.isSynced,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkOrderEntity implements WorkOrderEntity {
  const _WorkOrderEntity({required this.id, required this.title, required this.description, required this.status, required this.priority, required this.sector, this.equipmentId, required this.assignedTechnician, required this.notes, required this.latitude, required this.longitude, required this.version, required this.scheduledDate, required this.isSynced, required this.updatedAt});
  factory _WorkOrderEntity.fromJson(Map<String, dynamic> json) => _$WorkOrderEntityFromJson(json);

@override final  String id;
@override final  String title;
@override final  String description;
@override final  String status;
@override final  String priority;
@override final  String sector;
@override final  String? equipmentId;
@override final  String assignedTechnician;
@override final  String notes;
@override final  double latitude;
@override final  double longitude;
@override final  int version;
@override final  DateTime scheduledDate;
@override final  bool isSynced;
@override final  DateTime updatedAt;

/// Create a copy of WorkOrderEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkOrderEntityCopyWith<_WorkOrderEntity> get copyWith => __$WorkOrderEntityCopyWithImpl<_WorkOrderEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkOrderEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkOrderEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.assignedTechnician, assignedTechnician) || other.assignedTechnician == assignedTechnician)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.version, version) || other.version == version)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.isSynced, isSynced) || other.isSynced == isSynced)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,status,priority,sector,equipmentId,assignedTechnician,notes,latitude,longitude,version,scheduledDate,isSynced,updatedAt);
}

@override
String toString() {
    return 'WorkOrderEntity(id: $id, title: $title, description: $description, status: $status, priority: $priority, sector: $sector, equipmentId: $equipmentId, assignedTechnician: $assignedTechnician, notes: $notes, latitude: $latitude, longitude: $longitude, version: $version, scheduledDate: $scheduledDate, isSynced: $isSynced, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WorkOrderEntityCopyWith<$Res> implements $WorkOrderEntityCopyWith<$Res> {
  factory _$WorkOrderEntityCopyWith(_WorkOrderEntity value, $Res Function(_WorkOrderEntity) _then) = __$WorkOrderEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, String status, String priority, String sector, String? equipmentId, String assignedTechnician, String notes, double latitude, double longitude, int version, DateTime scheduledDate, bool isSynced, DateTime updatedAt
});




}
/// @nodoc
class __$WorkOrderEntityCopyWithImpl<$Res>
    implements _$WorkOrderEntityCopyWith<$Res> {
  __$WorkOrderEntityCopyWithImpl(this._self, this._then);

  final _WorkOrderEntity _self;
  final $Res Function(_WorkOrderEntity) _then;

/// Create a copy of WorkOrderEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? status = null,Object? priority = null,Object? sector = null,Object? equipmentId = freezed,Object? assignedTechnician = null,Object? notes = null,Object? latitude = null,Object? longitude = null,Object? version = null,Object? scheduledDate = null,Object? isSynced = null,Object? updatedAt = null,}) {
  return _then(_WorkOrderEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as String,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,assignedTechnician: null == assignedTechnician ? _self.assignedTechnician : assignedTechnician // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime,isSynced: null == isSynced ? _self.isSynced : isSynced // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WorkOrderTaskEntity {

 String get id; String get workOrderId; int get sortOrder; String get title; bool get isCompleted; String? get completedBy; DateTime? get completedAt;
/// Create a copy of WorkOrderTaskEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkOrderTaskEntityCopyWith<WorkOrderTaskEntity> get copyWith => _$WorkOrderTaskEntityCopyWithImpl<WorkOrderTaskEntity>(this as WorkOrderTaskEntity, _$identity);

  /// Serializes this WorkOrderTaskEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkOrderTaskEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkOrderTaskEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.completedBy, _this.completedBy) || other.completedBy == _this.completedBy)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkOrderTaskEntity;
  return Object.hash(runtimeType,_this.id,_this.workOrderId,_this.sortOrder,_this.title,_this.isCompleted,_this.completedBy,_this.completedAt);
}

@override
String toString() {
  final _this = this as WorkOrderTaskEntity;
  return 'WorkOrderTaskEntity(id: ${_this.id}, workOrderId: ${_this.workOrderId}, sortOrder: ${_this.sortOrder}, title: ${_this.title}, isCompleted: ${_this.isCompleted}, completedBy: ${_this.completedBy}, completedAt: ${_this.completedAt})';
}


}

/// @nodoc
abstract mixin class $WorkOrderTaskEntityCopyWith<$Res>  {
  factory $WorkOrderTaskEntityCopyWith(WorkOrderTaskEntity value, $Res Function(WorkOrderTaskEntity) _then) = _$WorkOrderTaskEntityCopyWithImpl;
@useResult
$Res call({
 String id, String workOrderId, int sortOrder, String title, bool isCompleted, String? completedBy, DateTime? completedAt
});




}
/// @nodoc
class _$WorkOrderTaskEntityCopyWithImpl<$Res>
    implements $WorkOrderTaskEntityCopyWith<$Res> {
  _$WorkOrderTaskEntityCopyWithImpl(this._self, this._then);

  final WorkOrderTaskEntity _self;
  final $Res Function(WorkOrderTaskEntity) _then;

/// Create a copy of WorkOrderTaskEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workOrderId = null,Object? sortOrder = null,Object? title = null,Object? isCompleted = null,Object? completedBy = freezed,Object? completedAt = freezed,}) {
  return _then(WorkOrderTaskEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedBy: freezed == completedBy ? _self.completedBy : completedBy // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkOrderTaskEntity].
extension WorkOrderTaskEntityPatterns on WorkOrderTaskEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkOrderTaskEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkOrderTaskEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkOrderTaskEntity value)  $default,){
final _that = this;
switch (_that) {
case _WorkOrderTaskEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkOrderTaskEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WorkOrderTaskEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String workOrderId,  int sortOrder,  String title,  bool isCompleted,  String? completedBy,  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkOrderTaskEntity() when $default != null:
return $default(_that.id,_that.workOrderId,_that.sortOrder,_that.title,_that.isCompleted,_that.completedBy,_that.completedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String workOrderId,  int sortOrder,  String title,  bool isCompleted,  String? completedBy,  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _WorkOrderTaskEntity():
return $default(_that.id,_that.workOrderId,_that.sortOrder,_that.title,_that.isCompleted,_that.completedBy,_that.completedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String workOrderId,  int sortOrder,  String title,  bool isCompleted,  String? completedBy,  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkOrderTaskEntity() when $default != null:
return $default(_that.id,_that.workOrderId,_that.sortOrder,_that.title,_that.isCompleted,_that.completedBy,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkOrderTaskEntity implements WorkOrderTaskEntity {
  const _WorkOrderTaskEntity({required this.id, required this.workOrderId, required this.sortOrder, required this.title, required this.isCompleted, this.completedBy, this.completedAt});
  factory _WorkOrderTaskEntity.fromJson(Map<String, dynamic> json) => _$WorkOrderTaskEntityFromJson(json);

@override final  String id;
@override final  String workOrderId;
@override final  int sortOrder;
@override final  String title;
@override final  bool isCompleted;
@override final  String? completedBy;
@override final  DateTime? completedAt;

/// Create a copy of WorkOrderTaskEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkOrderTaskEntityCopyWith<_WorkOrderTaskEntity> get copyWith => __$WorkOrderTaskEntityCopyWithImpl<_WorkOrderTaskEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkOrderTaskEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkOrderTaskEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.title, title) || other.title == title)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.completedBy, completedBy) || other.completedBy == completedBy)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,workOrderId,sortOrder,title,isCompleted,completedBy,completedAt);
}

@override
String toString() {
    return 'WorkOrderTaskEntity(id: $id, workOrderId: $workOrderId, sortOrder: $sortOrder, title: $title, isCompleted: $isCompleted, completedBy: $completedBy, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$WorkOrderTaskEntityCopyWith<$Res> implements $WorkOrderTaskEntityCopyWith<$Res> {
  factory _$WorkOrderTaskEntityCopyWith(_WorkOrderTaskEntity value, $Res Function(_WorkOrderTaskEntity) _then) = __$WorkOrderTaskEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String workOrderId, int sortOrder, String title, bool isCompleted, String? completedBy, DateTime? completedAt
});




}
/// @nodoc
class __$WorkOrderTaskEntityCopyWithImpl<$Res>
    implements _$WorkOrderTaskEntityCopyWith<$Res> {
  __$WorkOrderTaskEntityCopyWithImpl(this._self, this._then);

  final _WorkOrderTaskEntity _self;
  final $Res Function(_WorkOrderTaskEntity) _then;

/// Create a copy of WorkOrderTaskEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workOrderId = null,Object? sortOrder = null,Object? title = null,Object? isCompleted = null,Object? completedBy = freezed,Object? completedAt = freezed,}) {
  return _then(_WorkOrderTaskEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedBy: freezed == completedBy ? _self.completedBy : completedBy // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$EquipmentAssetEntity {

 String get id; String get assetName; String get beaconUuid; String get barcodeValue; String get sector; double get latitude; double get longitude; bool get isVerified; DateTime? get lastVerifiedAt;
/// Create a copy of EquipmentAssetEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentAssetEntityCopyWith<EquipmentAssetEntity> get copyWith => _$EquipmentAssetEntityCopyWithImpl<EquipmentAssetEntity>(this as EquipmentAssetEntity, _$identity);

  /// Serializes this EquipmentAssetEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EquipmentAssetEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentAssetEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.assetName, _this.assetName) || other.assetName == _this.assetName)&&(identical(other.beaconUuid, _this.beaconUuid) || other.beaconUuid == _this.beaconUuid)&&(identical(other.barcodeValue, _this.barcodeValue) || other.barcodeValue == _this.barcodeValue)&&(identical(other.sector, _this.sector) || other.sector == _this.sector)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.lastVerifiedAt, _this.lastVerifiedAt) || other.lastVerifiedAt == _this.lastVerifiedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EquipmentAssetEntity;
  return Object.hash(runtimeType,_this.id,_this.assetName,_this.beaconUuid,_this.barcodeValue,_this.sector,_this.latitude,_this.longitude,_this.isVerified,_this.lastVerifiedAt);
}

@override
String toString() {
  final _this = this as EquipmentAssetEntity;
  return 'EquipmentAssetEntity(id: ${_this.id}, assetName: ${_this.assetName}, beaconUuid: ${_this.beaconUuid}, barcodeValue: ${_this.barcodeValue}, sector: ${_this.sector}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, isVerified: ${_this.isVerified}, lastVerifiedAt: ${_this.lastVerifiedAt})';
}


}

/// @nodoc
abstract mixin class $EquipmentAssetEntityCopyWith<$Res>  {
  factory $EquipmentAssetEntityCopyWith(EquipmentAssetEntity value, $Res Function(EquipmentAssetEntity) _then) = _$EquipmentAssetEntityCopyWithImpl;
@useResult
$Res call({
 String id, String assetName, String beaconUuid, String barcodeValue, String sector, double latitude, double longitude, bool isVerified, DateTime? lastVerifiedAt
});




}
/// @nodoc
class _$EquipmentAssetEntityCopyWithImpl<$Res>
    implements $EquipmentAssetEntityCopyWith<$Res> {
  _$EquipmentAssetEntityCopyWithImpl(this._self, this._then);

  final EquipmentAssetEntity _self;
  final $Res Function(EquipmentAssetEntity) _then;

/// Create a copy of EquipmentAssetEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assetName = null,Object? beaconUuid = null,Object? barcodeValue = null,Object? sector = null,Object? latitude = null,Object? longitude = null,Object? isVerified = null,Object? lastVerifiedAt = freezed,}) {
  return _then(EquipmentAssetEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetName: null == assetName ? _self.assetName : assetName // ignore: cast_nullable_to_non_nullable
as String,beaconUuid: null == beaconUuid ? _self.beaconUuid : beaconUuid // ignore: cast_nullable_to_non_nullable
as String,barcodeValue: null == barcodeValue ? _self.barcodeValue : barcodeValue // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,lastVerifiedAt: freezed == lastVerifiedAt ? _self.lastVerifiedAt : lastVerifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentAssetEntity].
extension EquipmentAssetEntityPatterns on EquipmentAssetEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentAssetEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentAssetEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentAssetEntity value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentAssetEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentAssetEntity value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentAssetEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String assetName,  String beaconUuid,  String barcodeValue,  String sector,  double latitude,  double longitude,  bool isVerified,  DateTime? lastVerifiedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentAssetEntity() when $default != null:
return $default(_that.id,_that.assetName,_that.beaconUuid,_that.barcodeValue,_that.sector,_that.latitude,_that.longitude,_that.isVerified,_that.lastVerifiedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String assetName,  String beaconUuid,  String barcodeValue,  String sector,  double latitude,  double longitude,  bool isVerified,  DateTime? lastVerifiedAt)  $default,) {final _that = this;
switch (_that) {
case _EquipmentAssetEntity():
return $default(_that.id,_that.assetName,_that.beaconUuid,_that.barcodeValue,_that.sector,_that.latitude,_that.longitude,_that.isVerified,_that.lastVerifiedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String assetName,  String beaconUuid,  String barcodeValue,  String sector,  double latitude,  double longitude,  bool isVerified,  DateTime? lastVerifiedAt)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentAssetEntity() when $default != null:
return $default(_that.id,_that.assetName,_that.beaconUuid,_that.barcodeValue,_that.sector,_that.latitude,_that.longitude,_that.isVerified,_that.lastVerifiedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentAssetEntity implements EquipmentAssetEntity {
  const _EquipmentAssetEntity({required this.id, required this.assetName, required this.beaconUuid, required this.barcodeValue, required this.sector, required this.latitude, required this.longitude, required this.isVerified, this.lastVerifiedAt});
  factory _EquipmentAssetEntity.fromJson(Map<String, dynamic> json) => _$EquipmentAssetEntityFromJson(json);

@override final  String id;
@override final  String assetName;
@override final  String beaconUuid;
@override final  String barcodeValue;
@override final  String sector;
@override final  double latitude;
@override final  double longitude;
@override final  bool isVerified;
@override final  DateTime? lastVerifiedAt;

/// Create a copy of EquipmentAssetEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentAssetEntityCopyWith<_EquipmentAssetEntity> get copyWith => __$EquipmentAssetEntityCopyWithImpl<_EquipmentAssetEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentAssetEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentAssetEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.assetName, assetName) || other.assetName == assetName)&&(identical(other.beaconUuid, beaconUuid) || other.beaconUuid == beaconUuid)&&(identical(other.barcodeValue, barcodeValue) || other.barcodeValue == barcodeValue)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.lastVerifiedAt, lastVerifiedAt) || other.lastVerifiedAt == lastVerifiedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,assetName,beaconUuid,barcodeValue,sector,latitude,longitude,isVerified,lastVerifiedAt);
}

@override
String toString() {
    return 'EquipmentAssetEntity(id: $id, assetName: $assetName, beaconUuid: $beaconUuid, barcodeValue: $barcodeValue, sector: $sector, latitude: $latitude, longitude: $longitude, isVerified: $isVerified, lastVerifiedAt: $lastVerifiedAt)';
}


}

/// @nodoc
abstract mixin class _$EquipmentAssetEntityCopyWith<$Res> implements $EquipmentAssetEntityCopyWith<$Res> {
  factory _$EquipmentAssetEntityCopyWith(_EquipmentAssetEntity value, $Res Function(_EquipmentAssetEntity) _then) = __$EquipmentAssetEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String assetName, String beaconUuid, String barcodeValue, String sector, double latitude, double longitude, bool isVerified, DateTime? lastVerifiedAt
});




}
/// @nodoc
class __$EquipmentAssetEntityCopyWithImpl<$Res>
    implements _$EquipmentAssetEntityCopyWith<$Res> {
  __$EquipmentAssetEntityCopyWithImpl(this._self, this._then);

  final _EquipmentAssetEntity _self;
  final $Res Function(_EquipmentAssetEntity) _then;

/// Create a copy of EquipmentAssetEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assetName = null,Object? beaconUuid = null,Object? barcodeValue = null,Object? sector = null,Object? latitude = null,Object? longitude = null,Object? isVerified = null,Object? lastVerifiedAt = freezed,}) {
  return _then(_EquipmentAssetEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetName: null == assetName ? _self.assetName : assetName // ignore: cast_nullable_to_non_nullable
as String,beaconUuid: null == beaconUuid ? _self.beaconUuid : beaconUuid // ignore: cast_nullable_to_non_nullable
as String,barcodeValue: null == barcodeValue ? _self.barcodeValue : barcodeValue // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,lastVerifiedAt: freezed == lastVerifiedAt ? _self.lastVerifiedAt : lastVerifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$EvidenceEntity {

 String get id; String get workOrderId; String get kind; String get label; String get filePath; String get metadataJson; int get durationSeconds; int get byteSize; DateTime get createdAt;
/// Create a copy of EvidenceEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvidenceEntityCopyWith<EvidenceEntity> get copyWith => _$EvidenceEntityCopyWithImpl<EvidenceEntity>(this as EvidenceEntity, _$identity);

  /// Serializes this EvidenceEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvidenceEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvidenceEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.metadataJson, _this.metadataJson) || other.metadataJson == _this.metadataJson)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.byteSize, _this.byteSize) || other.byteSize == _this.byteSize)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvidenceEntity;
  return Object.hash(runtimeType,_this.id,_this.workOrderId,_this.kind,_this.label,_this.filePath,_this.metadataJson,_this.durationSeconds,_this.byteSize,_this.createdAt);
}

@override
String toString() {
  final _this = this as EvidenceEntity;
  return 'EvidenceEntity(id: ${_this.id}, workOrderId: ${_this.workOrderId}, kind: ${_this.kind}, label: ${_this.label}, filePath: ${_this.filePath}, metadataJson: ${_this.metadataJson}, durationSeconds: ${_this.durationSeconds}, byteSize: ${_this.byteSize}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $EvidenceEntityCopyWith<$Res>  {
  factory $EvidenceEntityCopyWith(EvidenceEntity value, $Res Function(EvidenceEntity) _then) = _$EvidenceEntityCopyWithImpl;
@useResult
$Res call({
 String id, String workOrderId, String kind, String label, String filePath, String metadataJson, int durationSeconds, int byteSize, DateTime createdAt
});




}
/// @nodoc
class _$EvidenceEntityCopyWithImpl<$Res>
    implements $EvidenceEntityCopyWith<$Res> {
  _$EvidenceEntityCopyWithImpl(this._self, this._then);

  final EvidenceEntity _self;
  final $Res Function(EvidenceEntity) _then;

/// Create a copy of EvidenceEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workOrderId = null,Object? kind = null,Object? label = null,Object? filePath = null,Object? metadataJson = null,Object? durationSeconds = null,Object? byteSize = null,Object? createdAt = null,}) {
  return _then(EvidenceEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,metadataJson: null == metadataJson ? _self.metadataJson : metadataJson // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [EvidenceEntity].
extension EvidenceEntityPatterns on EvidenceEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvidenceEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvidenceEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvidenceEntity value)  $default,){
final _that = this;
switch (_that) {
case _EvidenceEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvidenceEntity value)?  $default,){
final _that = this;
switch (_that) {
case _EvidenceEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String workOrderId,  String kind,  String label,  String filePath,  String metadataJson,  int durationSeconds,  int byteSize,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvidenceEntity() when $default != null:
return $default(_that.id,_that.workOrderId,_that.kind,_that.label,_that.filePath,_that.metadataJson,_that.durationSeconds,_that.byteSize,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String workOrderId,  String kind,  String label,  String filePath,  String metadataJson,  int durationSeconds,  int byteSize,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _EvidenceEntity():
return $default(_that.id,_that.workOrderId,_that.kind,_that.label,_that.filePath,_that.metadataJson,_that.durationSeconds,_that.byteSize,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String workOrderId,  String kind,  String label,  String filePath,  String metadataJson,  int durationSeconds,  int byteSize,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _EvidenceEntity() when $default != null:
return $default(_that.id,_that.workOrderId,_that.kind,_that.label,_that.filePath,_that.metadataJson,_that.durationSeconds,_that.byteSize,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvidenceEntity implements EvidenceEntity {
  const _EvidenceEntity({required this.id, required this.workOrderId, required this.kind, required this.label, required this.filePath, required this.metadataJson, required this.durationSeconds, required this.byteSize, required this.createdAt});
  factory _EvidenceEntity.fromJson(Map<String, dynamic> json) => _$EvidenceEntityFromJson(json);

@override final  String id;
@override final  String workOrderId;
@override final  String kind;
@override final  String label;
@override final  String filePath;
@override final  String metadataJson;
@override final  int durationSeconds;
@override final  int byteSize;
@override final  DateTime createdAt;

/// Create a copy of EvidenceEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvidenceEntityCopyWith<_EvidenceEntity> get copyWith => __$EvidenceEntityCopyWithImpl<_EvidenceEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvidenceEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvidenceEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.label, label) || other.label == label)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.metadataJson, metadataJson) || other.metadataJson == metadataJson)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,workOrderId,kind,label,filePath,metadataJson,durationSeconds,byteSize,createdAt);
}

@override
String toString() {
    return 'EvidenceEntity(id: $id, workOrderId: $workOrderId, kind: $kind, label: $label, filePath: $filePath, metadataJson: $metadataJson, durationSeconds: $durationSeconds, byteSize: $byteSize, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$EvidenceEntityCopyWith<$Res> implements $EvidenceEntityCopyWith<$Res> {
  factory _$EvidenceEntityCopyWith(_EvidenceEntity value, $Res Function(_EvidenceEntity) _then) = __$EvidenceEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String workOrderId, String kind, String label, String filePath, String metadataJson, int durationSeconds, int byteSize, DateTime createdAt
});




}
/// @nodoc
class __$EvidenceEntityCopyWithImpl<$Res>
    implements _$EvidenceEntityCopyWith<$Res> {
  __$EvidenceEntityCopyWithImpl(this._self, this._then);

  final _EvidenceEntity _self;
  final $Res Function(_EvidenceEntity) _then;

/// Create a copy of EvidenceEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workOrderId = null,Object? kind = null,Object? label = null,Object? filePath = null,Object? metadataJson = null,Object? durationSeconds = null,Object? byteSize = null,Object? createdAt = null,}) {
  return _then(_EvidenceEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,metadataJson: null == metadataJson ? _self.metadataJson : metadataJson // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WorkOrderFilterState {

 String get searchQuery; String? get priorityFilter; String? get statusFilter; int get pageSize;
/// Create a copy of WorkOrderFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkOrderFilterStateCopyWith<WorkOrderFilterState> get copyWith => _$WorkOrderFilterStateCopyWithImpl<WorkOrderFilterState>(this as WorkOrderFilterState, _$identity);

  /// Serializes this WorkOrderFilterState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkOrderFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkOrderFilterState&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.priorityFilter, _this.priorityFilter) || other.priorityFilter == _this.priorityFilter)&&(identical(other.statusFilter, _this.statusFilter) || other.statusFilter == _this.statusFilter)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkOrderFilterState;
  return Object.hash(runtimeType,_this.searchQuery,_this.priorityFilter,_this.statusFilter,_this.pageSize);
}

@override
String toString() {
  final _this = this as WorkOrderFilterState;
  return 'WorkOrderFilterState(searchQuery: ${_this.searchQuery}, priorityFilter: ${_this.priorityFilter}, statusFilter: ${_this.statusFilter}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $WorkOrderFilterStateCopyWith<$Res>  {
  factory $WorkOrderFilterStateCopyWith(WorkOrderFilterState value, $Res Function(WorkOrderFilterState) _then) = _$WorkOrderFilterStateCopyWithImpl;
@useResult
$Res call({
 String searchQuery, String? priorityFilter, String? statusFilter, int pageSize
});




}
/// @nodoc
class _$WorkOrderFilterStateCopyWithImpl<$Res>
    implements $WorkOrderFilterStateCopyWith<$Res> {
  _$WorkOrderFilterStateCopyWithImpl(this._self, this._then);

  final WorkOrderFilterState _self;
  final $Res Function(WorkOrderFilterState) _then;

/// Create a copy of WorkOrderFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? searchQuery = null,Object? priorityFilter = freezed,Object? statusFilter = freezed,Object? pageSize = null,}) {
  return _then(WorkOrderFilterState(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,priorityFilter: freezed == priorityFilter ? _self.priorityFilter : priorityFilter // ignore: cast_nullable_to_non_nullable
as String?,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as String?,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkOrderFilterState].
extension WorkOrderFilterStatePatterns on WorkOrderFilterState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkOrderFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkOrderFilterState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkOrderFilterState value)  $default,){
final _that = this;
switch (_that) {
case _WorkOrderFilterState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkOrderFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkOrderFilterState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String searchQuery,  String? priorityFilter,  String? statusFilter,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkOrderFilterState() when $default != null:
return $default(_that.searchQuery,_that.priorityFilter,_that.statusFilter,_that.pageSize);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String searchQuery,  String? priorityFilter,  String? statusFilter,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _WorkOrderFilterState():
return $default(_that.searchQuery,_that.priorityFilter,_that.statusFilter,_that.pageSize);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String searchQuery,  String? priorityFilter,  String? statusFilter,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _WorkOrderFilterState() when $default != null:
return $default(_that.searchQuery,_that.priorityFilter,_that.statusFilter,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkOrderFilterState implements WorkOrderFilterState {
  const _WorkOrderFilterState({this.searchQuery = '', this.priorityFilter, this.statusFilter, this.pageSize = 100});
  factory _WorkOrderFilterState.fromJson(Map<String, dynamic> json) => _$WorkOrderFilterStateFromJson(json);

@override@JsonKey() final  String searchQuery;
@override final  String? priorityFilter;
@override final  String? statusFilter;
@override@JsonKey() final  int pageSize;

/// Create a copy of WorkOrderFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkOrderFilterStateCopyWith<_WorkOrderFilterState> get copyWith => __$WorkOrderFilterStateCopyWithImpl<_WorkOrderFilterState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkOrderFilterStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkOrderFilterState&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.priorityFilter, priorityFilter) || other.priorityFilter == priorityFilter)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,searchQuery,priorityFilter,statusFilter,pageSize);
}

@override
String toString() {
    return 'WorkOrderFilterState(searchQuery: $searchQuery, priorityFilter: $priorityFilter, statusFilter: $statusFilter, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$WorkOrderFilterStateCopyWith<$Res> implements $WorkOrderFilterStateCopyWith<$Res> {
  factory _$WorkOrderFilterStateCopyWith(_WorkOrderFilterState value, $Res Function(_WorkOrderFilterState) _then) = __$WorkOrderFilterStateCopyWithImpl;
@override @useResult
$Res call({
 String searchQuery, String? priorityFilter, String? statusFilter, int pageSize
});




}
/// @nodoc
class __$WorkOrderFilterStateCopyWithImpl<$Res>
    implements _$WorkOrderFilterStateCopyWith<$Res> {
  __$WorkOrderFilterStateCopyWithImpl(this._self, this._then);

  final _WorkOrderFilterState _self;
  final $Res Function(_WorkOrderFilterState) _then;

/// Create a copy of WorkOrderFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? searchQuery = null,Object? priorityFilter = freezed,Object? statusFilter = freezed,Object? pageSize = null,}) {
  return _then(_WorkOrderFilterState(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,priorityFilter: freezed == priorityFilter ? _self.priorityFilter : priorityFilter // ignore: cast_nullable_to_non_nullable
as String?,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as String?,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
