import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminViewUsersReservationsDataWidget extends StatelessWidget {
  final Widget adminViewUsersReservationsBlocBuilder;
  final bool isTrainer;
  const AdminViewUsersReservationsDataWidget(
      {super.key, required this.adminViewUsersReservationsBlocBuilder, required this.isTrainer});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'العميل',
                  style: TextStyles.font16AmberMedium,
                ),
                Text(
                  'السائق',
                  style: TextStyles.font16AmberMedium,
                ),
                Text(
                  'الساعة',
                  style: TextStyles.font16AmberMedium,
                ),
                Text(
                  isTrainer ? 'اليوم' : 'التاريخ',
                  style: TextStyles.font16AmberMedium,
                ),
                Text(
                  'السعر',
                  style: TextStyles.font16AmberMedium,
                ),
              ],
            ),
          ),
          Container(
            color: ColorsManager.cloudGray,
            width: double.infinity,
            height: 1,
          ),
          Padding(
            padding:
                EdgeInsetsDirectional.only(top: 20.h, start: 20.w, end: 20.w),
            child: adminViewUsersReservationsBlocBuilder,
          ),
        ],
      ),
    );
  }
}
