
import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activation_user_state.freezed.dart';

@freezed
class ActivationUserState with _$ActivationUserState {
  const factory ActivationUserState.initial() = Initial;
  const factory ActivationUserState.toggleUserActivationLoading() =
      ToggleUserActivationLoading;
  const factory ActivationUserState.toggleUserActivationSuccess(
      BaseResponse userActivationResponse) = ToggleUserActivationSuccess;
  const factory ActivationUserState.toggleUserActivationError(
      ApiErrorModel error) = ToggleUserActivationError;
}