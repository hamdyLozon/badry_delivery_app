// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_schedules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerSchedules _$TrainerSchedulesFromJson(Map<String, dynamic> json) =>
    TrainerSchedules(
      json['day'] == null
          ? null
          : ScheduleResponse.fromJson(json['day'] as Map<String, dynamic>),
      json['time'] == null
          ? null
          : ScheduleResponse.fromJson(json['time'] as Map<String, dynamic>),
      id: (json['id'] as num?)?.toInt(),
      trainerId: (json['trainer_id'] as num?)?.toInt(),
      dayId: (json['day_id'] as num?)?.toInt(),
      timeId: (json['time_id'] as num?)?.toInt(),
      problem: (json['problem'] as num?)?.toInt(),
      available: (json['available'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TrainerSchedulesToJson(TrainerSchedules instance) =>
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
