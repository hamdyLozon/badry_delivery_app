import 'package:badry_flutter_app/features/trip_tracking/logic/trip_tracking_cubit.dart';
import 'package:badry_flutter_app/features/trip_tracking/logic/trip_tracking_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TripTrackingBlocBuilder extends StatelessWidget {
  const TripTrackingBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripTrackingCubit, TripTrackingState>(
      buildWhen: (previous, current) =>
          current is TrackingStarted ||
          current is TrackingError ||
          current is Loading,
      builder: (context, state) {
        return state.maybeWhen(
          trackingStarted: (markers, polylines, currentLocation) => GoogleMap(
            initialCameraPosition: CameraPosition(
              target: currentLocation,
              zoom: 15,
            ),
            markers: markers,
            polylines: polylines,
            myLocationEnabled: false,
            zoomControlsEnabled: false,
            mapType: MapType.normal,
            onMapCreated: (GoogleMapController controller) {
              context.read<TripTrackingCubit>().mapController = controller;
            },
          ),
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
