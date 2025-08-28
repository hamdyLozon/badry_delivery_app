import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class NotificationDetailsForDriver extends StatelessWidget {
  const NotificationDetailsForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsetsDirectional.only(end: 8.w),
              child: SvgPicture.asset(
                'assets/images/ic_amber_circle.svg',
                width: 20.r,
                height: 20.r,
              ),
            ),
            horizontalSpace(10),
            Text(
              'عنوانك الحالي',
              style: TextStyles.font14OfLightSilverMedium,
            ),
          ],
        ),
        Padding(
          padding: EdgeInsetsDirectional.only(start: 7.5.w),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/images/ic_line.svg',
                width: 40.r,
                height: 30.r,
              ),
              horizontalSpace(20),
              Expanded(
                child: Container(
                  margin: EdgeInsetsDirectional.only(end: 30.h),
                  width: double.infinity,
                  height: 1.h,
                  color: ColorsManager.mediumLightGray,
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Container(
              padding: EdgeInsetsDirectional.only(end: 8.w),
              child: SvgPicture.asset(
                'assets/images/ic_pin.svg',
                width: 20.r,
                height: 20.r,
              ),
            ),
            horizontalSpace(10),
            Text(
              'شارع 123 في الصفاح',
              style: TextStyles.font14OfLightSilverMedium,
            ),
          ],
        ),
        verticalSpace(15.h),
      ],
    );
  }
}
