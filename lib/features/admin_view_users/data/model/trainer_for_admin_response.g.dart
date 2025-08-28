// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_for_admin_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerForAdminResponse _$TrainerForAdminResponseFromJson(
        Map<String, dynamic> json) =>
    TrainerForAdminResponse(
      ststus: json['ststus'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => UserData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TrainerForAdminResponseToJson(
        TrainerForAdminResponse instance) =>
    <String, dynamic>{
      'ststus': instance.ststus,
      'message': instance.message,
      'data': instance.data,
    };
