import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/data/model/admin_trainer_reservations_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_view_users_reservations_state.freezed.dart';

@freezed
class AdminViewUsersReservationsState<T> with _$AdminViewUsersReservationsState<T> {
  const factory AdminViewUsersReservationsState.initial() = Initial;
  //trainer
  const factory AdminViewUsersReservationsState.getAdminViewTrainersLoading() =
      AdminViewTrainersLoading;
  const factory AdminViewUsersReservationsState.getAdminViewTrainersSuccess(
          AdminTrainerReservationsResponse adminTrainerReservationsResponse) =
      AdminViewTrainersSuccess;
  const factory AdminViewUsersReservationsState.getAdminViewTrainersError(
      ApiErrorModel apiErrorModel) = AdminViewTrainersError;
      
  //driver
  const factory AdminViewUsersReservationsState.getAdminViewDriversLoading() =
      AdminViewDriversLoading;
  const factory AdminViewUsersReservationsState.getAdminViewDriversSuccess(
          AdminTrainerReservationsResponse nearestTrainersResponse) =
      AdminViewDriversSuccess;
  const factory AdminViewUsersReservationsState.getAdminViewDriversError(
      ApiErrorModel apiErrorModel) = AdminViewDriversError;

}
