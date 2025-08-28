import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ScheduleItemShimmerLoading extends StatelessWidget {
  const ScheduleItemShimmerLoading({super.key});

  Widget _shimmerBox({
    required double width,
    required double height,
    double borderRadius = 8,
    Color? baseColor,
    Color? highlightColor,
    Color? boxColor,
  }) {
    return Shimmer.fromColors(
      baseColor: baseColor ?? Colors.grey.shade800,
      highlightColor: highlightColor ?? Colors.grey.shade600,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: boxColor ?? Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 15,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsDirectional.only(top: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey.shade800,
                highlightColor: Colors.grey.shade600,
                child: Container(
                  width: 190.w,
                  margin: EdgeInsetsDirectional.only(end: 6.w),
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: Colors.grey.shade600,
                      width: 2.w,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _shimmerBox(width: 60.w, height: 14.h),
                      horizontalSpace(8.w),
                      _shimmerBox(width: 40.w, height: 14.h),
                    ],
                  ),
                ),
              ),
              horizontalSpace(8.w),
              _shimmerBox(
                width: 40.w,
                height: 40.w,
                borderRadius: 100,
                boxColor: Colors.grey.shade700,
              ),
            ],
          ),
        );
      },
    );
  }
}
