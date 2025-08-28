import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/client_request_order_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_drivers_body_request.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_body_request.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_trainer_client_response.dart';

class ClientDriverLocationRepo {
  final ApiService _apiService;

  ClientDriverLocationRepo(
    this._apiService,
  );

  Future<ApiResult<NearestDriverResponse>> requestOrderFromDriverClient(
      int userId, NearestDriversBodyRequest nearestDriversBodyRequest) async {
    try {
      final response = await _apiService.requestOrderFromDriverClient(
          userId, nearestDriversBodyRequest);
      return ApiResult.success(response);
    } catch (e, s) {
      print('error $e , $s');
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<ClientRequestOrderResponse>>
      sendRequestOrderFromDriverClient(
          int userId, int clientId, int trainerId) async {
    try {
      final response = await _apiService.sendRequestOrderFromDriverClient(
          userId, clientId, trainerId);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<TripStatusResponse>> checkTripStatus(int userId) async {
    try {
      final response = await _apiService.checkTripStatus(userId);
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

  Future<ApiResult<ReviewTrainerClientResponse>> reviewDriverClient(int reservationId,
      ReviewBodyRequest reviewBodyRequest) async {
    try {
      final response = await _apiService.reviewDriverClient(
          reservationId, reviewBodyRequest);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
