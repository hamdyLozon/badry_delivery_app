import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class IconLoader {
  Future<BitmapDescriptor> getIconForKey(String key) async {
    if (key.startsWith('driver_')) {
      return await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(48, 48)),
        'assets/images/car_driver_marker_image.png',
      );
    } else if (key.startsWith('trainer_')) {
      return await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(48, 48)),
        'assets/images/car_trainer_marker_image.png',
      );
    }

    return BitmapDescriptor.defaultMarker;
  }
}
