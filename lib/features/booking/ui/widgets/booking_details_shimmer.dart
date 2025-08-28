import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BookingDetailsShimmer extends StatelessWidget {
  const BookingDetailsShimmer({super.key});

  Widget shimmerBox({double width = double.infinity, double height = 16}) {
    return Container(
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
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  Widget shimmerCircle(double size) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: ColorsManager.ironGray,
        shape: BoxShape.circle,
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade700,
        highlightColor: Colors.grey.shade500,
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        shimmerBox(width: 100, height: 20),
        SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              6,
              (index) => Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: shimmerBox(width: 60, height: 32),
              ),
            ),
          ),
        ),
        SizedBox(height: 22),
        shimmerBox(width: 100, height: 20),
        SizedBox(height: 10),
        Row(
          children: [
            shimmerCircle(12),
            SizedBox(width: 6),
            shimmerBox(width: 80, height: 12),
            SizedBox(width: 18),
            shimmerCircle(12),
            SizedBox(width: 6),
            shimmerBox(width: 60, height: 12),
          ],
        ),
        SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(
            6,
            (index) => shimmerBox(width: 80, height: 36),
          ),
        ),
        SizedBox(height: 30),
        shimmerBox(width: 120, height: 16),
      ],
    );
  }
}

