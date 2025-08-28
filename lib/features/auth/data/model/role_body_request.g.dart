// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoleBodyRequest _$RoleBodyRequestFromJson(Map<String, dynamic> json) =>
    RoleBodyRequest(
      fcmToken: json['fcm_token'] as String,
      roleId: (json['role_id'] as num).toInt(),
    );

Map<String, dynamic> _$RoleBodyRequestToJson(RoleBodyRequest instance) =>
    <String, dynamic>{
      'role_id': instance.roleId,
      'fcm_token': instance.fcmToken,
    };
