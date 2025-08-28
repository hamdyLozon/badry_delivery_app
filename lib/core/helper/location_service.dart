import 'dart:async';
import 'package:badry_flutter_app/core/helper/marker_builder.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationService {
  final DatabaseReference locationsRef;
  final MarkerBuilder markerBuilder;

  LocationService({
    required this.locationsRef,
    required this.markerBuilder,
  });

  Stream<Map<String, Marker>> getCombinedLocationsStream() {
    return locationsRef.onValue.asyncMap((event) async {
      final Map<String, Marker> markers = {};
      final data = event.snapshot.value;
      if (data == null || data is! Map) return markers;

      final locationMap = Map<String, dynamic>.from(data);

      for (final entry in locationMap.entries) {
        final marker = await markerBuilder.buildMarker(entry.key, entry.value);
        if (marker != null) {
          markers[entry.key] = marker;
        }
      }

      return markers;
    });
  }

  Stream<Marker?> getUserStreamById(String id) {
    return locationsRef.child(id).onValue.asyncMap((event) async {
      final data = event.snapshot.value;
      if (data != null) {
        return await markerBuilder.buildMarker(id, data);
      }
      return null;
    });
  }
}
