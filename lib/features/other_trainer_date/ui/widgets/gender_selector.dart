import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/font_widget_helper.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  _GenderSelectorState createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  @override
  Widget build(BuildContext context) {
  final cubit = context.read<OtherTrainerDataCubit>();
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                cubit.selectedGender = 'male';
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: cubit.selectedGender == 'male'
                    ? ColorsManager.amber
                    : ColorsManager.semiTransparentBlack,
                borderRadius: BorderRadiusDirectional.horizontal(
                    end: Radius.circular(3.r), start: Radius.circular(8.r)),
              ),
              child: Text(
                'ذكر',
                style: TextStyle(
                  color: cubit.selectedGender != 'male'
                      ? ColorsManager.amber
                      : Colors.white,
                  fontSize: 16.sp,
                  fontFamily: 'tajawal',
                  fontWeight: FontWeightHelper.medium,
                ),
              ),
            ),
          ),
        ),
        horizontalSpace(4.h),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                cubit.selectedGender = 'female';
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: cubit.selectedGender == 'female'
                    ? ColorsManager.amber
                    : ColorsManager.semiTransparentBlack,
                borderRadius: BorderRadiusDirectional.horizontal(
                    start: Radius.circular(3.r), end: Radius.circular(8.r)),
              ),
              child: Text(
                'انثى',
                style: TextStyle(
                  color: cubit.selectedGender != 'female'
                      ? ColorsManager.amber
                      : Colors.white,
                  fontSize: 16.sp,
                  fontFamily: 'tajawal',
                  fontWeight: FontWeightHelper.medium,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
