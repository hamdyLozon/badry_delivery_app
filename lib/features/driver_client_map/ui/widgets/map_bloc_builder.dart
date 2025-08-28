import 'package:badry_flutter_app/core/helper/time_utils.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/gps_disabled_widget.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/pending_status_widget.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/search_modal_bottom_sheet.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/search_trigger_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapBlocBuilder extends StatefulWidget {
  const MapBlocBuilder({super.key});

  @override
  State<MapBlocBuilder> createState() => _MapBlocBuilderState();
}

class _MapBlocBuilderState extends State<MapBlocBuilder> {
  bool? isGpsEnable;

  @override
  Widget build(BuildContext context) {
    LatLng? initPosition;
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        final cubit = context.read<MapCubit>();

        // Determine hint text and selected location text for the trigger field
        String hintText = "موقع البحث...";
        String? selectedLocationText;
        String? driverEta;
        bool showSearchTrigger = true;
        String statusText = "Initializing...";
        TripData? tripData;
        String? lastUpdateText;
        print('state what is : $state');

        state.mapOrNull(
          initial: (_) => statusText = "Initializing...",
          checkingTripStatus: (_) => statusText = "التحقق من حالة الرحلة",
          readyToBook: (s) {
            statusText = "جاهز لحجز رحلة";
            // TODO: Add booking UI elements here if needed
          },
          sourceSelected: (s) {
            hintText = "ابحث عن نقطة الانطلاق";
            selectedLocationText =
                s.sourceLocation.address; // Show selected source
            initPosition =
                LatLng(s.sourceLocation.latitude, s.sourceLocation.longitude);
          },
          selectingDestination: (s) {
            hintText = "ابحث عن نقطة الوصول";
            selectedLocationText =
                s.sourceLocation.address; // Keep showing source here
          },
          destinationSelected: (s) {
            hintText = "ابحث عن نقطة الوصول";
            // Show destination in trigger field once selected?
            selectedLocationText = s.destinationLocation.address;
          },
          routeCalculated: (s) {
            hintText = "تم حساب المسار";
            selectedLocationText =
                s.destinationLocation.address; // Keep showing destination
            showSearchTrigger = false;
          },
          driverEnRoute: (s) {
            hintText = "السائق يصل إلى ${s.eta ?? '-'}";
            selectedLocationText =
                s.driver.name; // Show driver name in trigger field?
            showSearchTrigger = false; // Hide search when driver is en route
            driverEta = s.eta;
          },
          waitingForDriverAcceptance: (s) {
            statusText = "في انتظار موافقة السائق";
            tripData = s.tripData;
            showSearchTrigger = false;
          },
          driverEnRouteToPickup: (s) {
            statusText = "السائق في طريقه إلى الاستلام";
            tripData = s.tripData;
            showSearchTrigger = false;
            lastUpdateText = TimeUtils.timeAgoSinceDate(s.lastUpdateTimestamp);
          },
          tripInProgress: (s) {
            statusText = "الرحلة جارية";
            tripData = s.tripData;
            showSearchTrigger = false;
            lastUpdateText = TimeUtils.timeAgoSinceDate(s.lastUpdateTimestamp);
          },
          error: (_) => hintText = "حدث خطأ",
        );
        state.whenOrNull(
          checkGpsStatus: (isEnabled) {
            isGpsEnable = isEnabled;
          },
        );

        if (state is Initial) {
          return const Center(
            child: CircularProgressIndicator(
              color: ColorsManager.appPrimaryColor,
            ),
          );
        }
        if (isGpsEnable!) {
          return Stack(
            children: [
              // --- Google Map ---
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: initPosition ??
                      LatLng(34.0522, -118.2437), // Default initial position
                  zoom: 12,
                ),
                markers: state.maybeMap(
                  readyToBook: (s) => s.markers,
                  sourceSelected: (s) => s.markers,
                  selectingDestination: (s) => s.markers,
                  destinationSelected: (s) => s.markers,
                  routeCalculated: (s) => s.markers,
                  driverEnRoute: (s) => s.markers,
                  waitingForDriverAcceptance: (s) => s.markers,
                  driverEnRouteToPickup: (s) => s.markers,
                  tripInProgress: (s) => s.markers,
                  orElse: () => {},
                ),
                polylines: state.maybeMap(
                  waitingForDriverAcceptance: (s) => s.polylines,
                  routeCalculated: (s) => s.polylines,
                  driverEnRoute: (s) => s.polylines,
                  driverEnRouteToPickup: (s) => s.polylines,
                  tripInProgress: (s) => s.polylines,
                  orElse: () => {},
                ),
                onMapCreated: (GoogleMapController controller) {
                  cubit.setMapController(controller);
                },
                onTap: (LatLng latLng) {
                  // Tapping map selects location based on context
                  cubit.handleMapTap(latLng);
                },
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 80,
                ),
              ),

              // --- Search Trigger Field Overlay ---
              if (showSearchTrigger)
                Positioned(
                  top: MediaQuery.of(context).padding.top + 10,
                  left: 0,
                  right: 0,
                  child: SearchTriggerField(
                    hintText: hintText,
                    selectedLocationText: selectedLocationText,
                    onTap: () {
                      // Open the Search Modal Bottom Sheet
                      _showModal(
                        context,
                        isEnableSwipeToDismiss: true,
                        (_) => BlocProvider.value(
                          value: cubit,
                          child: const SearchModalBottomSheet(),
                        ),
                      );
                    },
                  ),
                ),
              // --- Driver ETA Display (Conditional) ---
              if (state is DriverEnRoute && driverEta != null)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Material(
                    elevation: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 20),
                      color: Colors.white,
                      child: Text(
                        "السائق يصل في حوالي $driverEta",
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),

              if (state is WaitingForDriverAcceptance ||
                  state is DriverEnRouteToPickup)
                FutureBuilder(
                  future: cubit.getAddressFromLatLng(LatLng(
                      double.parse(tripData!.latFrom!),
                      double.parse(tripData!.lonFrom!))),
                  builder: (context, snapshot) {
                    final address = snapshot.data;
                    if (address == null) {
                      return const SizedBox.shrink();
                    }
                    return Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                        child: PendingStatusWidget(
                          statusText: statusText,
                          lastUpdateText: lastUpdateText,
                          sourceLocation: address,
                          destinationLocation: tripData!.addresstext!,
                          userdata: tripData!.driver,
                          isCancelTripAvailable: true,
                          cancelTrip: () {
                            cubit.cancelTrip(tripData!.id!);
                          },
                        ),
                      ),
                    );
                  },
                ),

              if (state is LoadingLocation)
                const Center(
                  child: CircularProgressIndicator(
                    color: ColorsManager.appPrimaryColor,
                  ),
                ),

              // Status Overlay (Visible when map is shown)
              if (state is TripInProgress)
                FutureBuilder(
                  future: cubit.getAddressFromLatLng(LatLng(
                      double.parse(tripData!.latFrom!),
                      double.parse(tripData!.lonFrom!))),
                  builder: (context, snapshot) {
                    final address = snapshot.data;
                    if (address == null) {
                      return const SizedBox.shrink();
                    }
                    return Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                        child: PendingStatusWidget(
                          statusText: statusText,
                          lastUpdateText: lastUpdateText,
                          sourceLocation: address,
                          destinationLocation: tripData!.addresstext!,
                          userdata: tripData!.driver,
                        ),
                      ),
                    );
                  },
                ),
            ],
          );
        } else {
          return GpsDisabledWidget();
        }

        // return state.maybeWhen(
        //   loadingLocation: () => const Center(
        //     child: CircularProgressIndicator(
        //       color: ColorsManager.appPrimaryColor,
        //     ),
        //   ),
        //   orElse: () {},
        // );
      },
    );
  }

  void _showModal(
    BuildContext context,
    Widget Function(BuildContext) builder, {
    bool isEnableSwipeToDismiss = false,
  }) {
    showModalBottomSheet(
      context: context,
      enableDrag: isEnableSwipeToDismiss,
      backgroundColor: Colors.white,
      builder: builder,
    );
  }
}
