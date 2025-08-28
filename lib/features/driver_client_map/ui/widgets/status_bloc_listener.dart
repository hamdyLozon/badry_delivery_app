import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusBlocListener extends StatelessWidget {
  final Widget child;
  const StatusBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<MapCubit, MapState>(
      listenWhen: (previous, current) =>
          current is TripCancelled ||
          current is TripLoading ||
          current is RatingDriver,
      listener: (context, state) {
        state.whenOrNull(
          tripCancelled: (baseResponse) {
            showSuccessDialog(
                context: context,
                title: baseResponse.message!,
                buttonName: 'موافق');
          },
          tripLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          ratingDriverSuccess: (reviewTrainerClientResponse) {
            context.pop();
            showSuccessDialog(
                context: context,
                title: reviewTrainerClientResponse.message!,
                buttonName: 'موافق');
          },
        );
      },
      child: child,
    );
  }
}
