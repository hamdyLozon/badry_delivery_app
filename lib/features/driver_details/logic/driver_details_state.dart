import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_details_state.freezed.dart';

@freezed
class DriverDetailsState<T> with _$DriverDetailsState<T> {
  const factory DriverDetailsState.initial() = Initial;
  const factory DriverDetailsState.getDriverDataLoading() = DriverDataLoading;
  const factory DriverDetailsState.getDriverDataSuccess(AuthResponse authResponse) =
      DriverDataSuccess;
  const factory DriverDetailsState.getDriverDataError(ApiErrorModel apiErrorModel) =
      DriverDataError;
}
