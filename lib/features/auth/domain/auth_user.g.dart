// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthUser _$AuthUserFromJson(Map<String, dynamic> json) => _AuthUser(
  technicianId: json['technicianId'] as String,
  displayName: json['displayName'] as String,
  role: json['role'] as String,
  activeSector: json['activeSector'] as String,
  badgeCode: json['badgeCode'] as String,
);

Map<String, dynamic> _$AuthUserToJson(_AuthUser instance) => <String, dynamic>{
  'technicianId': instance.technicianId,
  'displayName': instance.displayName,
  'role': instance.role,
  'activeSector': instance.activeSector,
  'badgeCode': instance.badgeCode,
};
