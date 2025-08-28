import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CancelTrainerReservationBlocListener extends StatelessWidget {
  const CancelTrainerReservationBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainerReservationCubit, TrainerReservationState>(
      listenWhen: (previous, current) {
        return current is ReservationCancelLoading ||
            current is ReservationCancelSuccess ||
            current is ReservationCancelError;
      },
      listener: (context, state) {
        state.whenOrNull(
          cancelReservationLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          cancelReservationSuccess: (authResponse) {
            showSuccessDialog(
                context: context,
                title: authResponse.message,
                buttonName: 'موافق');
                
          },
          cancelReservationError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
