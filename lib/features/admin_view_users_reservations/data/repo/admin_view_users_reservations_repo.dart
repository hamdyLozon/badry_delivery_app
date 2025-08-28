import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/data/model/admin_trainer_reservations_response.dart';
import 'package:flutter/material.dart';

class AdminViewUsersReservationsRepo {
  final ApiService _apiService;
  AdminViewUsersReservationsRepo(this._apiService);

  Future<ApiResult<AdminTrainerReservationsResponse>> getAllTrainersToAdmin(
      ) async {
    try {
      final response = await _apiService.getAllTrainerReservationToAdmin();
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      debugPrint('error $error , stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<AdminTrainerReservationsResponse>> getallDriverToAdmin() async {
    try {
      final response = await _apiService.getallDriverReservationToAdmin();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
