import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ListOfDaysShimmer extends StatelessWidget {
  const ListOfDaysShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          horizontalSpace(6),
          ...List.generate(6, (index) {
            return Container(
              margin: EdgeInsetsDirectional.only(end: 6.w),
              decoration: BoxDecoration(
                color: ColorsManager.ironGray,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade700,
                highlightColor: Colors.grey.shade500,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(vertical: 26.h, horizontal: 40.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
