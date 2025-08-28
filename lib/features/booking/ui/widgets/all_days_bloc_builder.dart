import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_state.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_days_shimmer.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_days_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllDaysBlocBuilder extends StatelessWidget {
  final List<TrainerSchedules> trainerSchedulesList;
  const AllDaysBlocBuilder({super.key, required this.trainerSchedulesList});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerCubit, TrainerState>(
      buildWhen: (previous, current) =>
          current is AllDaysLoading ||
          current is AllDaysSuccess ||
          current is AllDaysError,
      builder: (context, state) {
        return state.maybeWhen(
          getAllDayesLoading: () => ListOfDaysShimmer(),
          getAllDayesSuccess: (daysAndTimeResponse) {
            return ListOfDaysWidget(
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
