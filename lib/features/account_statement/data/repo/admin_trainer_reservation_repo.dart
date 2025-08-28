import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_reservation_response.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_statment_account_response.dart';
import 'package:flutter/material.dart';

class AccountStatementRepo {
  final ApiService _apiService;

  AccountStatementRepo(this._apiService);

  Future<ApiResult<TrainerReservationResponse>> getTrainerReservation() async {
    try {
      final response = await _apiService.getTrainerReservationToAdmin();
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      debugPrint('error $error , stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<TrainerStatmentAccountResponse>> getTrainerStatementAccount(
      int userId) async {
    try {
      final response =
          await _apiService.getAccountStatmentTrainerToAdmin(userId);
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      debugPrint('error $error , stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<TrainerReservationResponse>> getExpiredDriverReservation() async {
    try {
      final response = await _apiService.getExpiredDriverReservationToAdmin();
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      debugPrint('error $error , stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<TrainerStatmentAccountResponse>> getDriverStatementAccount(
      int userId) async {
    try {
      final response =
          await _apiService.getAccountStatmentDriverToAdmin(userId);
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      debugPrint('error $error , stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
