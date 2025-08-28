// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_schedule_reponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerScheduleReponse _$TrainerScheduleReponseFromJson(
        Map<String, dynamic> json) =>
    TrainerScheduleReponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['response'] as List<dynamic>)
          .map((e) => TrainerSchedule.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TrainerScheduleReponseToJson(
        TrainerScheduleReponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'response': instance.data,
    };

TrainerSchedule _$TrainerScheduleFromJson(Map<String, dynamic> json) =>
    TrainerSchedule(
      id: (json['id'] as num).toInt(),
      trainerId: (json['trainer_id'] as num).toInt(),
      dayId: (json['day_id'] as num).toInt(),
      timeId: (json['time_id'] as num).toInt(),
      problem: (json['problem'] as num?)?.toInt(),
      available: (json['available'] as num?)?.toInt(),
      day: json['day'] == null
          ? null
          : DaysAndTimeData.fromJson(json['day'] as Map<String, dynamic>),
      time: json['time'] == null
          ? null
          : DaysAndTimeData.fromJson(json['time'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TrainerScheduleToJson(TrainerSchedule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trainer_id': instance.trainerId,
      'day_id': instance.dayId,
      'time_id': instance.timeId,
      'problem': instance.problem,
      'available': instance.available,
      'day': instance.day,
      'time': instance.time,
    };
