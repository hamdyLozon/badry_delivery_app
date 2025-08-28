import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/widgets/all_days_for_trainer_bloc_builder.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/widgets/trainer_schedule_saving_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerSelectionScheduleScreen extends StatelessWidget {
  final TrainerScheduleReponse? trainerScheduleReponse;
  const TrainerSelectionScheduleScreen(
      {super.key, this.trainerScheduleReponse});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'اختيار الموعد',
          style: TextStyles.font18CloudGrayBold,
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: ColorsManager.darkerGray,
      ),
      body: Padding(
        padding:
            EdgeInsetsDirectional.symmetric(horizontal: 20.h, vertical: 10.w),
        child: Column(
          children: [
            AllDaysForTrainerBlocBuilder(
              trainerSchedulesList: trainerScheduleReponse?.data,
            ),
            verticalSpace(14),
            CustomButton(
              minWidth: double.infinity,
              onPressed: () {
                context
                    .read<TrainerSelectionScheduleCubit>()
                    .emitSaveSelectionTimingStates();
              },
              child: Text(
                'احجز',
                style: TextStyles.font17DarkGrayBold,
              ),
            ),
            TrainerScheduleSavingBlocListener(
              trainerScheduleReponse: trainerScheduleReponse,
            ),
          ],
        ),
      ),
    );
  }
}
