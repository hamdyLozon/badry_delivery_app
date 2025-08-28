import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_body_request.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_trainer_client_response.dart';

class ReservationsRepo {
  final ApiService _apiService;

  ReservationsRepo(this._apiService);

  Future<ApiResult<ReservationsResponse>> getAllClientReservations(
      int userId) async {
    try {
      final response = await _apiService.getallReservations(userId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<ReservationResponse>> cancelReservation(
      int reservationId) async {
    try {
      final response = await _apiService.cancelReservation(reservationId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<ReviewTrainerClientResponse>> reviewTrainerClient(int reservationId,
      ReviewBodyRequest reviewBodyRequest) async {
    try {
      final response = await _apiService.reviewTrainerClient(
          reservationId, reviewBodyRequest);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
