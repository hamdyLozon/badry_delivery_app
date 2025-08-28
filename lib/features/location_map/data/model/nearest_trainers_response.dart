import 'package:badry_flutter_app/features/booking/data/model/schedule_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'nearest_trainers_response.g.dart';

@JsonSerializable()
class NearestTrainersResponse {
  final bool? status;
  final String? message;
  @JsonKey(name: 'data')
  final List<TrainerResponse> trainerData;

  NearestTrainersResponse({
    required this.status,
    required this.message,
    required this.trainerData,
  });

  factory NearestTrainersResponse.fromJson(Map<String, dynamic> json) =>
      _$NearestTrainersResponseFromJson(json);
}

@JsonSerializable()
class TrainerResponse {
  final int id;
  final String? name;
  final String? latitude;
  final String? longitude;
  final String? image;
  final int? evaluation;
  @JsonKey(name: 'no_reservation')
  final String? noReservation;
  @JsonKey(name: 'care_name')
  final String? careName;
  @JsonKey(name: 'price_hour')
  final int? priceHour;
  final int? accepted;
  final String? region;
  final int? experience;
  final String? distance;
  @JsonKey(name: 'estimated_time_text')
  final String? estimatedTimeText;
  @JsonKey(name: 'estimated_time_minutes')
  final int? estimatedTimeMinutes;
  final List<ScheduleResponse> schedules;

  TrainerResponse(
    this.accepted, {
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.image,
    required this.evaluation,
    required this.noReservation,
    this.careName,
    required this.priceHour,
    required this.region,
    required this.experience,
    required this.distance,
    required this.estimatedTimeText,
    required this.estimatedTimeMinutes,
    required this.schedules,
  });

  factory TrainerResponse.fromJson(Map<String, dynamic> json) =>
      _$TrainerResponseFromJson(json);
}
