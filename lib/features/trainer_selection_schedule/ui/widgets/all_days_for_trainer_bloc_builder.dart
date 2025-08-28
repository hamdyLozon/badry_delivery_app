import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_days_shimmer.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_state.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/widgets/all_days_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllDaysForTrainerBlocBuilder extends StatelessWidget {
  final List<TrainerSchedule>? trainerSchedulesList;
  const AllDaysForTrainerBlocBuilder({
    super.key,
    this.trainerSchedulesList,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerSelectionScheduleCubit,
        TrainerSelectionScheduleState>(
      buildWhen: (previous, current) =>
          current is AllDaysLoading ||
          current is AllDaysSuccess ||
          current is AllDaysError,
      builder: (context, state) {
        return state.maybeWhen(
          getAllDayesLoading: () => ListOfDaysShimmer(),
          getAllDayesSuccess: (daysAndTimeResponse) {
            return AllDaysListWidget(
              daysAndTimeResponse: daysAndTimeResponse,
              trainerSchedulesList: trainerSchedulesList,
            );
          },
          getAllDayesError: (apiErrorModel) => SnackBar(
            content: Text(
              apiErrorModel.getAllErrorMessages(),
            ),
          ),
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
