import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:dio/dio.dart';

class IdentificationPapersRepo {
  final ApiService _apiService;
  IdentificationPapersRepo(this._apiService);

  Future<ApiResult<AuthResponse>> editUserData(int userId,FormData formData) async {
    try {
      final response = await _apiService.editUserData(userId,formData);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
