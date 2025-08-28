import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/client_request_order_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:badry_flutter_app/features/location_map/data/model/save_location_body_request.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/trainer_finish_reservation_body_request.dart';
import 'package:flutter/material.dart';

class TripRepository {
  final ApiService _apiService;

  TripRepository(this._apiService);

  Future<ApiResult<TripStatusResponse>> getTripStatus(int trainerId) async {
    try {
      final response = await _apiService.checkTripStatus(trainerId);
      return ApiResult.success(response);
    } catch (e, s) {
      debugPrint('error $e ,stacktrace $s ');
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<NearestTrainersResponse>> saveLocation(
      int userId, SaveLocationBodyRequest saveLocationBodyRequest) async {
    try {
      final response =
          await _apiService.saveocation(saveLocationBodyRequest, userId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<ClientRequestOrderResponse>> acceptTrip(
      int requestId, int trainerId) async {
    try {
      final response =
          await _apiService.acceptRequestOrderFromDriver(requestId, trainerId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<BaseResponse>> rejectTrip(int requestId) async {
    try {
      final response =
          await _apiService.unacceptRequestOrderFromDriver(requestId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<BaseResponse>> startTrip(int requestId) async {
    try {
      final response = await _apiService.startRequestOrder(requestId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<BaseResponse>> cancelTrip(int requestId) async {
    try {
      final response = await _apiService.cancelledRequestOrder(requestId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<BaseResponse>> endTrip(
      int requestId,
      TrainerFinishReservationBodyRequest
          trainerFinishReservationBodyRequest) async {
    try {
      final response = await _apiService.endRequestOrder(
          requestId, trainerFinishReservationBodyRequest);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
