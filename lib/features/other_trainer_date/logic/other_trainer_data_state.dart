import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'other_trainer_data_state.freezed.dart';

@freezed
class OtherTrainerDataState<T> with _$OtherTrainerDataState<T> {
  const factory OtherTrainerDataState.initial() = Initial;
  const factory OtherTrainerDataState.uploadUserDataLoading() = UserDataUploadingLoading;
  const factory OtherTrainerDataState.uploadUserDataSuccess(AuthResponse authResponse) =
      UserDataUploadingSuccess;
  const factory OtherTrainerDataState.uploadUserDataError(ApiErrorModel apiErrorModel) =
      UserDataUploadingError;
}
