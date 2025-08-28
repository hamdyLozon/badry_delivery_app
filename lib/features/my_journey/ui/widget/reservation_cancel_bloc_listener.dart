import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReservationCancelBlocListener extends StatelessWidget {
  final Widget child;
  const ReservationCancelBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReservationCubit, ReservationState>(
      listenWhen: (previous, current) =>
          current is ReservationCancelLoading ||
          current is ReservationCancelSuccess ||
          current is ReservationCancelError,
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
          cancelReservationSuccess: (reservationsResponse) {
            showSuccessDialog(
                context: context,
                title: reservationsResponse.message,
                buttonName: 'موافق');
            context.read<ReservationCubit>().emitAllReservationsStates();
          },
          cancelReservationError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: child,
    );
  }
}
