import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/admin_view_users/data/model/trainer_for_admin_response.dart';
import 'package:flutter/material.dart';

class AdminViewUsersRepo {
  final ApiService _apiService;
  AdminViewUsersRepo(this._apiService);

  Future<ApiResult<TrainerForAdminResponse>> getAllTrainersToAdmin(
      int userId) async {
    try {
      final response = await _apiService.getAllTrainersToAdmin(userId);
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      debugPrint('error $error , stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<TrainerForAdminResponse>> getallDriverToAdmin(
      ) async {
    try {
      final response = await _apiService.getAllDriversToAdmin();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
