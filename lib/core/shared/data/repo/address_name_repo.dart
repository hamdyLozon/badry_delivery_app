import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/core/shared/data/model/geocoding_response.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressNameRepo {
  final ApiService _apiService;

  AddressNameRepo(this._apiService);

  Future<ApiResult<GeocodingResponse>> getAddressFromLatLng(
    LatLng position,
  ) async {
    try {
      final response = await _apiService.getAddressFromLatLng(
          "${position.latitude},${position.longitude}",
          ConstantString.apiKey,
          ConstantString.language);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
