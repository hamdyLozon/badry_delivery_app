import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationAcceptRefuseButtonsWidget extends StatelessWidget {
  final void Function() onPressedAccept;
  final String acceptText;
  final void Function() onPressedRefuse;
  final String refuseText;
  final Color? acceptButtonColor;
  const NotificationAcceptRefuseButtonsWidget(
      {super.key,
      required this.onPressedAccept,
      required this.onPressedRefuse,
      required this.acceptText,
      required this.refuseText,
      this.acceptButtonColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
            child: CustomButton(
              elevation: 0,
              onPressed: onPressedAccept,
              shapeBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Text(
                acceptText,
                style: TextStyles.font14DarkGrayBold,
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
            child: CustomButton(
              onPressed: onPressedRefuse,
              elevation: 0,
              color: acceptButtonColor ?? ColorsManager.ironGray,
              shapeBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
                side: BorderSide(
                  color: ColorsManager.appPrimaryColor,
                  width: 2,
                ),
              ),
              child: Text(
                refuseText,
                style: TextStyles.font14AmberBold,
              ),
            ),
          ),
        )
      ],
    );
  }
}
