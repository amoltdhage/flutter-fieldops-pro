// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncMutationEntity {

 int get id; String get entityId; String get entityType; String get mutationType; String get payloadJson; String get baseSnapshotJson; int get baseVersion; String get checksum; int get retryCount; String? get lastError; DateTime get createdAt;
/// Create a copy of SyncMutationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncMutationEntityCopyWith<SyncMutationEntity> get copyWith => _$SyncMutationEntityCopyWithImpl<SyncMutationEntity>(this as SyncMutationEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncMutationEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncMutationEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.mutationType, _this.mutationType) || other.mutationType == _this.mutationType)&&(identical(other.payloadJson, _this.payloadJson) || other.payloadJson == _this.payloadJson)&&(identical(other.baseSnapshotJson, _this.baseSnapshotJson) || other.baseSnapshotJson == _this.baseSnapshotJson)&&(identical(other.baseVersion, _this.baseVersion) || other.baseVersion == _this.baseVersion)&&(identical(other.checksum, _this.checksum) || other.checksum == _this.checksum)&&(identical(other.retryCount, _this.retryCount) || other.retryCount == _this.retryCount)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as SyncMutationEntity;
  return Object.hash(runtimeType,_this.id,_this.entityId,_this.entityType,_this.mutationType,_this.payloadJson,_this.baseSnapshotJson,_this.baseVersion,_this.checksum,_this.retryCount,_this.lastError,_this.createdAt);
}

