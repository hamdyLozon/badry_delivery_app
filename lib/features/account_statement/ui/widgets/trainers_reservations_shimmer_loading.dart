import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class TrainersReservationsShimmerLoading extends StatelessWidget {
  const TrainersReservationsShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, __) => const TrainersReservationsShimmerItem(),
    );
  }
}

class TrainersReservationsShimmerItem extends StatelessWidget {
  const TrainersReservationsShimmerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[800]!,
        highlightColor: Colors.grey[700]!,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Name and Price row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _shimmerBox(width: 100, height: 14),
                _shimmerBox(width: 80, height: 14),
              ],
            ),
            const SizedBox(height: 16),
            // Expandable content (placeholder list)
            Column(
              children: List.generate(3, (_) => _shimmerDetailRow()),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: _shimmerBox(width: 90, height: 14),
            ),
            const SizedBox(height: 14),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 50),
              height: 1,
              width: double.infinity,
              color: Colors.grey[700],
            ),
          ],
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

  Widget _shimmerDetailRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(4, (_) => _shimmerBox(width: 60, height: 14)),
      ),
    );
  }
}
