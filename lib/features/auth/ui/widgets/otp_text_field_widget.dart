import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/logic/verification_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OtpTextFieldWidget extends StatefulWidget {
  final int userId;

  const OtpTextFieldWidget({super.key, required this.userId});

  @override
  State<OtpTextFieldWidget> createState() => _OtpTextFieldWidgetState();
}

class _OtpTextFieldWidgetState extends State<OtpTextFieldWidget>
    with CodeAutoFill {
  String? otpCode;

  @override
  void initState() {
    super.initState();
    listenForCode();
  }

  @override
  void codeUpdated() {
    setState(() {
      otpCode = code;
    });

    if (otpCode != null && otpCode!.length == 4) {
      context.read<VerificationCodeCubit>().otp = otpCode!;
      bool isValidate = context.read<VerificationCodeCubit>().validateOtp();
      if (isValidate) {
        context
            .read<VerificationCodeCubit>()
            .emitVerificationCodeStates(widget.userId);
      }
    }
  }

  @override
  void dispose() {
    cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PinFieldAutoFill(
      codeLength: 4,
      currentCode: otpCode,
      decoration: UnderlineDecoration(
        textStyle: TextStyles.font36VeryLightGrayBold,
        colorBuilder: FixedColorBuilder(ColorsManager.appPrimaryColor),
        lineHeight: 3.w,
      ),
      cursor: Cursor(
        color: ColorsManager.appPrimaryColor,
        enabled: true,
        width: 2,
      ),
      onCodeChanged: (code) {
        otpCode = code;
        if (code != null && code.length == 4) {
          context.read<VerificationCodeCubit>().otp = code;
          bool isValidate = context.read<VerificationCodeCubit>().validateOtp();
          if (isValidate) {
            context
                .read<VerificationCodeCubit>()
                .emitVerificationCodeStates(widget.userId);
          }
        }
      },
      onCodeSubmitted: (code) {
        context.read<VerificationCodeCubit>().otp = code;
        bool isValidate = context.read<VerificationCodeCubit>().validateOtp();
        if (isValidate) {
          context
              .read<VerificationCodeCubit>()
              .emitVerificationCodeStates(widget.userId);
        }
      },
    );
  }
}
