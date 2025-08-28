import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleItemWidget extends StatelessWidget {
  final TrainerSchedule trainerSchedule;
  const ScheduleItemWidget({super.key, required this.trainerSchedule});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 200.w,
          margin: EdgeInsetsDirectional.only(end: 6.w),
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: ColorsManager.darkerGray,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: ColorsManager.amber,
              width: 2.w,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                trainerSchedule.day!.day ?? '',
                textAlign: TextAlign.center,
                style: TextStyles.font16CloudGrayMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              horizontalSpace(4.w),
              Expanded(
                child: Text(
                  trainerSchedule.time!.time ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyles.font16CloudGrayMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        verticalSpace(8),
        IconButton(
          onPressed: () {
            context
                .read<TrainerSchedulesCubit>()
                .emitDeleteTrainerScheduleStates(trainerSchedule.id);
          },
          icon: Icon(
            Icons.delete_outline,
            color: ColorsManager.cloudGray,
            size: 24.sp,
          ),
        ),
      ],
    );
  }
}
