import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/data/model/trainer_schedule_body_request.dart';

class TrainerSelectionScheduleRepo {
  final ApiService _apiService;

  TrainerSelectionScheduleRepo(this._apiService);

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

  Future<ApiResult<BaseResponse>> saveTrainerSchedule(int trainerId,
      TrainerScheduleBodyRequest trainerScheduleBodyRequest) async {
    try {
      final response = await _apiService.saveTrainerSchedule(trainerId,trainerScheduleBodyRequest);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
