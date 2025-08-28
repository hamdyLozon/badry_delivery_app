import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';

class TrainerSchedulesRepo {
  final ApiService _apiService;
  TrainerSchedulesRepo(this._apiService);

  Future<ApiResult<TrainerScheduleReponse>> getTrainerSchedules(
      int userId) async {
    try {
      final response = await _apiService.getTrainerSchedule(userId);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print('error: $errro, stackTrace: $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<BaseResponse>> deleteTrainerSchedule(
      int scheduleId) async {
    try {
      final response = await _apiService.deleteTrainerSchedule(scheduleId);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print('error: $errro, stackTrace: $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
