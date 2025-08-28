import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reservation_response.g.dart';

@JsonSerializable()
class ReservationResponse {
  final bool status;
  final String message;
  final ReservationModel data;

  ReservationResponse(
      {required this.status, required this.message, required this.data});

  factory ReservationResponse.fromJson(Map<String, dynamic> json) =>
      _$ReservationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReservationResponseToJson(this);
}

@JsonSerializable()
class ReservationModel {
  @JsonKey(name: 'reservations ')
  final Reservation reservations;

  ReservationModel({required this.reservations});

  factory ReservationModel.fromJson(Map<String, dynamic> json) =>
      _$ReservationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReservationModelToJson(this);
}
