import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_reservation_state.freezed.dart';

@freezed
class DriverReservationState<T> with _$DriverReservationState<T> {
  const factory DriverReservationState.initial() = Initial;
  // get All recervations
  const factory DriverReservationState.getDriverReservationsLoading() =
      DriverReservationsLoading;
  const factory DriverReservationState.getDriverReservationsSuccess(
          ReservationsResponse driverReservationResponse) =
      DriverReservationsSuccess;
  const factory DriverReservationState.getDriverReservationsError(
      ApiErrorModel apiErrorModel) = DriverReservationsError;

}
