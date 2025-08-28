import 'package:json_annotation/json_annotation.dart';

part 'days_and_time_response.g.dart';

@JsonSerializable()
class DaysAndTimeResponse {
  final bool? status;
  final String? message;
  final List<DaysAndTimeData> data;

  DaysAndTimeResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory DaysAndTimeResponse.fromJson(Map<String, dynamic> json) =>
      _$DaysAndTimeResponseFromJson(json);
}

@JsonSerializable()
class DaysAndTimeData {
  final int id;
  final String? time;
  @JsonKey(name: 'name')
  final String? day;
  DaysAndTimeData({required this.id, this.day, this.time});

  factory DaysAndTimeData.fromJson(Map<String, dynamic> json) =>
      _$DaysAndTimeDataFromJson(json);

}
