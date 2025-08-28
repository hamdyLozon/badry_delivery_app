import 'package:badry_flutter_app/core/helper/icon_loader.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MarkerBuilder {
  final IconLoader iconLoader;
  //final void Function(String markerId) onMarkerTap;

  MarkerBuilder({
    required this.iconLoader,
    //required this.onMarkerTap,
  });

  Future<Marker?> buildMarker(String key, dynamic value) async {
    if (value is! Map) return null;

    final locationData = Map<String, dynamic>.from(value);
    final latitude = locationData['latitude'] as double?;
    final longitude = locationData['longitude'] as double?;
    //final isActiveByAdmin = locationData['isActiveByAdmin'] as bool?;

    if (latitude == null || longitude == null) {
      return null;
    }

    final position = LatLng(latitude, longitude);
    final icon = await iconLoader.getIconForKey(key);

    return Marker(
      markerId: MarkerId(key),
      position: position,
      icon: icon,
      infoWindow: InfoWindow(title: key),
      //onTap: () => onMarkerTap(key),
    );
  }
}
