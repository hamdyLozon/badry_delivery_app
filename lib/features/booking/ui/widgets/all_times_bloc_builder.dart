import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_state.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_time_shimmer.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_times_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllTimesBlocBuilder extends StatelessWidget {
  final List<TrainerSchedules> trainerSchedules;
  const AllTimesBlocBuilder({super.key, required this.trainerSchedules});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerCubit, TrainerState>(
      buildWhen: (previous, current) =>
          current is AllTimesLoading ||
          current is AllTimesSuccess ||
          current is AllTimesError,
      builder: (context, state) {
        return state.maybeWhen(
          getAllTimesLoading: () => ListOfTimesShimmer(),
          getAllTimesSuccess: (daysAndTimeResponse) => ListOfTimesWidget(
            daysAndTimeResponse: daysAndTimeResponse,
            trainerSchedules: trainerSchedules,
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
