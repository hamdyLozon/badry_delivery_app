import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/gps_disabled_widget.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DriverMapBlocBuilder extends StatelessWidget {
  DriverMapBlocBuilder({super.key});

  Set<Marker> _markers = {};
  bool? checkGpsStatus;

  // LatLng _initialCameraPosition = const LatLng(31.7683, 35.2137);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TripCubit>();

    return BlocBuilder<TripCubit, TripState>(
      buildWhen: (previous, current) =>
          current is Loading ||
          current is Loaded ||
          current is UpdatePolylinesOnLocationUpdate ||
          current is CheckGpsStatus ||
          current is Error,
      builder: (context, state) {
        if (state is UpdatePolylinesOnLocationUpdate) {
          // _initialCameraPosition = LatLng(state.currentDriverLocation!.latitude,
          //     state.currentDriverLocation!.longitude);
          _markers.clear();
          // _markers.add(Marker(
          //   markerId: const MarkerId('driver_location'),
          //   position: LatLng(state.currentDriverLocation!.latitude,
          //       state.currentDriverLocation!.longitude),
          //   infoWindow: const InfoWindow(title: 'Driver Location'),
          // ));

          if (state.tripStatusResponse!.data != null &&
              state.tripStatusResponse!.data!.accepted != 4) {
            _markers.add(Marker(
              markerId: const MarkerId('client_location'),
              position: LatLng(
                  double.parse(state.tripStatusResponse!.data!.latFrom!),
                  double.parse(state.tripStatusResponse!.data!.lonFrom!)),
              infoWindow: const InfoWindow(title: 'Client Location'),
            ));
            _markers.add(Marker(
              markerId: const MarkerId('destination_location'),
              position: LatLng(
                  double.parse(state.tripStatusResponse!.data!.latTo!),
                  double.parse(state.tripStatusResponse!.data!.lonTo!)),
              infoWindow: const InfoWindow(title: 'Destination'),
            ));
          }
        } else {
          _markers = {};
        }

        state.whenOrNull(
          checkGpsStatus: (checkGpsStatus) {
            this.checkGpsStatus = checkGpsStatus;
          },
        );

        if (state is Initial || state is Loading) {
          return const Center(
            child: CircularProgressIndicator(
              color: ColorsManager.appPrimaryColor,
            ),
          );
        }
        if (checkGpsStatus!) {
          return Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                      cubit.currentDriverLocation!.latitude,
                      cubit.currentDriverLocation!
                          .longitude), // Default initial position
                  zoom: 15,
                ),
                onMapCreated: (GoogleMapController controller) {
                  cubit.setMapController(controller);
                },
                markers: _markers,
                polylines: context.read<TripCubit>().polylines,
                myLocationEnabled:
                    true, // Shows blue dot (requires permissions)
                myLocationButtonEnabled:
                    true, // Button to center on user location
              ),
              if (state is Loading)
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.3),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.appPrimaryColor,
                      ),
                    ),
                  ),
                ),
            ],
          );
        } else {
          return GpsDisabledWidget();
        }
      },
    );
  }
}
