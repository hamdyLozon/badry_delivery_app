import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/location_map/data/model/save_location_body_request.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';

class LocationRepo {
  final ApiService _apiService;

  LocationRepo(this._apiService);

  Future<ApiResult<NearestTrainersResponse>> saveTrainerLocation(
      SaveLocationBodyRequest saveLocationBodyRequest, int userId) async {
    try {
      final response =
          await _apiService.saveocation(saveLocationBodyRequest, userId);
      return ApiResult.success(response);
    } catch (errro, stackTrace) {
      print('error: $errro, stackTrace: $stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(errro));
    }
  }
}
