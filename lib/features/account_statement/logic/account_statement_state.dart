import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_reservation_response.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_statment_account_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_statement_state.freezed.dart';

@freezed
class AccountStatementState with _$AccountStatementState {
  const factory AccountStatementState.initial() = Initial;
  // Trainer reservation
  const factory AccountStatementState.getTrainerReservationLoading() =
      TrainerReservationLoading;
  const factory AccountStatementState.getTrainerReservationSuccess(
          TrainerReservationResponse trainerReservationResponse) =
      TrainerReservationSuccess;
  const factory AccountStatementState.getTrainerReservationError(
      ApiErrorModel error) = TrainerReservationError;

  // Trainer statement account
  const factory AccountStatementState.getTrainerStatementLoading() =
      TrainerStatementLoading;
  const factory AccountStatementState.getTrainerStatementSuccess(
      TrainerStatmentAccountResponse response) = TrainerStatementSuccess;
  const factory AccountStatementState.getTrainerStatementError(
      ApiErrorModel error) = TrainerStatementError;
}
