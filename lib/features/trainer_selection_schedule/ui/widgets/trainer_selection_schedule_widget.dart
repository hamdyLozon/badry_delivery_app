import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/widgets/all_days_for_trainer_bloc_builder.dart';
import 'package:flutter/material.dart';

class TrainerSelectionScheduleWidget extends StatelessWidget {
  //final List<TrainerSchedules> trainerSchedulesList;
  const TrainerSelectionScheduleWidget({super.key,});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ادخل الوقت',
          style: TextStyles.font16WhiteBold,
        ),
        verticalSpace(16),
        AllDaysForTrainerBlocBuilder(
          trainerSchedulesList: [],
        ),
        verticalSpace(22),
      ],
    );
  }
}