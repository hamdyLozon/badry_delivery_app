import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/profile/data/model/rating_response.dart';
import 'package:dio/dio.dart';

class ProfileRepo {
  final ApiService _apiService;
  ProfileRepo(this._apiService);

  Future<ApiResult<AuthResponse>> getUserData(int userId) async {
    try {
      final response = await _apiService.getUserData(userId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<AuthResponse>> editUserData(
      int userId, FormData formData) async {
    try {
      final response = await _apiService.editUserData(userId, formData);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print(stackTrace);
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<RatingResponse>> getTrainerRating(int userId) async {
    try {
      final response = await _apiService.getTrainerRating(userId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<RatingResponse>> getAllReviewsDrivers(int userId) async {
    try {
      final response = await _apiService.getAllReviewsDrivers(userId);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print('error: $errro, stackTrace: $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<BaseResponse>> logout() async {
    try {
      final response = await _apiService.logout();
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
