import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoleSelectionWidget extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onNextDelivery;
  const RoleSelectionWidget({super.key, required this.onNext, required this.onNextDelivery});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomButton(
          onPressed: () {
            onNextDelivery();
            context.read<RegisterCubit>().roleID = 4;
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
            'توصيل',
            style: TextStyles.font17AmberBold,
          ),
        ),
        verticalSpace(22.h),
        CustomButton(
          minWidth: double.infinity,
          onPressed: onNext,
          shapeBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            'تجربة قيادة',
            style: TextStyles.font17DarkGrayBold,
          ),
        ),
        verticalSpace(40.h),
      ],
    );
  }
}
