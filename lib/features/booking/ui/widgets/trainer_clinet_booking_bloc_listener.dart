import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerClinetBookingBlocListener extends StatelessWidget {
  const TrainerClinetBookingBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainerCubit, TrainerState>(
      listenWhen: (previous, current) =>
          current is TrainerClinetBookingLoading ||
          current is TrainerClinetBookingSuccess ||
          current is TrainerClinetBookingError,
      listener: (context, state) {
        state.whenOrNull(
          bookingTrainerClinetLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          bookingTrainerClinetSuccess: (bookingTrainerCliantResponse) {
            context.pop();
            showSuccessDialog(
                title: bookingTrainerCliantResponse.message!,
                context: context,
                buttonName: 'موافق');
          },
          bookingTrainerClinetError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: SizedBox.shrink(),
    );
  }
}
