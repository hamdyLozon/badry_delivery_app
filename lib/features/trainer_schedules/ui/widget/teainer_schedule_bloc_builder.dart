import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_cubit.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_state.dart';
import 'package:badry_flutter_app/features/trainer_schedules/ui/widget/schedule_item_shimmer_loading.dart';
import 'package:badry_flutter_app/features/trainer_schedules/ui/widget/schedule_list_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeainerScheduleBlocBuilder extends StatelessWidget {
  const TeainerScheduleBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerSchedulesCubit, TrainerSchedulesState>(
      buildWhen: (previous, current) =>
          current is TrainerScheduleLoading ||
          current is TrainerScheduleSuccess ||
          current is TrainerScheduleError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerScheduleLoading: () => ScheduleItemShimmerLoading(),
          getTrainerScheduleSuccess: (trainerScheduleReponse) {
            if (trainerScheduleReponse.data.isEmpty) {
              Center(
                child: Text(
                  textAlign: TextAlign.center,
                  'لا يوجد مواعيد',
                  style: TextStyles.font16WhiteBold,
                ),
              );
            }
            return ScheduleListBuilder(
              trainerScheduleList: trainerScheduleReponse.data,
            );
          },
          getTrainerScheduleError: (apiErrorModel) {
            return Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.h),
              child: Center(
                child: Text(
                  textAlign: TextAlign.center,
                  apiErrorModel.getAllErrorMessages(),
                  style: TextStyles.font16WhiteBold,
                ),
              ),
            );
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
