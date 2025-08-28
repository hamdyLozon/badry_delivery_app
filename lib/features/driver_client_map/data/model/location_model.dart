import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'location_model.freezed.dart';
part 'location_model.g.dart'; // If JSON serialization is needed

@freezed
abstract class LocationModel with _$LocationModel {
  const factory LocationModel({
    required double latitude,
    required double longitude,
    String? address, // Optional address string
    String? placeId, // Optional place ID from Places API
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  // Helper to convert to LatLng
}

extension ToLatLng on LocationModel{
  LatLng toLatLng() {
    return LatLng(latitude, longitude);
  }
}
