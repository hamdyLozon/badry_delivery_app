// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterBodyRequest _$RegisterBodyRequestFromJson(Map<String, dynamic> json) =>
    RegisterBodyRequest(
      fcmToken: json['fcm_token'] as String,
      roleId: (json['role_id'] as num).toInt(),
      gender: json['gender'] as String,
      name: json['name'] as String,
      noMobile: json['no_mobile'] as String,
      email: json['email'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
    );

Map<String, dynamic> _$RegisterBodyRequestToJson(
        RegisterBodyRequest instance) =>
    <String, dynamic>{
      'role_id': instance.roleId,
      'gender': instance.gender,
      'name': instance.name,
      'no_mobile': instance.noMobile,
      'email': instance.email,
      'city': instance.city,
      'region': instance.region,
      'fcm_token': instance.fcmToken,
    };
