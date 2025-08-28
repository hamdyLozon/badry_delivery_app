import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UnacceptReservationBlocListener extends StatelessWidget {
  const UnacceptReservationBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationCubit, NotificationState>(
      listenWhen: (previous, current) {
        return current is UnacceptReservationLoading ||
            current is UnacceptReservationSuccess ||
            current is UnacceptReservationError;
      },
      listener: (context, state) {
        state.whenOrNull(
          unacceptReservationLoading: () {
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
          unacceptReservationSuccess: (response) {
            showSuccessDialog(
                context: context,
                title: response.message!,
                buttonName: 'موافق');
          },
          unacceptReservationError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
