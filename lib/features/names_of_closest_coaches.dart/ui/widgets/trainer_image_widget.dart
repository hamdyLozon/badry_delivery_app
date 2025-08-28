import 'package:badry_flutter_app/core/networking/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerImageWidget extends StatelessWidget {
  final String image;
  const TrainerImageWidget({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: ClipOval(
        child: SizedBox.fromSize(
          size: Size.fromRadius(16.r),
          child: Image.network(
            '${ApiConstants.apiBaseUrl}public/$image',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
