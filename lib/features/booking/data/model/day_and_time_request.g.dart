// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_and_time_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DayAndTimeRequest _$DayAndTimeRequestFromJson(Map<String, dynamic> json) =>
    DayAndTimeRequest(
      clientId: (json['client_id'] as num).toInt(),
      trainerId: (json['trainer_id'] as num).toInt(),
      daysAndTimeDataList: (json['schedules'] as List<dynamic>)
          .map((e) => DayAndTimeDataRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DayAndTimeRequestToJson(DayAndTimeRequest instance) =>
    <String, dynamic>{
      'client_id': instance.clientId,
      'trainer_id': instance.trainerId,
      'schedules': instance.daysAndTimeDataList,
    };

DayAndTimeDataRequest _$DayAndTimeDataRequestFromJson(
        Map<String, dynamic> json) =>
    DayAndTimeDataRequest(
      dayId: (json['day_id'] as num).toInt(),
      timeId: (json['daily_schedule_id'] as num).toInt(),
    );

Map<String, dynamic> _$DayAndTimeDataRequestToJson(
        DayAndTimeDataRequest instance) =>
    <String, dynamic>{
      'day_id': instance.dayId,
      'daily_schedule_id': instance.timeId,
    };
