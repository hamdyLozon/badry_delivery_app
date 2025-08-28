import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class JourneyItemShimmerLoading extends StatelessWidget {
  const JourneyItemShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(
            vertical: 8.h,
            horizontal: 24.w,
          ),
          padding: EdgeInsets.symmetric(
            vertical: 20.h,
            horizontal: 24.w,
          ),
          decoration: BoxDecoration(
            color: ColorsManager.ironGray, 
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade700,
            highlightColor: Colors.grey.shade500,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                4,
                (index) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: Container(
                    width: double.infinity,
                    height: 14.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

