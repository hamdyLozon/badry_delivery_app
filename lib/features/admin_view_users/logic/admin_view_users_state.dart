import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/admin_view_users/data/model/trainer_for_admin_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_view_users_state.freezed.dart';

@freezed
class AdminViewUsersState<T> with _$AdminViewUsersState<T> {
  const factory AdminViewUsersState.initial() = Initial;
  //trainer
  const factory AdminViewUsersState.getAdminViewTrainersLoading() =
      AdminViewTrainersLoading;
  const factory AdminViewUsersState.getAdminViewTrainersSuccess(
          TrainerForAdminResponse trainerForAdminResponse) =
      AdminViewTrainersSuccess;
  const factory AdminViewUsersState.getAdminViewTrainersError(
      ApiErrorModel apiErrorModel) = AdminViewTrainersError;
      
  //driver
  const factory AdminViewUsersState.getAdminViewDriversLoading() =
      AdminViewDriversLoading;
  const factory AdminViewUsersState.getAdminViewDriversSuccess(
          TrainerForAdminResponse trainerForAdminResponse) =
      AdminViewDriversSuccess;
  const factory AdminViewUsersState.getAdminViewDriversError(
      ApiErrorModel apiErrorModel) = AdminViewDriversError;
}
