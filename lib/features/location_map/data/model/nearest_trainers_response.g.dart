// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nearest_trainers_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NearestTrainersResponse _$NearestTrainersResponseFromJson(
        Map<String, dynamic> json) =>
    NearestTrainersResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      trainerData: (json['data'] as List<dynamic>)
          .map((e) => TrainerResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NearestTrainersResponseToJson(
        NearestTrainersResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.trainerData,
    };

TrainerResponse _$TrainerResponseFromJson(Map<String, dynamic> json) =>
    TrainerResponse(
      (json['accepted'] as num?)?.toInt(),
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      image: json['image'] as String?,
      evaluation: (json['evaluation'] as num?)?.toInt(),
      noReservation: json['no_reservation'] as String?,
      careName: json['care_name'] as String?,
      priceHour: (json['price_hour'] as num?)?.toInt(),
      region: json['region'] as String?,
      experience: (json['experience'] as num?)?.toInt(),
      distance: json['distance'] as String?,
      estimatedTimeText: json['estimated_time_text'] as String?,
      estimatedTimeMinutes: (json['estimated_time_minutes'] as num?)?.toInt(),
      schedules: (json['schedules'] as List<dynamic>)
          .map((e) => ScheduleResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TrainerResponseToJson(TrainerResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'image': instance.image,
      'evaluation': instance.evaluation,
      'no_reservation': instance.noReservation,
      'care_name': instance.careName,
      'price_hour': instance.priceHour,
      'accepted': instance.accepted,
      'region': instance.region,
      'experience': instance.experience,
      'distance': instance.distance,
      'estimated_time_text': instance.estimatedTimeText,
      'estimated_time_minutes': instance.estimatedTimeMinutes,
      'schedules': instance.schedules,
    };
