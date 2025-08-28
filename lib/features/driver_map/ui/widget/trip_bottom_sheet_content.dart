import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/accepted_trip_bottom_sheet.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/driver_finish_reservation_dialog.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/location_picker_sheet.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/pending_request_bottom_sheet.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/started_trip_bottom_sheet.dart';
import 'package:badry_flutter_app/features/location_map/data/model/save_location_body_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../logic/trip_cubit.dart';
import '../../logic/trip_state.dart';

class TripBottomSheetContent extends StatelessWidget {
  final TripState state;
  final LatLng? pickedLocationForSave;

  const TripBottomSheetContent(
      {super.key, required this.state, this.pickedLocationForSave});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TripCubit>();

    return Container(
      margin: const EdgeInsets.only(top: 50),
      decoration: BoxDecoration(
        color: Theme.of(context).canvasColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: state.maybeWhen(
        loaded: (response, locationModel, _) {
          if (response?.data == null || response!.data!.accepted == 4) {
            return LocationPickerSheet(
              address: locationModel!.address,
              onPressed: () {
                cubit.saveLocation(SaveLocationBodyRequest(
                  latitude: locationModel.latitude,
                  longitude: locationModel.longitude,
                ));
                Navigator.pop(context);
              },
            );
          } else {
            return FutureBuilder(
              future: cubit.getAddressFromLatLng(
                LatLng(
                  double.parse(response.data!.latFrom!),
                  double.parse(response.data!.lonFrom!),
                ),
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                      child: Center(
                    child: CircularProgressIndicator(
                      color: ColorsManager.appPrimaryColor,
                    ),
                  ));
                } else if (snapshot.hasError || !snapshot.hasData) {
                  return const Center(child: Text("فشل تحميل العنوان"));
                }

                final locationModel = snapshot.data!;

                switch (response.data!.accepted) {
                  case 0: // Pending
                    return PendingRequestBottomSheet(
                      sourceLocation: locationModel.address!,
                      destinationLocation: response.data!.addresstext!,
                      acceptedButtonPressed: () {
                        cubit.acceptTrip(
                            response.data!.id!, response.data!.driverId!);
                      },
                      rejectedButtonPressed: () {
                        cubit.rejectTrip(response.data!.id!);
                      },
                    );
                  case 1: // Accepted
                    return AcceptedTripBottomSheet(
                      sourceLocation: locationModel.address!,
                      destinationLocation: response.data!.addresstext!,
                      startedButtonPressed: () {
                        cubit.startTrip(response.data!.id!);
                        Navigator.pop(context);
                      },
                      canceledButtonPressed: () {
                        cubit.cancelTrip(response.data!.id!);
                        Navigator.pop(context);
                      },
                    );
                  case 2: // Started
                    return StartedTripBottomSheet(
                      sourceLocation: locationModel.address!,
                      destinationLocation: response.data!.addresstext!,
                      finishedButtonPressed: () {
                        showFinishDialog(context, response.data!.id!);
                      },
                    );
                  default:
                    return const SizedBox.shrink();
                }
              },
            );
          }
        },
        orElse: () => const SizedBox.shrink(),
      ),
    );
  }

  void showFinishDialog(BuildContext context, int tripId) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Finish Reservation',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (_, anim1, anim2, child) {
        return DriverFinishReservationDialog(
          context: context,
          anim1: anim1,
          tripId: tripId,
        );
      },
    );
  }
}
