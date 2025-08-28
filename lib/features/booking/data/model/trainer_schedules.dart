import 'package:badry_flutter_app/features/booking/data/model/schedule_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trainer_schedules.g.dart';

@JsonSerializable()
class TrainerSchedules {
  final int? id;
  @JsonKey(name: 'trainer_id')
  final int? trainerId;
  @JsonKey(name: 'day_id')
  final int? dayId;
  @JsonKey(name: 'time_id')
  final int? timeId;
  final int? problem;
  final int? available;
  final ScheduleResponse? day;
  final ScheduleResponse? time;

  TrainerSchedules(
    this.day,
    this.time, {
    required this.id,
    required this.trainerId,
    this.dayId,
    this.timeId,
    this.problem,
    this.available,
  });

  factory TrainerSchedules.fromJson(Map<String, dynamic> json) =>
      _$TrainerSchedulesFromJson(json);
}