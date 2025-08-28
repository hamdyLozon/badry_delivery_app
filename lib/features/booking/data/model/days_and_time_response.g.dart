// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'days_and_time_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DaysAndTimeResponse _$DaysAndTimeResponseFromJson(Map<String, dynamic> json) =>
    DaysAndTimeResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>)
          .map((e) => DaysAndTimeData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DaysAndTimeResponseToJson(
        DaysAndTimeResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DaysAndTimeData _$DaysAndTimeDataFromJson(Map<String, dynamic> json) =>
    DaysAndTimeData(
      id: (json['id'] as num).toInt(),
      day: json['name'] as String?,
      time: json['time'] as String?,
    );

Map<String, dynamic> _$DaysAndTimeDataToJson(DaysAndTimeData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'time': instance.time,
      'name': instance.day,
    };
