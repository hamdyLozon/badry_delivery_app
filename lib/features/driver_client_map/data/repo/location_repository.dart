import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';


class LocationRepository {
  Future<ApiResult<LocationModel>> getCurrentPosition() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return ApiResult.failure(ApiErrorModel(message: 'تم تعطيل خدمات الموقع.'));
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return ApiResult.failure(ApiErrorModel(message: 'تم رفض أذونات الموقع.'));
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return ApiResult.failure(
          ApiErrorModel(message: 'تم رفض أذونات الموقع بشكل دائم، ولا يمكننا طلب الأذونات.')
        );
      }

      final position = await Geolocator.getCurrentPosition();

      return ApiResult.success(
        LocationModel(
            latitude: position.latitude, longitude: position.longitude),
      );
    } catch (error, stackTrace) {
      if (kDebugMode) {
        print("Location error: $error\n$stackTrace");
      }
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
