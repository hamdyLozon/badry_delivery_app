// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_code_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerificationCodeBodyRequest _$VerificationCodeBodyRequestFromJson(
        Map<String, dynamic> json) =>
    VerificationCodeBodyRequest(
      code: (json['code'] as num).toInt(),
    );

Map<String, dynamic> _$VerificationCodeBodyRequestToJson(
        VerificationCodeBodyRequest instance) =>
    <String, dynamic>{
      'code': instance.code,
    };
