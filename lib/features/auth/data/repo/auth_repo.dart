import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/auth/data/model/register_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/role_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/sign_in_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/verification_code_body_request.dart';

class AuthRepo {
  final ApiService _apiService;

  AuthRepo(this._apiService);

  Future<ApiResult<AuthResponse>> register(
      RegisterBodyRequest registerBodyRequest) async {
    try {
      final response = await _apiService.register(registerBodyRequest);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print('error: $errro, stackTrace: $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<AuthResponse>> signIn(
      SignInBodyRequest signInBodyRequest) async {
    try {
      final response = await _apiService.signIn(signInBodyRequest);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print('error: $errro, stackTrace: $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<BaseResponse>> setRole(
      RoleBodyRequest roleBodyRequest) async {
    try {
      final response = await _apiService.setRole(roleBodyRequest);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<AuthResponse>> sendVerificationCode(
      VerificationCodeBodyRequest verificationCodeBodyRequest,
      int userId) async {
    try {
      final response = await _apiService.sendVerificationCode(
          verificationCodeBodyRequest, userId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
