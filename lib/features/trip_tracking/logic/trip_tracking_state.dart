import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'trip_tracking_state.freezed.dart';

@freezed
class TripTrackingState<T> with _$TripTrackingState<T> {
  const factory TripTrackingState.initial() = Initial;
  const factory TripTrackingState.loading() = Loading;
  const factory TripTrackingState.locationPermissionDenied() =
      LocationPermissionDenied;
  const factory TripTrackingState.locationServiceDisabled() =
      LocationServiceDisabled;
  const factory TripTrackingState.trackingStarted({
    required Set<Marker> markers,
    required Set<Polyline> polylines,
    required LatLng currentLocation,
  }) = TrackingStarted;
  const factory TripTrackingState.tripStarted({
  required Set<Marker> markers,
  required Set<Polyline> polylines,
  required LatLng currentLocation,
}) = TripStarted;

const factory TripTrackingState.tripEnded() = TripEnded;
  const factory TripTrackingState.trackingError(String message) =
      TrackingError;
}
