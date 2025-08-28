import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_cubit.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerScheduleDeletionBlocListener extends StatelessWidget {
  const TrainerScheduleDeletionBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainerSchedulesCubit, TrainerSchedulesState>(
      listenWhen: (previous, current) {
        return current is TrainerScheduleDeletionLoading ||
            current is TrainerScheduleDeletionSuccess ||
            current is TrainerScheduleDeletionError;
      },
      listener: (context, state) {
        state.whenOrNull(
          deleteTrainerScheduleLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          deleteTrainerScheduleSuccess: (authResponse) {
            // context
            //     .read<TrainerSchedulesCubit>()
            //     .emitGetTrainerScheduleStates();
            context.pop();
          },
          getTrainerScheduleError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
