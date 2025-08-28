import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class AdminViewUsersShimmerLoading extends StatelessWidget {
  const AdminViewUsersShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 6,
      padding: EdgeInsets.symmetric(vertical: 12.h),
      itemBuilder: (context, index) {
        return Container(
          alignment: AlignmentDirectional.topCenter,
          margin: EdgeInsetsDirectional.only(
            start: 20.w,
            end: 20.w,
            bottom: 12.h,
          ),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: ColorsManager.ironGray,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[600]!,
            highlightColor: Colors.grey[500]!,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60.w,
                      height: 60.w,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    horizontalSpace(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _shimmerBar(width: 100.w, height: 14.h),
                          verticalSpace(10),
                          _shimmerBar(width: 140.w, height: 14.h),
                          verticalSpace(8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _shimmerBar(width: 80.w, height: 14.h),
                              _shimmerCircle(size: 24.w),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _shimmerBar({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  Widget _shimmerCircle({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey[900],
        shape: BoxShape.circle,
      ),
    );
  }
}
