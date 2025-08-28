import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminMapStreamBuilder extends StatelessWidget {
  final Stream<Marker?> markerStream;
  final CameraPosition initialCameraPosition;

  const AdminMapStreamBuilder({
    super.key,
    required this.markerStream,
    required this.initialCameraPosition,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Marker?>(
      stream: markerStream,
      builder: (context, snapshot) {
        Set<Marker> currentMarkers = {};
        if (snapshot.hasData) {
          currentMarkers = {snapshot.data!};
        } else if (snapshot.hasError) {
          print('Error in marker stream: ${snapshot.error}');
        }

        return GoogleMap(
          initialCameraPosition: initialCameraPosition,
          markers: currentMarkers,
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
        );
      },
    );
  }
}
