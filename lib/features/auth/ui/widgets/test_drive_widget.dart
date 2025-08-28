import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestDriveWidget extends StatelessWidget {
  final VoidCallback onNext;
  final List<int>? roles;
  const TestDriveWidget({super.key, required this.onNext,this.roles});

  @override
  Widget build(BuildContext context) {
    String? drivingExperienceOrDeliveryDriver;
    if (roles != null) {
      if (roles!.contains(2)) {
        drivingExperienceOrDeliveryDriver = 'عميل تجربة قيادة';
      } else if (roles!.contains(4)) {
        drivingExperienceOrDeliveryDriver = 'سائق توصيل';
      }
    }
    return Column(
      children: [
        CustomButton(
          onPressed: () {
            context.read<RegisterCubit>().roleID = 2;
            onNext();
          },
          color: ColorsManager.darkGray,
          minWidth: double.infinity,
          shapeBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: BorderSide(
              color: ColorsManager.appPrimaryColor,
              width: 2,
            ),
          ),
          child: Text(
            'قائد مركبة',
            style: TextStyles.font17AmberBold,
          ),
        ),
        verticalSpace(22.h),
        CustomButton(
          minWidth: double.infinity,
          onPressed: () {
            context.read<RegisterCubit>().roleID = 3;
            onNext();
          },
          shapeBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            drivingExperienceOrDeliveryDriver ?? 'عميل تجربة قيادة',
            style: TextStyles.font17DarkGrayBold,
          ),
        ),
        verticalSpace(40.h),
      ],
    );
  }
}
