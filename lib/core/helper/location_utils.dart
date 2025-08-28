import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationUtils {
  /// Calculates the distance between two LatLng points in meters.
  static double distanceBetween(LatLng start, LatLng end) {
    return Geolocator.distanceBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  /// Checks if the distance between two points exceeds a given threshold.
  static bool hasMovedSignificantDistance({
    required LatLng? previousLocation,
    required LatLng currentLocation,
    required double thresholdMeters,
  }) {
    // If there\'s no previous location, consider it a significant move (first update)
    if (previousLocation == null) {
      return true;
    }

    final double distance = distanceBetween(previousLocation, currentLocation);
    // print(\'Distance moved: ${distance.toStringAsFixed(2)} meters\');
    return distance > thresholdMeters;
  }
}

