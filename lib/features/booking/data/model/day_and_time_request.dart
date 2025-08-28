import 'package:json_annotation/json_annotation.dart';

part 'day_and_time_request.g.dart';

@JsonSerializable()
class DayAndTimeRequest {
  @JsonKey(name: 'client_id')
  final int clientId;
  @JsonKey(name: 'trainer_id')
  final int trainerId;
  @JsonKey(name: 'schedules')
  final List<DayAndTimeDataRequest> daysAndTimeDataList;

  DayAndTimeRequest({
    required this.clientId,
    required this.trainerId,
    required this.daysAndTimeDataList,
  });

  Map<String, dynamic> toJson() => _$DayAndTimeRequestToJson(this);
}

@JsonSerializable()
class DayAndTimeDataRequest {
  @JsonKey(name: 'day_id')
  final int dayId;
  @JsonKey(name: 'daily_schedule_id')
  final int timeId;

  DayAndTimeDataRequest({
    required this.dayId,
    required this.timeId,
  });

  factory DayAndTimeDataRequest.fromJson(Map<String, dynamic> json) =>
      _$DayAndTimeDataRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DayAndTimeDataRequestToJson(this);
}
