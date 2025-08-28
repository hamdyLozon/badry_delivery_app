import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimeTitlesTextWidget extends StatelessWidget {
  const TimeTitlesTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 16.h, start: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اختر الوقت',
            style: TextStyles.font16WhiteBold,
          ),
          verticalSpace(8),
          Row(
            children: [
              Container(
                width: 12.w,
                height: 12.h,
                decoration: BoxDecoration(
                  color: ColorsManager.amber,
                  shape: BoxShape.circle,
                ),
              ),
              horizontalSpace(4),
              Text(
                'متاح للحجز',
                style: TextStyles.font14SilverGrayMedium,
              ),
              horizontalSpace(18),
              Container(
                width: 12.w,
                height: 12.h,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
              horizontalSpace(4),
              Text(
                'محجوز',
                style: TextStyles.font14SilverGrayMedium,
              ),
            ],
          ),
          verticalSpace(10),
        ],
      ),
    );
  }
}
