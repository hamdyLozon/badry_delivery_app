import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/driver_details/data/driver_details_repo.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverDetailsCubit extends Cubit<DriverDetailsState> {
  final DriverDetailsRepo _driverDetailsRepo;
  DriverDetailsCubit(this._driverDetailsRepo) : super(const DriverDetailsState.initial());


  void emitDriverDataStates(int trainerId) async {
    emit(const DriverDetailsState.getDriverDataLoading());
    final response = await _driverDetailsRepo.getDriverData(
      trainerId,
    );
    response.when(
      success: (authResponse) async {
        emit(DriverDetailsState.getDriverDataSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          DriverDetailsState.getDriverDataError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  bool isTrainerHasDocument(UserData userData) {
    return userData.drivingTrainingLicense != null ||
        userData.verifiedDrivingLicense != null;
  }


  Future<UserRole> getUserRole() async {
    final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(roleNumber);
  }
}
