import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reservation.g.dart';

@JsonSerializable()
class Reservation {
  final int? id;
  @JsonKey(name: 'trainer_id')
  final int? trainerId;
  @JsonKey(name: 'client_id')
  final int? clientId;
  @JsonKey(name: 'day_id')
  final int? dayId;
  @JsonKey(name: 'daily_schedule_id')
  final int? dailyScheduleId;
  final int? accepted;
  final int? payed;
  @JsonKey(name: 'pickup_time')
  final String? pickupTime;
  @JsonKey(name: 'notification_sent')
  final int? notificationSent;
  @JsonKey(name: 'price_hour')
  final int? priceHour;
  @JsonKey(name: 'end_price')
  final int? endPrice;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'real_date')
  final String? realDate;
  final UserData? trainer;
  final UserData? driver;
  @JsonKey(name: 'addresstext')
  final String? addressText;
  final UserData? client;
  final DaysAndTimeData? day;
  final DaysAndTimeData? time;
  final dynamic revirews;

  Reservation(this.createdAt, this.client, this.realDate, {
    required this.id,
    required this.trainerId,
    required this.clientId,
    required this.dayId,
    required this.dailyScheduleId,
    required this.accepted,
    required this.payed,
    required this.pickupTime,
    required this.notificationSent,
    required this.priceHour,
    required this.endPrice,
    required this.trainer,
    required this.day,
    this.addressText,
    this.driver,
    required this.time,
    this.revirews,
  });

  UserData? get person => trainer ?? driver;

  factory Reservation.fromJson(Map<String, dynamic> json) =>
      _$ReservationFromJson(json);

  Map<String, dynamic> toJson() => _$ReservationToJson(this);
}
