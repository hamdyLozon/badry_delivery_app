import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LastUpdatedWidget extends StatelessWidget {
  const LastUpdatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: const Color(0xFFFFCE00).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child:  Text(
          'آخر تحديث: 20 مايو 2025',
          style:  TextStyles.font14VeryDarkGrayMedium,
        ),
      ),
    );
  }
}