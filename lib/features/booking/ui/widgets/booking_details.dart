import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/all_days_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingDetails extends StatelessWidget {
  final UserRole userRole;
  final List<TrainerSchedules> trainerSchedulesList;
  const BookingDetails(
      {super.key, required this.trainerSchedulesList, required this.userRole});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: 20.h),
          child: Text(
            userRole != UserRole.admin ? 'احجز موعد' : 'مواعيد العمل  ',
            style: TextStyles.font16WhiteBold,
          ),
        ),
        verticalSpace(16),
        AllDaysBlocBuilder(
          trainerSchedulesList: trainerSchedulesList,
        ),
        verticalSpace(22),
      ],
    );
  }
}
