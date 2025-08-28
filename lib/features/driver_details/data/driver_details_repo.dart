import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:flutter/material.dart';

class DriverDetailsRepo {
  final ApiService _apiService;

  DriverDetailsRepo(this._apiService);

  Future<ApiResult<AuthResponse>> getDriverData(int driverId) async {
    try {
      final response = await _apiService.getDriverData(driverId);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      debugPrint('Error in TrainerRepo: $errro, $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
