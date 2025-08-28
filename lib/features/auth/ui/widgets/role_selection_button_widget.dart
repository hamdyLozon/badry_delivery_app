import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoleSelectionButtonWidget extends StatelessWidget {
  final void Function()? onPressed;
  final String buttonTitle;
  const RoleSelectionButtonWidget({super.key,required this.onPressed, required this.buttonTitle});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      onPressed: onPressed,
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
        buttonTitle,
        style: TextStyles.font17AmberBold,
      ),
    );
  }
}
