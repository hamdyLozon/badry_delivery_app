import 'package:badry_flutter_app/core/widgets/error_dialog.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class StatusTripBlocListener extends StatelessWidget {
  final Widget child;
  const StatusTripBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TripCubit, TripState>(
      listenWhen: (previous, current) {
        return current is AcceptedTrip ||
            current is UnacceptedTrip ||
            current is StartTrip ||
            current is CancelledTrip ||
            current is EndTrip ||
            current is Error ||
            current is SaveLocation ||
            current is Loading;
      },
      listener: (context, state) {
        state.whenOrNull(
          saveLocation: (baseResponse) {
            Fluttertoast.showToast(
              msg: 'تم حفظ الموقع بنجاح',
            );
          },
          acceptedTrip: (clientRequestOrderResponse) {
            Fluttertoast.showToast(
              msg: clientRequestOrderResponse.message!,
            );
          },
          unacceptedTrip: (baseResponse) {
            Fluttertoast.showToast(
              msg: baseResponse.message!,
            );
          },
          startTrip: (baseResponse) {
            Fluttertoast.showToast(
              msg: baseResponse.message!,
            );
          },
          cancelledTrip: (baseResponse) {
            Fluttertoast.showToast(
              msg: baseResponse.message!,
            );
          },
          endTrip: (baseResponse) {
            Fluttertoast.showToast(
              msg: baseResponse.message!,
            );
          },
          error: (apiErrorModel) {
            ErrorDialog(
                errorMessage: apiErrorModel.message!, buttonText: 'موافق');
          },
        );
      },
      child: child,
    );
  }
}
