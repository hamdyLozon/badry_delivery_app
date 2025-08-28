import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_reservation_state.freezed.dart';

@freezed
class TrainerReservationState<T> with _$TrainerReservationState<T> {
  const factory TrainerReservationState.initial() = Initial;
  // get All recervations
  const factory TrainerReservationState.getTrainerReservationsLoading() =
      TrainerReservationsLoading;
  const factory TrainerReservationState.getTrainerReservationsSuccess(
          ReservationsResponse trainerReservationResponse) =
      TrainerReservationsSuccess;
  const factory TrainerReservationState.getTrainerReservationsError(
      ApiErrorModel apiErrorModel) = TrainerReservationsError;

  // cancel recervation
  const factory TrainerReservationState.cancelReservationLoading() =
      ReservationCancelLoading;
  const factory TrainerReservationState.cancelReservationSuccess(
      ReservationResponse reservationsResponse) = ReservationCancelSuccess;
  const factory TrainerReservationState.cancelReservationError(
      ApiErrorModel apiErrorModel) = ReservationCancelError;

  // finish recervation
  const factory TrainerReservationState.finishReservationLoading() =
      ReservationFinishLoading;
  const factory TrainerReservationState.finishReservationSuccess(
      BaseResponse reservationsResponse) = ReservationFinishSuccess;
  const factory TrainerReservationState.finishReservationError(
      ApiErrorModel apiErrorModel) = ReservationFinishError;
}
