import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriversHeader extends StatelessWidget {
  const DriversHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 60.w,
            height: 6.h,
            margin: EdgeInsets.only(bottom: 16.h, top: 10.h),
            decoration: BoxDecoration(
              color: ColorsManager.moreLightGray,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        ),
        Text(
          'أقرب السائقين',
          style: TextStyles.font16MediumlittleDarkGraySemiBold,
        ),
        verticalSpace(8),
      ],
    );
  }
}
