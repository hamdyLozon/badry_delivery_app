import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/day_and_time_request.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:flutter/material.dart';

class TrainerRepo {
  final ApiService _apiService;

  TrainerRepo(this._apiService);

  Future<ApiResult<AuthResponse>> getTrainerData(int trainerId) async {
    try {
      final response = await _apiService.getTrainerData(trainerId);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      debugPrint('Error in TrainerRepo: $errro, $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<DaysAndTimeResponse>> getAllDays() async {
    try {
      final response = await _apiService.getAllDayes();
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<DaysAndTimeResponse>> getAllTimes() async {
    try {
      final response = await _apiService.getAllTime();
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<BaseResponse>> bookingClientTrainer(
      DayAndTimeRequest dayAndTimeRequest) async {
    try {
      final response =
          await _apiService.bookingClientTrainer(dayAndTimeRequest);
      return ApiResult.success(response);
    } catch (errro, stackTra) {
      debugPrint('Error in TrainerRepo: $errro, $stackTra');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
