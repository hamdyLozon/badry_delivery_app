import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/trainer_finish_reservation_body_request.dart';

class TrainerReservationRepo {
  final ApiService _apiService;

  TrainerReservationRepo(this._apiService);

  Future<ApiResult<ReservationResponse>> cancelReservation(
      int reservationId) async {
    try {
      final response = await _apiService.cancelReservation(reservationId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<BaseResponse>> finishReservation(
      int reservationId,
      TrainerFinishReservationBodyRequest
          trainerFinishReservationBodyRequest) async {
    try {
      final response = await _apiService.finishedBookingTrainerClient(
          reservationId, trainerFinishReservationBodyRequest);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<ReservationsResponse>> getAllTrainerReservations(
      int userId) async {
    try {
      final response = await _apiService.getAllReservationTrainer(userId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
