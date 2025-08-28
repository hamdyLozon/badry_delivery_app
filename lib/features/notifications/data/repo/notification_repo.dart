import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';

class NotificationRepo {
  final ApiService _apiService;
  NotificationRepo(this._apiService);

  Future<ApiResult<NotificationsResponse>> getAllNotifications(int userId) async {
    try {
      final response = await _apiService.getAllNotifications(userId);
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      print('error $error : stackTrace $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<BaseResponse>> acceptBookingTrainerClient(
      int bookingId,String notificationId) async {
    try {
      final response = await _apiService.acceptBookingTrainerClient(bookingId,notificationId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<BaseResponse>> unacceptBookingTrainerClient(
      int bookingId,String notificationId) async {
    try {
      final response = await _apiService.unacceptBookingTrainerClient(bookingId,notificationId);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
