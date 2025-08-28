import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trainer_schedule_reponse.g.dart';

@JsonSerializable()
class TrainerScheduleReponse {
  final bool? status;
  final String? message;
  @JsonKey(name: 'response')
  final List<TrainerSchedule> data;

  TrainerScheduleReponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory TrainerScheduleReponse.fromJson(Map<String, dynamic> json) =>
      _$TrainerScheduleReponseFromJson(json);
}

@JsonSerializable()
class TrainerSchedule {
  final int id;
  @JsonKey(name: 'trainer_id')
  final int trainerId;
  @JsonKey(name: 'day_id')
  final int dayId;
  @JsonKey(name: 'time_id')
  final int timeId;
  final int? problem;
  final int? available;
  final DaysAndTimeData? day;
  final DaysAndTimeData? time;

  TrainerSchedule({
    required this.id,
    required this.trainerId,
    required this.dayId,
    required this.timeId,
    this.problem,
    required this.available,
    required this.day,
    required this.time,
  });

  factory TrainerSchedule.fromJson(Map<String, dynamic> json) =>
      _$TrainerScheduleFromJson(json);
}
