import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinishTrainerReservationBlocListener extends StatelessWidget {
  const FinishTrainerReservationBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainerReservationCubit, TrainerReservationState>(
      listenWhen: (previous, current) {
        return current is ReservationFinishLoading ||
            current is ReservationFinishSuccess ||
            current is ReservationFinishError;
      },
      listener: (context, state) {
        state.whenOrNull(
          finishReservationLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          finishReservationSuccess: (authResponse) {
            showSuccessDialog(
                context: context,
                title: authResponse.message!,
                buttonName: 'موافق');
            context.read<TrainerReservationCubit>().priceController.clear();
          },
          finishReservationError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
