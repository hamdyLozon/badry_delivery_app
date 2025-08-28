import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_trainer_reservations_response.g.dart';

@JsonSerializable()
class AdminTrainerReservationsResponse extends BaseResponse{
  final AdminTrainerReservationsList data;

  AdminTrainerReservationsResponse({
    required super.status,
    required super.message,
    required this.data,
  });

  factory AdminTrainerReservationsResponse.fromJson(
          Map<String, dynamic> json) =>
      _$AdminTrainerReservationsResponseFromJson(json);
}

@JsonSerializable()
class AdminTrainerReservationsList {
  @JsonKey(name: 'BookingClientTrainer')
  final List<Reservation> bookingClientTrainerData;

  AdminTrainerReservationsList({
    required this.bookingClientTrainerData,
  });

  factory AdminTrainerReservationsList.fromJson(Map<String, dynamic> json) =>
      _$AdminTrainerReservationsListFromJson(json);
}
