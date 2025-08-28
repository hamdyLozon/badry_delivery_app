// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_schedule_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerScheduleBodyRequest _$TrainerScheduleBodyRequestFromJson(
        Map<String, dynamic> json) =>
    TrainerScheduleBodyRequest(
      trainerId: (json['trainer_id'] as num).toInt(),
      daysAndTimeDataList: (json['schedules'] as List<dynamic>)
          .map((e) => DayAndTimeDataRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TrainerScheduleBodyRequestToJson(
        TrainerScheduleBodyRequest instance) =>
    <String, dynamic>{
      'trainer_id': instance.trainerId,
      'schedules': instance.daysAndTimeDataList,
    };
