import 'package:badry_flutter_app/features/admin_view_users_reservations/data/repo/admin_view_users_reservations_repo.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/logic/admin_view_users_reservations_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminViewUsersReservationsCubit
    extends Cubit<AdminViewUsersReservationsState> {
  final AdminViewUsersReservationsRepo _adminViewUsersReservationsRepo;

  AdminViewUsersReservationsCubit(this._adminViewUsersReservationsRepo)
      : super(const AdminViewUsersReservationsState.initial());

  void emitAdminViewTrainersStates() async {
    emit(const AdminViewUsersReservationsState.getAdminViewTrainersLoading());
    final response =
        await _adminViewUsersReservationsRepo.getAllTrainersToAdmin();

    response.when(
      success: (adminTrainerReservationsResponse) {
        emit(AdminViewUsersReservationsState.getAdminViewTrainersSuccess(
            adminTrainerReservationsResponse));
      },
      failure: (apiErrorModel) {
        emit(AdminViewUsersReservationsState.getAdminViewTrainersError(
            apiErrorModel));
      },
    );
  }

  void emitAdminViewDriversStates() async {
    emit(const AdminViewUsersReservationsState.getAdminViewDriversLoading());
    final response =
        await _adminViewUsersReservationsRepo.getallDriverToAdmin();

    response.when(
      success: (nearestTrainersResponse) {
        emit(AdminViewUsersReservationsState.getAdminViewDriversSuccess(
            nearestTrainersResponse));
      },
      failure: (apiErrorModel) {
        emit(AdminViewUsersReservationsState.getAdminViewDriversError(apiErrorModel));
      },
    );
  }

  String extractDate(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);

    return "${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}";
  }

  String extractTime(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);
    return "${parsedDate.hour.toString().padLeft(2, '0')}:${parsedDate.minute.toString().padLeft(2, '0')}:${parsedDate.second.toString().padLeft(2, '0')}";
  }
}
