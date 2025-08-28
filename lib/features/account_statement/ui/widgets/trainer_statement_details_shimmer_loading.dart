import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class TrainerStatementDetailsShimmerLoading extends StatelessWidget {
  const TrainerStatementDetailsShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      itemBuilder: (context, index) {
        return const TrainerStatementDetailsShimmerItem();
      },
    );
  }
}

class TrainerStatementDetailsShimmerItem extends StatelessWidget {
  const TrainerStatementDetailsShimmerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[700]!,
        highlightColor: Colors.grey[600]!,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (_) {
            return _shimmerBox(width: 70, height: 16);
          }),
        ),
      ),
    );
  }

  Widget _shimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

