import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_client_reservation_state.freezed.dart';

@freezed
class DriverClientReservationState<T> with _$DriverClientReservationState<T> {
  const factory DriverClientReservationState.initial() = Initial;
  // get All recervations
  const factory DriverClientReservationState.getReservationsLoading() = ReservationsLoading;
  const factory DriverClientReservationState.getReservationsSuccess(
      ReservationsResponse reservationsResponse) = ReservationsSuccess;
  const factory DriverClientReservationState.getReservationsError(
      ApiErrorModel apiErrorModel) = ReservationsError;
}
