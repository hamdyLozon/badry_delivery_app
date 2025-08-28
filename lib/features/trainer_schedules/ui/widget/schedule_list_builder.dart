import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_schedules/ui/widget/schedule_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleListBuilder extends StatelessWidget {
  final List<TrainerSchedule> trainerScheduleList;
  const ScheduleListBuilder({
    super.key,
    required this.trainerScheduleList,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: trainerScheduleList.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsDirectional.only(top: 16.h),
          child: ScheduleItemWidget(
            trainerSchedule: trainerScheduleList[index],
          ),
        );
      },
    );
  }
}
