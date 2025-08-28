import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/all_times_bloc_builder.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/time_titles_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListOfDaysWidget extends StatefulWidget {
  final DaysAndTimeResponse daysAndTimeResponse;
  final List<TrainerSchedules> trainerSchedulesList;
  const ListOfDaysWidget({
    super.key,
    required this.daysAndTimeResponse,
    required this.trainerSchedulesList,
  });

  @override
  State<ListOfDaysWidget> createState() => _ListOfDaysWidgetState();
}

class _ListOfDaysWidgetState extends State<ListOfDaysWidget> {
  @override
  Widget build(BuildContext context) {
    TrainerCubit trainerCubit = context.read<TrainerCubit>();
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children:
                List.generate(widget.daysAndTimeResponse.data.length, (index) {
              final daysAndTimeData = widget.daysAndTimeResponse.data[index];
              final isSelected =
                  trainerCubit.selectedDays.contains(daysAndTimeData);

              final isLast =
                  index == widget.daysAndTimeResponse.data.length - 1;
              final isStart = index == 0;

              return Padding(
                padding: EdgeInsetsDirectional.only(
                    end: isLast ? 20.w : 3.w, start: isStart ? 20.w : 3.w),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        if (trainerCubit.selectedDays.last == daysAndTimeData) {
                          trainerCubit.removeSelectionDay(
                              daysAndTimeData, widget.trainerSchedulesList);
                        } else {
                          trainerCubit.addTheDayAtTheEndOfTheList(
                              daysAndTimeData, widget.trainerSchedulesList);
                        }
                      } else {
                        trainerCubit.addDay(
                            daysAndTimeData, widget.trainerSchedulesList);
                      }
                    });
                  },
                  child: Container(
                    width: 98.w,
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
                ),
              );
            }),
          ),
        ),
        trainerCubit.trainerSchedules.isNotEmpty
            ? Column(
                children: [
                  TimeTitlesTextWidget(),
                  AllTimesBlocBuilder(
                    trainerSchedules: trainerCubit.trainerSchedules,
                  )
                ],
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
