import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/list_of_time_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListOfTimesWidget extends StatefulWidget {
  final DaysAndTimeResponse daysAndTimeResponse;
  final List<TrainerSchedules> trainerSchedules;
  const ListOfTimesWidget({
    super.key,
    required this.daysAndTimeResponse,
    required this.trainerSchedules,
  });

  @override
  State<ListOfTimesWidget> createState() => _ListOfTimesWidgetState();
}

class _ListOfTimesWidgetState extends State<ListOfTimesWidget> {
  @override
  void initState() {
    super.initState();
    context.read<TrainerCubit>().selectedTimesPerDay = {};
  }

  @override
  Widget build(BuildContext context) {
    TrainerCubit trainerCubit = context.read<TrainerCubit>();
    // all list have the smae day
    int selectedDayId = widget.trainerSchedules[0].dayId!;

    // If there are no times reserved for this day, add an empty list.
    trainerCubit.selectedTimesPerDay.putIfAbsent(selectedDayId, () => []);

    return FutureBuilder(
        future: trainerCubit.getUserRole(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return ListOfTimesShimmer();
          }
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: widget.daysAndTimeResponse.data.map((daysAndTimeData) {
              bool? isAvailable;
              bool? isSelected;

              if (snapshot.data == UserRole.trainerClient) {
                isAvailable = widget.trainerSchedules.any(
                  (trainerSchedules) {
                    return trainerSchedules.available == 1;
                  },
                );
                isSelected = trainerCubit.selectedTimesPerDay[selectedDayId]!
                    .contains(daysAndTimeData.id);
              }

              bool isExistTime = widget.trainerSchedules.any(
                (trainerSchedules) {
                  return trainerSchedules.timeId == daysAndTimeData.id;
                },
              );

              return GestureDetector(
                onTap: () {
                  if (snapshot.data == UserRole.trainerClient) {
                    setState(() {
                      final selectedTimes =
                          trainerCubit.selectedTimesPerDay[selectedDayId]!;

                      if (isSelected!) {
                        trainerCubit.removeSelectionTime(
                            daysAndTimeData, selectedTimes, selectedDayId);
                      } else {
                        if (isExistTime) {
                          trainerCubit.addTime(
                              daysAndTimeData, selectedTimes, selectedDayId);
                        }
                      }

                      trainerCubit.selectedTimesPerDay[selectedDayId] =
                          selectedTimes;
                    });
                  }
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                  width: 145.w,
                  decoration: BoxDecoration(
                    color: snapshot.data == UserRole.trainerClient
                        ? isSelected!
                            ? ColorsManager.amber
                            : ColorsManager.darkerGray
                        : ColorsManager.darkerGray,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: snapshot.data == UserRole.trainerClient
                          ? isAvailable!
                              ? Colors.red
                              : isExistTime
                                  ? ColorsManager.amber
                                  : ColorsManager.cloudGray
                          : isExistTime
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
        });
  }
}
