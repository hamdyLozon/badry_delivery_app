import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/place_autocomplete_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';

// Model for Autocomplete results
class PlacesRepository {
  final ApiService _apiService;

  PlacesRepository(this._apiService,);

  Future<ApiResult<List<PlacePrediction>>> getAutocomplete(String query) async {
    try {
      final response = await _apiService.searchPlaces(
        query,
        ConstantString.apiKey,
        ConstantString.language,
        ConstantString.components,
      );
      return ApiResult.success(response.predictions);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<LocationModel>> getPlaceDetails(String placeId) async {
    try {
      final response = await _apiService.getPlaceDetails(
        placeId,
        ConstantString.apiKey,
        ConstantString.language,
      );
      final result = response.result!;

      return ApiResult.success(LocationModel(
        latitude: result.geometry.location.lat,
        longitude: result.geometry.location.lng,
        address: result.formattedAddress,
        placeId: result.placeId,
      ));
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
