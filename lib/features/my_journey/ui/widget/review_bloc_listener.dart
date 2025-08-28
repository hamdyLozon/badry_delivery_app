import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ReviewBlocListener extends StatelessWidget {
  const ReviewBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReservationCubit, ReservationState>(
      listenWhen: (previous, current) =>
          current is ReviewTrainerClientSuccess ||
          current is ReviewTrainerClientError ||
          current is ReviewTrainerClientLoading,
      listener: (context, state) {
        state.whenOrNull(
          reviewTrainerClientLoading: () {
            context.pop();
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          reviewTrainerClientSuccess: (reviewTrainerClientResponse) {
            context.pop();
            Fluttertoast.showToast(
              msg: reviewTrainerClientResponse.message!,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              textColor: Colors.black,
              fontSize: 16.0,
            );
          },
          reviewTrainerClientError: (apiErrorModel) => showErrorDialog(
            context,
            apiErrorModel.getAllErrorMessages(),
          ),
        );
      },
      child: SizedBox.shrink(),
    );
  }
}
