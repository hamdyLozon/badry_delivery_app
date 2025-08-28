import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/core/shared/data/model/geocoding_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'admin_map_state.freezed.dart';

@freezed
abstract class AdminMapState with _$AdminMapState {
  const factory AdminMapState.initial() = Initial;
  const factory AdminMapState.loadingCurrentLocation() = LoadingCurrentLocation;
  const factory AdminMapState.loadSuccess({
    required CameraPosition initialCameraPosition,
    required Stream<Marker?> markerStream,
    required bool isGpsEnabled,
  }) = LoadSuccess;
  const factory AdminMapState.loadFailure(String error) = LoadFailure;

  // get location name
  const factory AdminMapState.getLocationNameLoading() =
      LocationNameLoading;
  const factory AdminMapState.getLocationNameSuccess(
      String locationName) = LocationNameSuccess;
  const factory AdminMapState.getLocationNameError(
      ApiErrorModel apiErrorModel) = LocationNameError;

}

