import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllTimesListWidget extends StatefulWidget {
  final List<TrainerSchedule>? trainerSchedulesList;
  final DaysAndTimeResponse daysAndTimeResponse;
  const AllTimesListWidget({
    super.key,
    required this.daysAndTimeResponse,
    this.trainerSchedulesList,
  });

  @override
  State<AllTimesListWidget> createState() => _ListOfTimesWidgetState();
}

class _ListOfTimesWidgetState extends State<AllTimesListWidget> {

  @override
  Widget build(BuildContext context) {
    TrainerSelectionScheduleCubit trainerCubit =
        context.read<TrainerSelectionScheduleCubit>();
    // all list have the smae day
    int selectedDayId = trainerCubit.selectedDay!.id;

    // If there are no times reserved for this day, add an empty list.
    trainerCubit.selectedTimesPerDay.putIfAbsent(selectedDayId, () => []);

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: widget.daysAndTimeResponse.data.map((daysAndTimeData) {
        bool isSelected = trainerCubit.selectedTimesPerDay[selectedDayId]!
            .contains(daysAndTimeData.id);

        bool isNotAvailable = false;
        if (widget.trainerSchedulesList != null) {
          isNotAvailable = widget.trainerSchedulesList!.any(
            (trainerSchedules) {
              return trainerSchedules.time!.id == daysAndTimeData.id;
            },
          );
        }

        return GestureDetector(
          onTap: () {
            setState(() {
              final selectedTimes =
                  trainerCubit.selectedTimesPerDay[selectedDayId]!;

              if (isSelected) {
                trainerCubit.removeSelectionTime(
                    daysAndTimeData, selectedTimes, selectedDayId);
              } else {
                if (!isNotAvailable) {
                  trainerCubit.addTime(
                      daysAndTimeData, selectedTimes, selectedDayId);
                }
              }

              trainerCubit.selectedTimesPerDay[selectedDayId] = selectedTimes;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
            width: 145.w,
            decoration: BoxDecoration(
              color:
                  isSelected ? ColorsManager.amber : ColorsManager.darkerGray,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: isNotAvailable
                    ? Colors.red
                    : isSelected
                        ? ColorsManager.amber
                        : ColorsManager.cloudGray,
                width: 2.w,
              ),
            ),
            child: Text(
              daysAndTimeData.time ?? '',
              textAlign: TextAlign.center,
              style: TextStyles.font16CloudGrayMedium,
            ),
          ),
        );
      }).toList(),
    );
  }
}
