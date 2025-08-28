import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_screen_enum.dart';
import 'package:badry_flutter_app/features/auth/logic/verification_code_cubit.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/otp_error_text_bloc_builder.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/otp_text_field_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/verify_otp_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerifyOtpScreen extends StatelessWidget {
  final int userId;
  final AuthScreenEnum screenType;
  const VerifyOtpScreen(
      {super.key, required this.userId, required this.screenType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context,
          backgroundColor: ColorsManager.appPrimaryColor, title: 'رمز التحقق'),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: ColorsManager.appPrimaryColor,
            padding:
                EdgeInsetsDirectional.only(bottom: 20.h, start: 16.h, top: 6.h),
            child: Text(
              'سيصلك بعد قليل رسالة مكونة من 4 ارقام على بريدك الإلكتروني',
              style: TextStyles.font14MediumDarkGrayMedium,
            ),
          ),
          verticalSpace(100.h),
          Container(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OtpTextFieldWidget(
                  userId: userId,
                ),
                verticalSpace(12.h),
                OtpErrorTextBlocBuilder(),
                verticalSpace(52.h),
                CustomButton(
                  minWidth: double.infinity,
                  onPressed: () {
                    bool isValidate =
                        context.read<VerificationCodeCubit>().validateOtp();
                    if (isValidate) {
                      context
                          .read<VerificationCodeCubit>()
                          .emitVerificationCodeStates(userId);
                    }
                  },
                  child: Text(
                    'التحقق',
                    style: TextStyles.font17DarkGrayBold,
                  ),
                ),
                // TextButton(
                //   onPressed: () {},
                //   child: Text(
                //     'إعادة المحاولة',
                //     style: TextStyles.font14MediumLightGrayMedium,
                //   ),
                // ),
                VerifyOtpBlocListener(
                  screenType: screenType,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
