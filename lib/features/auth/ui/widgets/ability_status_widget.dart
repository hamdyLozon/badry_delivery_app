import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AbilityStatusWidget extends StatelessWidget {
  final VoidCallback onNext;
  const AbilityStatusWidget({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomButton(
          onPressed: onNext,
          minWidth: double.infinity,
          child: Text(
            'سليم',
            style: TextStyles.font17DarkGrayBold,
          ),
        ),
        verticalSpace(22.h),
        CustomButton(
          minWidth: double.infinity,
          onPressed: onNext,
          color: ColorsManager.darkGray,
          shapeBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: BorderSide(
              color: ColorsManager.appPrimaryColor,
              width: 2,
            ),
          ),
          child: Text(
            'ذوي احتياجات خاصة',
            style: TextStyles.font17AmberBold,
          ),
        ),
        verticalSpace(40.h),
      ],
    );
  }
}
