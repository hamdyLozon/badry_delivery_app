import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class TrainerScheduleSavingBlocListener extends StatelessWidget {
  final TrainerScheduleReponse? trainerScheduleReponse;
  const TrainerScheduleSavingBlocListener(
      {super.key, this.trainerScheduleReponse});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainerSelectionScheduleCubit,
        TrainerSelectionScheduleState>(
      listenWhen: (previous, current) =>
          current is TrainerScheduleSelectionLoading ||
          current is TrainerScheduleSelectionSuccess ||
          current is TrainerScheduleSelectionError,
      listener: (context, state) {
        state.whenOrNull(
          saveTrainerTimingLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          saveTrainerTimingSuccess: (bookingTrainerCliantResponse) {
            context.pop();
            if (trainerScheduleReponse != null) {
              // if the trainer come from profile screen
              showSuccessDialog(
                  buttonName: 'موافق',
                  context: context,
                  title: bookingTrainerCliantResponse.message!);
            } else {
              // if the trainer come from other trainer date screen
              context.pushNamed(Routes.mapScreen);
              showToast(bookingTrainerCliantResponse.message!);
            }
          },
          saveTrainerTimingError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: SizedBox.shrink(),
    );
  }

  void showToast(String message) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        textColor: Colors.black,
        fontSize: 16.0,
        fontAsset: 'fonts/tajawal_medium.ttf');
  }
}
