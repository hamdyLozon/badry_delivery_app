import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';

class ActivationUserRepo {
  final ApiService _apiService;

  ActivationUserRepo(this._apiService);

  Future<ApiResult<BaseResponse>> postActivationFromAdmin(
      int userId,int roleId,) async {
    try {
      final response = await _apiService.postActivationUserFromAdmin(userId,roleId);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}