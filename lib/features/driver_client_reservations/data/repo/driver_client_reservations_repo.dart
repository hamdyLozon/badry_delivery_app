import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';

class DriverClientReservationsRepo {
  final ApiService _apiService;

  DriverClientReservationsRepo(this._apiService);

  Future<ApiResult<ReservationsResponse>> getAllDriverClientReservations(
      int userId) async {
    try {
      final response = await _apiService.getAllReservationDriverClient(userId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

}
