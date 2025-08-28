import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_trainer_client_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reservation_state.freezed.dart';

@freezed
class ReservationState<T> with _$ReservationState<T> {
  const factory ReservationState.initial() = Initial;
  // get All recervations
  const factory ReservationState.getReservationsLoading() = ReservationsLoading;
  const factory ReservationState.getReservationsSuccess(
      ReservationsResponse reservationsResponse) = ReservationsSuccess;
  const factory ReservationState.getReservationsError(
      ApiErrorModel apiErrorModel) = ReservationsError;
  // cancel recervation
  const factory ReservationState.cancelReservationLoading() =
      ReservationCancelLoading;
  const factory ReservationState.cancelReservationSuccess(
      ReservationResponse reservationsResponse) = ReservationCancelSuccess;
  const factory ReservationState.cancelReservationError(
      ApiErrorModel apiErrorModel) = ReservationCancelError;
  // get All recervations
  const factory ReservationState.getTrainerReservationsLoading() = TrainerReservationsLoading;
  const factory ReservationState.getTrainerReservationsSuccess(
      ReservationsResponse reservationsResponse) = TrainerReservationsSuccess;
  const factory ReservationState.getTrainerReservationsError(
      ApiErrorModel apiErrorModel) = TrainerReservationsError;
  // review trainer client
  const factory ReservationState.reviewTrainerClientLoading() = ReviewTrainerClientLoading;
  const factory ReservationState.reviewTrainerClientSuccess(
      ReviewTrainerClientResponse reviewTrainerClientResponse) = ReviewTrainerClientSuccess;
  const factory ReservationState.reviewTrainerClientError(
      ApiErrorModel apiErrorModel) = ReviewTrainerClientError;
}
