import 'package:badry_flutter_app/features/account_statement/data/repo/admin_trainer_reservation_repo.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountStatementCubit extends Cubit<AccountStatementState> {
  final AccountStatementRepo _adminTrainerReservationRepo;

  AccountStatementCubit(this._adminTrainerReservationRepo)
      : super(const AccountStatementState.initial());

  void getTrainerReservation() async {
    emit(const AccountStatementState.getTrainerReservationLoading());

    final result =
        await _adminTrainerReservationRepo.getTrainerReservation();

    result.when(
      success: (response) {
        emit(AccountStatementState.getTrainerReservationSuccess(response));
      },
      failure: (error) {
        emit(AccountStatementState.getTrainerReservationError(error));
      },
    );
  }

  void getTrainerStatementAccount(int userId) async {
    emit(const AccountStatementState.getTrainerStatementLoading());

    final result =
        await _adminTrainerReservationRepo.getTrainerStatementAccount(userId);

    result.when(
      success: (response) {
        emit(AccountStatementState.getTrainerStatementSuccess(response));
      },
      failure: (error) {
        emit(AccountStatementState.getTrainerStatementError(error));
      },
    );
  }

  void getExpiredDriverReservation() async {
    emit(const AccountStatementState.getTrainerReservationLoading());

    final result =
        await _adminTrainerReservationRepo.getExpiredDriverReservation();

    result.when(
      success: (response) {
        emit(AccountStatementState.getTrainerReservationSuccess(response));
      },
      failure: (error) {
        emit(AccountStatementState.getTrainerReservationError(error));
      },
    );
  }

  void getDriverStatementAccount(int userId) async {
    emit(const AccountStatementState.getTrainerStatementLoading());

    final result =
        await _adminTrainerReservationRepo.getDriverStatementAccount(userId);

    result.when(
      success: (response) {
        emit(AccountStatementState.getTrainerStatementSuccess(response));
      },
      failure: (error) {
        emit(AccountStatementState.getTrainerStatementError(error));
      },
    );
  }
}
