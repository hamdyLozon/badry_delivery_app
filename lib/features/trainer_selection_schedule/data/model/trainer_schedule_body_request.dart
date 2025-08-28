import 'package:badry_flutter_app/features/booking/data/model/day_and_time_request.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_schedule_body_request.g.dart';

@JsonSerializable()
class TrainerScheduleBodyRequest {
  @JsonKey(name: 'trainer_id')
  final int trainerId;
  @JsonKey(name: 'schedules')
  final List<DayAndTimeDataRequest> daysAndTimeDataList;

  TrainerScheduleBodyRequest({
    required this.trainerId,
    required this.daysAndTimeDataList,
  });

  Map<String, dynamic> toJson() => _$TrainerScheduleBodyRequestToJson(this);
}