import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AcceptReservationBlocListener extends StatelessWidget {
  const AcceptReservationBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationCubit, NotificationState>(
      listenWhen: (previous, current) {
        return current is AcceptReservationLoading ||
            current is AcceptReservationSuccess ||
            current is AcceptReservationError;
      },
      listener: (context, state) {
        state.whenOrNull(
          acceptReservationLoading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          acceptReservationSuccess: (response) {
            showSuccessDialog(
                context: context,
                title: response.message!,
                buttonName: 'موافق');
          },
          acceptReservationError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
