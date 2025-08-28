import 'package:freezed_annotation/freezed_annotation.dart';

part 'schedule_response.g.dart';

@JsonSerializable()
class ScheduleResponse {
  final String? day;
  final String? time;
  final int? available;

  ScheduleResponse({
    required this.day,
    required this.time,
    required this.available,
  });

  factory ScheduleResponse.fromJson(Map<String, dynamic> json) =>
      _$ScheduleResponseFromJson(json);
}