
import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState<T> with _$AuthState<T>{
  const factory AuthState.initial() = Initial;
  //register
  const factory AuthState.registerLoading() = RegisterLoading;
  const factory AuthState.registerSuccess(
          AuthResponse authResponse) =
      RegisterSuccess;
  const factory AuthState.registerError(ApiErrorModel apiErrorModel) = RegisterError;
  //sign in
  const factory AuthState.signInLoading() = SignInLoading;
  const factory AuthState.signInSuccess(
          AuthResponse authResponse) =
      SignInSuccess;
  const factory AuthState.signInError(ApiErrorModel apiErrorModel) = SignInError;
  //set role
  const factory AuthState.setRoleLoading() = SetRoleLoading;
  const factory AuthState.setRoleSuccess(
          BaseResponse baseResponse) =
      SetRoleSuccess;
  const factory AuthState.setRoleError(ApiErrorModel apiErrorModel) = SetRoleError;
  //Verification Code
  const factory AuthState.sendVerificationCodeLoading() = VerificationLoading;
  const factory AuthState.sendVerificationCodeSuccess(
          AuthResponse authResponse) =
      VerificationSuccess;
  const factory AuthState.sendVerificationCodeError(ApiErrorModel apiErrorModel) = VerificationError;
  const factory AuthState.otpValidationError(String? error) = OtpValidationError;

}