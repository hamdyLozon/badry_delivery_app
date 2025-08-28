// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInBodyRequest _$SignInBodyRequestFromJson(Map<String, dynamic> json) =>
    SignInBodyRequest(
      mobileNumber: json['no_mobile'] as String,
      fcmToken: json['fcm_token'] as String,
    );

Map<String, dynamic> _$SignInBodyRequestToJson(SignInBodyRequest instance) =>
    <String, dynamic>{
      'no_mobile': instance.mobileNumber,
      'fcm_token': instance.fcmToken,
    };
