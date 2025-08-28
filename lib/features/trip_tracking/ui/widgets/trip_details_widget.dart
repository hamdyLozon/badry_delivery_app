import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/features/trip_tracking/ui/widgets/info_item_widget.dart';
import 'package:badry_flutter_app/features/trip_tracking/ui/widgets/location_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TripDetailsWidget extends StatelessWidget {
  const TripDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      margin: EdgeInsetsDirectional.only(top: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocationItemWidget(
            icon: SvgPicture.asset(
              'assets/images/ic_amber_circle.svg',
              width: 20.r,
              height: 20.r,
            ),
            text: 'عنوانك الحالي',
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 15.w),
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
                    width: double.infinity,
                    height: 1.h,
                    color: Colors.grey.shade300,
                  ),
                ),
              ],
            ),
          ),
          LocationItemWidget(
            icon: SvgPicture.asset(
              'assets/images/ic_pin.svg',
              width: 20.r,
              height: 20.r,
            ),
            text: 'شارع 123 في الصفاح',
          ),
          verticalSpace(15.h),
          Container(
            width: double.infinity,
            height: 1.h,
            color: Colors.grey.shade300,
          ),
          verticalSpace(15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                'assets/images/ic_amber_car.svg',
                width: 50.r,
                height: 50.r,
              ),
              InfoItemWidget(
                  text: '\$25.00',
                  icon: Icons.local_taxi_outlined,
                  title: 'المبلغ'),
              InfoItemWidget(text: '2 min', title: 'الوقت'),
              InfoItemWidget(text: '0.2 km', title: 'المسافة'),
            ],
          ),
        ],
      ),
    );
  }
}
