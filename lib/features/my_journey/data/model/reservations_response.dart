import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reservations_response.g.dart';

@JsonSerializable()
class ReservationsResponse {
  final bool status;
  final String message;
  final ReservationsData data;

  ReservationsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ReservationsResponse.fromJson(Map<String, dynamic> json) =>
      _$ReservationsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReservationsResponseToJson(this);
}

@JsonSerializable()
class ReservationsData {
  final List<Reservation> reservations;

  ReservationsData({
    required this.reservations,
  });

  factory ReservationsData.fromJson(Map<String, dynamic> json) =>
      _$ReservationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReservationsDataToJson(this);
}