import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'location_map_state.freezed.dart';

@freezed
class LocationMapState with _$LocationMapState {
  const factory LocationMapState.initial() = Initial;
  const factory LocationMapState.locationMapLoading() = LocationMapLoading;
  const factory LocationMapState.locationMapLoaded(LatLng position,bool isGpsEnable) =
      LocationMapLoaded;
  const factory LocationMapState.locationMapError(String message) =
      LocationMapError;
  const factory LocationMapState.changeLocation(String locaion, LatLng latLng) =
      LocationChanged;
  // Save trainer location
  const factory LocationMapState.saveTrainerLocationLoading() =
      TrainerLocationLoading;
  const factory LocationMapState.saveTrainerLocationSuccess(
      NearestTrainersResponse nearestTrainersResponse) = TrainerLocationSuccess;
  const factory LocationMapState.saveTrainerLocationError(
      ApiErrorModel apiErrorModel) = TrainerLocationError;
  const factory LocationMapState.locationPermissionError(String message) =
      LocationPermissionError;
}
