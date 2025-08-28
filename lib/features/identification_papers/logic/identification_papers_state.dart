import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'identification_papers_state.freezed.dart';

@freezed
class IdentificationPapersState<T> with _$IdentificationPapersState<T> {
  const factory IdentificationPapersState.initial() = Initial;
  const factory IdentificationPapersState.uploadUserDataLoading() = UserDataUploadingLoading;
  const factory IdentificationPapersState.uploadUserDataSuccess(AuthResponse authResponse) =
      UserDataUploadingSuccess;
  const factory IdentificationPapersState.uploadUserDataError(ApiErrorModel apiErrorModel) =
      UserDataUploadingError;
}
