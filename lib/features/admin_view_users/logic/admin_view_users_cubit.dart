import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/admin_view_users/data/repo/admin_view_users_repo.dart';
import 'package:badry_flutter_app/features/admin_view_users/logic/admin_view_users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminViewUsersCubit extends Cubit<AdminViewUsersState> {
  final AdminViewUsersRepo _adminRepo;
  var isActive = false;

  AdminViewUsersCubit(this._adminRepo)
      : super(const AdminViewUsersState.initial());

  void emitAdminViewTrainersStates() async {
    emit(const AdminViewUsersState.getAdminViewTrainersLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _adminRepo.getAllTrainersToAdmin(userData!.user!.id);

    response.when(
      success: (nearestTrainersResponse) {
        emit(AdminViewUsersState.getAdminViewTrainersSuccess(
            nearestTrainersResponse));
      },
      failure: (apiErrorModel) {
        emit(AdminViewUsersState.getAdminViewTrainersError(apiErrorModel));
      },
    );
  }

  void emitAdminViewDriversStates() async {
    emit(const AdminViewUsersState.getAdminViewDriversLoading());
    final response = await _adminRepo.getallDriverToAdmin();

    response.when(
      success: (nearestTrainersResponse) {
        emit(AdminViewUsersState.getAdminViewDriversSuccess(
            nearestTrainersResponse));
      },
      failure: (apiErrorModel) {
        emit(AdminViewUsersState.getAdminViewDriversError(apiErrorModel));
      },
    );
  }
}