@override
String toString() {
  final _this = this as SyncMutationEntity;
  return 'SyncMutationEntity(id: ${_this.id}, entityId: ${_this.entityId}, entityType: ${_this.entityType}, mutationType: ${_this.mutationType}, payloadJson: ${_this.payloadJson}, baseSnapshotJson: ${_this.baseSnapshotJson}, baseVersion: ${_this.baseVersion}, checksum: ${_this.checksum}, retryCount: ${_this.retryCount}, lastError: ${_this.lastError}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $SyncMutationEntityCopyWith<$Res>  {
  factory $SyncMutationEntityCopyWith(SyncMutationEntity value, $Res Function(SyncMutationEntity) _then) = _$SyncMutationEntityCopyWithImpl;
@useResult
$Res call({
 int id, String entityId, String entityType, String mutationType, String payloadJson, String baseSnapshotJson, int baseVersion, String checksum, int retryCount, String? lastError, DateTime createdAt
});




}
/// @nodoc
class _$SyncMutationEntityCopyWithImpl<$Res>
    implements $SyncMutationEntityCopyWith<$Res> {
  _$SyncMutationEntityCopyWithImpl(this._self, this._then);

  final SyncMutationEntity _self;
  final $Res Function(SyncMutationEntity) _then;

/// Create a copy of SyncMutationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entityId = null,Object? entityType = null,Object? mutationType = null,Object? payloadJson = null,Object? baseSnapshotJson = null,Object? baseVersion = null,Object? checksum = null,Object? retryCount = null,Object? lastError = freezed,Object? createdAt = null,}) {
  return _then(SyncMutationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,mutationType: null == mutationType ? _self.mutationType : mutationType // ignore: cast_nullable_to_non_nullable
as String,payloadJson: null == payloadJson ? _self.payloadJson : payloadJson // ignore: cast_nullable_to_non_nullable
as String,baseSnapshotJson: null == baseSnapshotJson ? _self.baseSnapshotJson : baseSnapshotJson // ignore: cast_nullable_to_non_nullable
as String,baseVersion: null == baseVersion ? _self.baseVersion : baseVersion // ignore: cast_nullable_to_non_nullable
as int,checksum: null == checksum ? _self.checksum : checksum // ignore: cast_nullable_to_non_nullable
as String,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncMutationEntity].
extension SyncMutationEntityPatterns on SyncMutationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncMutationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncMutationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncMutationEntity value)  $default,){
final _that = this;
switch (_that) {
case _SyncMutationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncMutationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SyncMutationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String entityId,  String entityType,  String mutationType,  String payloadJson,  String baseSnapshotJson,  int baseVersion,  String checksum,  int retryCount,  String? lastError,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncMutationEntity() when $default != null:
return $default(_that.id,_that.entityId,_that.entityType,_that.mutationType,_that.payloadJson,_that.baseSnapshotJson,_that.baseVersion,_that.checksum,_that.retryCount,_that.lastError,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String entityId,  String entityType,  String mutationType,  String payloadJson,  String baseSnapshotJson,  int baseVersion,  String checksum,  int retryCount,  String? lastError,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SyncMutationEntity():
return $default(_that.id,_that.entityId,_that.entityType,_that.mutationType,_that.payloadJson,_that.baseSnapshotJson,_that.baseVersion,_that.checksum,_that.retryCount,_that.lastError,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String entityId,  String entityType,  String mutationType,  String payloadJson,  String baseSnapshotJson,  int baseVersion,  String checksum,  int retryCount,  String? lastError,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncMutationEntity() when $default != null:
return $default(_that.id,_that.entityId,_that.entityType,_that.mutationType,_that.payloadJson,_that.baseSnapshotJson,_that.baseVersion,_that.checksum,_that.retryCount,_that.lastError,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _SyncMutationEntity implements SyncMutationEntity {
  const _SyncMutationEntity({required this.id, required this.entityId, required this.entityType, required this.mutationType, required this.payloadJson, required this.baseSnapshotJson, required this.baseVersion, required this.checksum, required this.retryCount, this.lastError, required this.createdAt});
  

@override final  int id;
@override final  String entityId;
@override final  String entityType;
@override final  String mutationType;
@override final  String payloadJson;
@override final  String baseSnapshotJson;
@override final  int baseVersion;
@override final  String checksum;
@override final  int retryCount;
@override final  String? lastError;
@override final  DateTime createdAt;

/// Create a copy of SyncMutationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncMutationEntityCopyWith<_SyncMutationEntity> get copyWith => __$SyncMutationEntityCopyWithImpl<_SyncMutationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncMutationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.mutationType, mutationType) || other.mutationType == mutationType)&&(identical(other.payloadJson, payloadJson) || other.payloadJson == payloadJson)&&(identical(other.baseSnapshotJson, baseSnapshotJson) || other.baseSnapshotJson == baseSnapshotJson)&&(identical(other.baseVersion, baseVersion) || other.baseVersion == baseVersion)&&(identical(other.checksum, checksum) || other.checksum == checksum)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,entityId,entityType,mutationType,payloadJson,baseSnapshotJson,baseVersion,checksum,retryCount,lastError,createdAt);
}

@override
String toString() {
    return 'SyncMutationEntity(id: $id, entityId: $entityId, entityType: $entityType, mutationType: $mutationType, payloadJson: $payloadJson, baseSnapshotJson: $baseSnapshotJson, baseVersion: $baseVersion, checksum: $checksum, retryCount: $retryCount, lastError: $lastError, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SyncMutationEntityCopyWith<$Res> implements $SyncMutationEntityCopyWith<$Res> {
  factory _$SyncMutationEntityCopyWith(_SyncMutationEntity value, $Res Function(_SyncMutationEntity) _then) = __$SyncMutationEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String entityId, String entityType, String mutationType, String payloadJson, String baseSnapshotJson, int baseVersion, String checksum, int retryCount, String? lastError, DateTime createdAt
});




}
/// @nodoc
class __$SyncMutationEntityCopyWithImpl<$Res>
    implements _$SyncMutationEntityCopyWith<$Res> {
  __$SyncMutationEntityCopyWithImpl(this._self, this._then);

  final _SyncMutationEntity _self;
  final $Res Function(_SyncMutationEntity) _then;

/// Create a copy of SyncMutationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entityId = null,Object? entityType = null,Object? mutationType = null,Object? payloadJson = null,Object? baseSnapshotJson = null,Object? baseVersion = null,Object? checksum = null,Object? retryCount = null,Object? lastError = freezed,Object? createdAt = null,}) {
  return _then(_SyncMutationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,mutationType: null == mutationType ? _self.mutationType : mutationType // ignore: cast_nullable_to_non_nullable
as String,payloadJson: null == payloadJson ? _self.payloadJson : payloadJson // ignore: cast_nullable_to_non_nullable
as String,baseSnapshotJson: null == baseSnapshotJson ? _self.baseSnapshotJson : baseSnapshotJson // ignore: cast_nullable_to_non_nullable
as String,baseVersion: null == baseVersion ? _self.baseVersion : baseVersion // ignore: cast_nullable_to_non_nullable
as int,checksum: null == checksum ? _self.checksum : checksum // ignore: cast_nullable_to_non_nullable
as String,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ConflictLogEntity {

 int get id; String get entityId; String get strategy; String get localPayloadJson; String get remotePayloadJson; String get resolvedPayloadJson; String get divergedFieldsJson; DateTime get resolvedAt;
/// Create a copy of ConflictLogEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictLogEntityCopyWith<ConflictLogEntity> get copyWith => _$ConflictLogEntityCopyWithImpl<ConflictLogEntity>(this as ConflictLogEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConflictLogEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConflictLogEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.strategy, _this.strategy) || other.strategy == _this.strategy)&&(identical(other.localPayloadJson, _this.localPayloadJson) || other.localPayloadJson == _this.localPayloadJson)&&(identical(other.remotePayloadJson, _this.remotePayloadJson) || other.remotePayloadJson == _this.remotePayloadJson)&&(identical(other.resolvedPayloadJson, _this.resolvedPayloadJson) || other.resolvedPayloadJson == _this.resolvedPayloadJson)&&(identical(other.divergedFieldsJson, _this.divergedFieldsJson) || other.divergedFieldsJson == _this.divergedFieldsJson)&&(identical(other.resolvedAt, _this.resolvedAt) || other.resolvedAt == _this.resolvedAt));
}


@override
int get hashCode {
  final _this = this as ConflictLogEntity;
  return Object.hash(runtimeType,_this.id,_this.entityId,_this.strategy,_this.localPayloadJson,_this.remotePayloadJson,_this.resolvedPayloadJson,_this.divergedFieldsJson,_this.resolvedAt);
}

@override
String toString() {
  final _this = this as ConflictLogEntity;
  return 'ConflictLogEntity(id: ${_this.id}, entityId: ${_this.entityId}, strategy: ${_this.strategy}, localPayloadJson: ${_this.localPayloadJson}, remotePayloadJson: ${_this.remotePayloadJson}, resolvedPayloadJson: ${_this.resolvedPayloadJson}, divergedFieldsJson: ${_this.divergedFieldsJson}, resolvedAt: ${_this.resolvedAt})';
}


}

/// @nodoc
abstract mixin class $ConflictLogEntityCopyWith<$Res>  {
  factory $ConflictLogEntityCopyWith(ConflictLogEntity value, $Res Function(ConflictLogEntity) _then) = _$ConflictLogEntityCopyWithImpl;
@useResult
$Res call({
 int id, String entityId, String strategy, String localPayloadJson, String remotePayloadJson, String resolvedPayloadJson, String divergedFieldsJson, DateTime resolvedAt
});




}
/// @nodoc
class _$ConflictLogEntityCopyWithImpl<$Res>
    implements $ConflictLogEntityCopyWith<$Res> {
  _$ConflictLogEntityCopyWithImpl(this._self, this._then);

  final ConflictLogEntity _self;
  final $Res Function(ConflictLogEntity) _then;

/// Create a copy of ConflictLogEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entityId = null,Object? strategy = null,Object? localPayloadJson = null,Object? remotePayloadJson = null,Object? resolvedPayloadJson = null,Object? divergedFieldsJson = null,Object? resolvedAt = null,}) {
  return _then(ConflictLogEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,strategy: null == strategy ? _self.strategy : strategy // ignore: cast_nullable_to_non_nullable
as String,localPayloadJson: null == localPayloadJson ? _self.localPayloadJson : localPayloadJson // ignore: cast_nullable_to_non_nullable
as String,remotePayloadJson: null == remotePayloadJson ? _self.remotePayloadJson : remotePayloadJson // ignore: cast_nullable_to_non_nullable
as String,resolvedPayloadJson: null == resolvedPayloadJson ? _self.resolvedPayloadJson : resolvedPayloadJson // ignore: cast_nullable_to_non_nullable
as String,divergedFieldsJson: null == divergedFieldsJson ? _self.divergedFieldsJson : divergedFieldsJson // ignore: cast_nullable_to_non_nullable
as String,resolvedAt: null == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ConflictLogEntity].
extension ConflictLogEntityPatterns on ConflictLogEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConflictLogEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConflictLogEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConflictLogEntity value)  $default,){
final _that = this;
switch (_that) {
case _ConflictLogEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConflictLogEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ConflictLogEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String entityId,  String strategy,  String localPayloadJson,  String remotePayloadJson,  String resolvedPayloadJson,  String divergedFieldsJson,  DateTime resolvedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConflictLogEntity() when $default != null:
return $default(_that.id,_that.entityId,_that.strategy,_that.localPayloadJson,_that.remotePayloadJson,_that.resolvedPayloadJson,_that.divergedFieldsJson,_that.resolvedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String entityId,  String strategy,  String localPayloadJson,  String remotePayloadJson,  String resolvedPayloadJson,  String divergedFieldsJson,  DateTime resolvedAt)  $default,) {final _that = this;
switch (_that) {
case _ConflictLogEntity():
return $default(_that.id,_that.entityId,_that.strategy,_that.localPayloadJson,_that.remotePayloadJson,_that.resolvedPayloadJson,_that.divergedFieldsJson,_that.resolvedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String entityId,  String strategy,  String localPayloadJson,  String remotePayloadJson,  String resolvedPayloadJson,  String divergedFieldsJson,  DateTime resolvedAt)?  $default,) {final _that = this;
switch (_that) {
case _ConflictLogEntity() when $default != null:
return $default(_that.id,_that.entityId,_that.strategy,_that.localPayloadJson,_that.remotePayloadJson,_that.resolvedPayloadJson,_that.divergedFieldsJson,_that.resolvedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ConflictLogEntity implements ConflictLogEntity {
  const _ConflictLogEntity({required this.id, required this.entityId, required this.strategy, required this.localPayloadJson, required this.remotePayloadJson, required this.resolvedPayloadJson, required this.divergedFieldsJson, required this.resolvedAt});
  

@override final  int id;
@override final  String entityId;
@override final  String strategy;
@override final  String localPayloadJson;
@override final  String remotePayloadJson;
@override final  String resolvedPayloadJson;
@override final  String divergedFieldsJson;
@override final  DateTime resolvedAt;

/// Create a copy of ConflictLogEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConflictLogEntityCopyWith<_ConflictLogEntity> get copyWith => __$ConflictLogEntityCopyWithImpl<_ConflictLogEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConflictLogEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.strategy, strategy) || other.strategy == strategy)&&(identical(other.localPayloadJson, localPayloadJson) || other.localPayloadJson == localPayloadJson)&&(identical(other.remotePayloadJson, remotePayloadJson) || other.remotePayloadJson == remotePayloadJson)&&(identical(other.resolvedPayloadJson, resolvedPayloadJson) || other.resolvedPayloadJson == resolvedPayloadJson)&&(identical(other.divergedFieldsJson, divergedFieldsJson) || other.divergedFieldsJson == divergedFieldsJson)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,entityId,strategy,localPayloadJson,remotePayloadJson,resolvedPayloadJson,divergedFieldsJson,resolvedAt);
}

@override
String toString() {
    return 'ConflictLogEntity(id: $id, entityId: $entityId, strategy: $strategy, localPayloadJson: $localPayloadJson, remotePayloadJson: $remotePayloadJson, resolvedPayloadJson: $resolvedPayloadJson, divergedFieldsJson: $divergedFieldsJson, resolvedAt: $resolvedAt)';
}


}

/// @nodoc
abstract mixin class _$ConflictLogEntityCopyWith<$Res> implements $ConflictLogEntityCopyWith<$Res> {
  factory _$ConflictLogEntityCopyWith(_ConflictLogEntity value, $Res Function(_ConflictLogEntity) _then) = __$ConflictLogEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String entityId, String strategy, String localPayloadJson, String remotePayloadJson, String resolvedPayloadJson, String divergedFieldsJson, DateTime resolvedAt
});




}
/// @nodoc
class __$ConflictLogEntityCopyWithImpl<$Res>
    implements _$ConflictLogEntityCopyWith<$Res> {
  __$ConflictLogEntityCopyWithImpl(this._self, this._then);

  final _ConflictLogEntity _self;
  final $Res Function(_ConflictLogEntity) _then;

/// Create a copy of ConflictLogEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entityId = null,Object? strategy = null,Object? localPayloadJson = null,Object? remotePayloadJson = null,Object? resolvedPayloadJson = null,Object? divergedFieldsJson = null,Object? resolvedAt = null,}) {
  return _then(_ConflictLogEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,strategy: null == strategy ? _self.strategy : strategy // ignore: cast_nullable_to_non_nullable
as String,localPayloadJson: null == localPayloadJson ? _self.localPayloadJson : localPayloadJson // ignore: cast_nullable_to_non_nullable
as String,remotePayloadJson: null == remotePayloadJson ? _self.remotePayloadJson : remotePayloadJson // ignore: cast_nullable_to_non_nullable
as String,resolvedPayloadJson: null == resolvedPayloadJson ? _self.resolvedPayloadJson : resolvedPayloadJson // ignore: cast_nullable_to_non_nullable
as String,divergedFieldsJson: null == divergedFieldsJson ? _self.divergedFieldsJson : divergedFieldsJson // ignore: cast_nullable_to_non_nullable
as String,resolvedAt: null == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$SyncDashboardState {

 SyncPhase get phase; ConflictStrategy get strategy; int get lastSyncedCount; int get lastConflictsResolved; DateTime? get lastSyncAt; String? get lastMessage;
/// Create a copy of SyncDashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncDashboardStateCopyWith<SyncDashboardState> get copyWith => _$SyncDashboardStateCopyWithImpl<SyncDashboardState>(this as SyncDashboardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncDashboardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncDashboardState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.strategy, _this.strategy) || other.strategy == _this.strategy)&&(identical(other.lastSyncedCount, _this.lastSyncedCount) || other.lastSyncedCount == _this.lastSyncedCount)&&(identical(other.lastConflictsResolved, _this.lastConflictsResolved) || other.lastConflictsResolved == _this.lastConflictsResolved)&&(identical(other.lastSyncAt, _this.lastSyncAt) || other.lastSyncAt == _this.lastSyncAt)&&(identical(other.lastMessage, _this.lastMessage) || other.lastMessage == _this.lastMessage));
}


@override
int get hashCode {
  final _this = this as SyncDashboardState;
  return Object.hash(runtimeType,_this.phase,_this.strategy,_this.lastSyncedCount,_this.lastConflictsResolved,_this.lastSyncAt,_this.lastMessage);
}

@override
String toString() {
  final _this = this as SyncDashboardState;
  return 'SyncDashboardState(phase: ${_this.phase}, strategy: ${_this.strategy}, lastSyncedCount: ${_this.lastSyncedCount}, lastConflictsResolved: ${_this.lastConflictsResolved}, lastSyncAt: ${_this.lastSyncAt}, lastMessage: ${_this.lastMessage})';
}


}

/// @nodoc
abstract mixin class $SyncDashboardStateCopyWith<$Res>  {
  factory $SyncDashboardStateCopyWith(SyncDashboardState value, $Res Function(SyncDashboardState) _then) = _$SyncDashboardStateCopyWithImpl;
@useResult
$Res call({
 SyncPhase phase, ConflictStrategy strategy, int lastSyncedCount, int lastConflictsResolved, DateTime? lastSyncAt, String? lastMessage
});




}
/// @nodoc
class _$SyncDashboardStateCopyWithImpl<$Res>
    implements $SyncDashboardStateCopyWith<$Res> {
  _$SyncDashboardStateCopyWithImpl(this._self, this._then);

  final SyncDashboardState _self;
  final $Res Function(SyncDashboardState) _then;

/// Create a copy of SyncDashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? strategy = null,Object? lastSyncedCount = null,Object? lastConflictsResolved = null,Object? lastSyncAt = freezed,Object? lastMessage = freezed,}) {
  return _then(SyncDashboardState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as SyncPhase,strategy: null == strategy ? _self.strategy : strategy // ignore: cast_nullable_to_non_nullable
as ConflictStrategy,lastSyncedCount: null == lastSyncedCount ? _self.lastSyncedCount : lastSyncedCount // ignore: cast_nullable_to_non_nullable
as int,lastConflictsResolved: null == lastConflictsResolved ? _self.lastConflictsResolved : lastConflictsResolved // ignore: cast_nullable_to_non_nullable
as int,lastSyncAt: freezed == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncDashboardState].
extension SyncDashboardStatePatterns on SyncDashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncDashboardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncDashboardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncDashboardState value)  $default,){
final _that = this;
switch (_that) {
case _SyncDashboardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncDashboardState value)?  $default,){
final _that = this;
switch (_that) {
case _SyncDashboardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SyncPhase phase,  ConflictStrategy strategy,  int lastSyncedCount,  int lastConflictsResolved,  DateTime? lastSyncAt,  String? lastMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncDashboardState() when $default != null:
return $default(_that.phase,_that.strategy,_that.lastSyncedCount,_that.lastConflictsResolved,_that.lastSyncAt,_that.lastMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SyncPhase phase,  ConflictStrategy strategy,  int lastSyncedCount,  int lastConflictsResolved,  DateTime? lastSyncAt,  String? lastMessage)  $default,) {final _that = this;
switch (_that) {
case _SyncDashboardState():
return $default(_that.phase,_that.strategy,_that.lastSyncedCount,_that.lastConflictsResolved,_that.lastSyncAt,_that.lastMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SyncPhase phase,  ConflictStrategy strategy,  int lastSyncedCount,  int lastConflictsResolved,  DateTime? lastSyncAt,  String? lastMessage)?  $default,) {final _that = this;
switch (_that) {
case _SyncDashboardState() when $default != null:
return $default(_that.phase,_that.strategy,_that.lastSyncedCount,_that.lastConflictsResolved,_that.lastSyncAt,_that.lastMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SyncDashboardState implements SyncDashboardState {
  const _SyncDashboardState({this.phase = SyncPhase.idle, this.strategy = ConflictStrategy.operationalTransform, this.lastSyncedCount = 0, this.lastConflictsResolved = 0, this.lastSyncAt, this.lastMessage});
  

@override@JsonKey() final  SyncPhase phase;
@override@JsonKey() final  ConflictStrategy strategy;
@override@JsonKey() final  int lastSyncedCount;
@override@JsonKey() final  int lastConflictsResolved;
@override final  DateTime? lastSyncAt;
@override final  String? lastMessage;

/// Create a copy of SyncDashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncDashboardStateCopyWith<_SyncDashboardState> get copyWith => __$SyncDashboardStateCopyWithImpl<_SyncDashboardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncDashboardState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.strategy, strategy) || other.strategy == strategy)&&(identical(other.lastSyncedCount, lastSyncedCount) || other.lastSyncedCount == lastSyncedCount)&&(identical(other.lastConflictsResolved, lastConflictsResolved) || other.lastConflictsResolved == lastConflictsResolved)&&(identical(other.lastSyncAt, lastSyncAt) || other.lastSyncAt == lastSyncAt)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,strategy,lastSyncedCount,lastConflictsResolved,lastSyncAt,lastMessage);
}

@override
String toString() {
    return 'SyncDashboardState(phase: $phase, strategy: $strategy, lastSyncedCount: $lastSyncedCount, lastConflictsResolved: $lastConflictsResolved, lastSyncAt: $lastSyncAt, lastMessage: $lastMessage)';
}


}

/// @nodoc
abstract mixin class _$SyncDashboardStateCopyWith<$Res> implements $SyncDashboardStateCopyWith<$Res> {
  factory _$SyncDashboardStateCopyWith(_SyncDashboardState value, $Res Function(_SyncDashboardState) _then) = __$SyncDashboardStateCopyWithImpl;
@override @useResult
$Res call({
 SyncPhase phase, ConflictStrategy strategy, int lastSyncedCount, int lastConflictsResolved, DateTime? lastSyncAt, String? lastMessage
});




}
/// @nodoc
class __$SyncDashboardStateCopyWithImpl<$Res>
    implements _$SyncDashboardStateCopyWith<$Res> {
  __$SyncDashboardStateCopyWithImpl(this._self, this._then);

  final _SyncDashboardState _self;
  final $Res Function(_SyncDashboardState) _then;

/// Create a copy of SyncDashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? strategy = null,Object? lastSyncedCount = null,Object? lastConflictsResolved = null,Object? lastSyncAt = freezed,Object? lastMessage = freezed,}) {
  return _then(_SyncDashboardState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as SyncPhase,strategy: null == strategy ? _self.strategy : strategy // ignore: cast_nullable_to_non_nullable
as ConflictStrategy,lastSyncedCount: null == lastSyncedCount ? _self.lastSyncedCount : lastSyncedCount // ignore: cast_nullable_to_non_nullable
as int,lastConflictsResolved: null == lastConflictsResolved ? _self.lastConflictsResolved : lastConflictsResolved // ignore: cast_nullable_to_non_nullable
as int,lastSyncAt: freezed == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
