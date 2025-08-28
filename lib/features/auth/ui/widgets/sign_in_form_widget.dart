import 'package:badry_flutter_app/core/helper/app_regex.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/auth/logic/sign_in_cubit.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/sign_in_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInFormWidget extends StatelessWidget {
  final VoidCallback? onNext;
  const SignInFormWidget({super.key, this.onNext});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignInCubit>().formKey,
      child: Column(
        children: [
          CustomTextFormField(
            hintText: 'رقم الجوال',
            controller: context.read<SignInCubit>().mobileNumberController,
            textInputType: TextInputType.phone,
            validator: (value) {
              // if (value == null || value.isEmpty) {
              //   return 'لا يجب ان يكون الحقل فارغ';
              // } else if (!AppRegex.isPhoneNumberValid(value)) {
              //   return 'رجاءً ادخل رقم هاتف صحيح';
              // } else {
              //   return null;
              // }
            },
          ),
          verticalSpace(40.h),
          CustomButton(
            minWidth: double.infinity,
            onPressed: () {
              validateThenDoSignIn(context);
            },
            shapeBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Text(
              'تسجيل الدخول',
              style: TextStyles.font17DarkGrayBold,
            ),
          ),
          verticalSpace(40.h),
          SignInBlocListener(),
        ],
      ),
    );
  }

  void validateThenDoSignIn(BuildContext context) {
    if (context.read<SignInCubit>().formKey.currentState!.validate()) {
      context.read<SignInCubit>().emitSignInStates();
    }
  }
}
