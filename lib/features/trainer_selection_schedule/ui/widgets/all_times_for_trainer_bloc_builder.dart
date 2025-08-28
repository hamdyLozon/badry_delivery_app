import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_time_shimmer.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_state.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/widgets/all_times_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllTimesForTrainerBlocBuilder extends StatelessWidget {
  final List<TrainerSchedule>? trainerSchedulesList;
  const AllTimesForTrainerBlocBuilder({super.key, this.trainerSchedulesList});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerSelectionScheduleCubit,
        TrainerSelectionScheduleState>(
      buildWhen: (previous, current) =>
          current is AllTimesLoading ||
          current is AllTimesSuccess ||
          current is AllTimesError,
      builder: (context, state) {
        return state.maybeWhen(
          getAllTimesLoading: () => ListOfTimesShimmer(),
          getAllTimesSuccess: (daysAndTimeResponse) => AllTimesListWidget(
            daysAndTimeResponse: daysAndTimeResponse,
            trainerSchedulesList: trainerSchedulesList,
          ),
          getAllTimesError: (apiErrorModel) {
            return Center(child: Text(apiErrorModel.getAllErrorMessages()));
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
