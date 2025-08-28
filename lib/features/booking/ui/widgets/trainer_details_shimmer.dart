import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class TrainerDetailsShimmer extends StatelessWidget {
  const TrainerDetailsShimmer({super.key});

  Widget shimmerBox({double width = double.infinity, double height = 16}) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        start: 28.w,
        end: 28.w,
        top: 20.h,
      ),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: ColorsManager.ironGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade700,
        highlightColor: Colors.grey.shade500,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  Widget shimmerRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        shimmerBox(width: 80),
        shimmerBox(width: 120),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        shimmerRow(),
        SizedBox(height: 10),
        shimmerRow(),
        SizedBox(height: 10),
        shimmerRow(),
        SizedBox(height: 30),
      ],
    );
  }
}
