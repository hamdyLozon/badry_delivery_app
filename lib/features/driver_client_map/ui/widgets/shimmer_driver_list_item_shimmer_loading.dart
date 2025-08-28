import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerDriverListItemShimmerLoading extends StatelessWidget {
  const ShimmerDriverListItemShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 1.0,
      expand: false,
      builder: (BuildContext context, ScrollController scrollController) =>
          ListView.builder(
              itemCount: 8,
              controller: scrollController,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(vertical: 6.h),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      _buildShimmerItem(
                        child: Container(
                          width: 60,
                          height: 60,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      horizontalSpace(15),
                      // Details Placeholder
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildShimmerItem(
                              child: Container(
                                height: 14.h,
                                width: 120.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      10.r,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            verticalSpace(8),
                            _buildShimmerItem(
                              child: Container(
                                height: 12.h,
                                width: 160.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      10.r,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            verticalSpace(8),
                            _buildShimmerItem(
                              child: Container(
                                height: 12.h,
                                width: 80.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      10.r,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      horizontalSpace(10),
                      // Meta Info Placeholder
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildShimmerItem(
                            child: Container(
                              height: 12.h,
                              width: 50.w,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(
                                    10.r,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          verticalSpace(8),
                          _buildShimmerItem(
                            child: Container(
                              height: 12.h,
                              width: 50.w,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(
                                    10.r,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          verticalSpace(8),
                          _buildShimmerItem(
                            child: Container(
                              height: 12.h,
                              width: 50.w,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(
                                    10.r,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
    );
  }

  Widget _buildShimmerItem({required Widget child}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: child,
    );
  }
}
