import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerReservationTabButton extends StatelessWidget {
  const TrainerReservationTabButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(8.r)),
      child: Container(
        height: 40.h,
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          color: ColorsManager.mediumGray60,
        ),
        child: TabBar(
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            color: ColorsManager.amber,
            borderRadius: BorderRadius.all(Radius.circular(8.r)),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: ColorsManager.veryDarkGray,
          tabs: [
            Tab(
              child: Text(
                'الكل',
                style: TextStyles.font16Medium,
              ),
            ),
            Tab(
              child: Text(
                'المنتهية',
                style: TextStyles.font16Medium,
              ),
            ),
            Tab(
              child: Text(
                'القادمة',
                style: TextStyles.font16Medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
