import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/widgets/all_times_for_trainer_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllDaysListWidget extends StatefulWidget {
  final DaysAndTimeResponse daysAndTimeResponse;
  final List<TrainerSchedule>? trainerSchedulesList;
  const AllDaysListWidget({
    super.key,
    required this.daysAndTimeResponse,
    this.trainerSchedulesList,
  });

  @override
  State<AllDaysListWidget> createState() => _ListOfDaysWidgetState();
}

class _ListOfDaysWidgetState extends State<AllDaysListWidget> {
  @override
  Widget build(BuildContext context) {
    TrainerSelectionScheduleCubit trainerCubit =
        context.read<TrainerSelectionScheduleCubit>();
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...widget.daysAndTimeResponse.data.map((daysAndTimeData) {
                bool isSelected =
                    trainerCubit.selectedDays.contains(daysAndTimeData);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        if (trainerCubit.selectedDays.last == daysAndTimeData) {
                          trainerCubit.removeSelectionDay(daysAndTimeData,
                              widget.trainerSchedulesList ?? []);
                        } else {
                          trainerCubit.addTheDayAtTheEndOfTheList(
                              daysAndTimeData,
                              widget.trainerSchedulesList ?? []);
                        }
                      } else {
                        trainerCubit.addDay(
                            daysAndTimeData, widget.trainerSchedulesList ?? []);
                      }
                    });
                  },
                  child: Container(
                    width: 98.w,
                    margin: EdgeInsetsDirectional.only(end: 6.w),
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? ColorsManager.amber
                          : ColorsManager.darkerGray,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isSelected
                            ? ColorsManager.amber
                            : ColorsManager.cloudGray,
                        width: 2.w,
                      ),
                    ),
                    child: Text(
                      daysAndTimeData.day ?? '',
                      textAlign: TextAlign.center,
                      style: TextStyles.font16CloudGrayMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        trainerCubit.selectedDay != null
            ? Padding(
                padding: EdgeInsetsDirectional.only(top: 30.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'اختر الوقت',
                      style: TextStyles.font16WhiteBold,
                    ),
                    AllTimesForTrainerBlocBuilder(
                      trainerSchedulesList: trainerCubit.trainerSchedules,
                    ),
                  ],
                ),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
