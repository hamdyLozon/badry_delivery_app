import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class DirectionsRepository {
  final ApiService _apiService;
  DirectionsRepository(this._apiService);

  Future<ApiResult<List<PointLatLng>>> getRouteCoordinates(
    LocationModel origin,
    LocationModel destination,
  ) async {
    try {
      final response = await _apiService.getDirections(
        origin: '${origin.latitude},${origin.longitude}',
        destination: '${destination.latitude},${destination.longitude}',
        apiKey: ConstantString.apiKey,
      );
      final points = response.routes.first.overviewPolyline?.points;
      if (points != null) {
        final latLngList = PolylinePoints().decodePolyline(points);
        return ApiResult.success(latLngList);
      } else {
        return ApiResult.failure(ApiErrorModel(
            message: 'لم يتم العثور على الخط المتعدد في المسار.'));
      }
    } catch (error, stackTrace) {
        debugPrint('Error fetching directions: $error\n$stackTrace');
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
