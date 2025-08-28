import 'package:badry_flutter_app/core/helper/app_regex.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/sign_up_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpFormWidget extends StatelessWidget {
  const SignUpFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<RegisterCubit>().formKey,
      child: Column(
        children: [
          CustomTextFormField(
            hintText: 'الاسم',
            controller: context.read<RegisterCubit>().nameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20.h),
          CustomTextFormField(
            hintText: 'رقم الجوال',
            controller: context.read<RegisterCubit>().mobileNumberController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              } else if (!AppRegex.isPhoneNumberValid(value)) {
                return 'رجاءً ادخل رقم هاتف صحيح';
              } else {
                return null;
              }
            },
          ),
          verticalSpace(20.h),CustomTextFormField(
            hintText: 'البريد الألكتروني',
            controller: context.read<RegisterCubit>().emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              } else if (!AppRegex.isEmailValid(value)) {
                return 'رجاءً ادخل بريد الكتروني صحيح';
              } else {
                return null;
              }
            },
          ),
          verticalSpace(20.h),
          CustomTextFormField(
            hintText: 'المدينة',
            controller: context.read<RegisterCubit>().cityController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20.h),
          CustomTextFormField(
            hintText: 'الحي',
            controller: context.read<RegisterCubit>().regionController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(40.h),
          CustomButton(
            minWidth: double.infinity,
            onPressed: () {
              validateThenDoRegister(context);
            },
            shapeBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Text(
              'التسجيل',
              style: TextStyles.font17DarkGrayBold,
            ),
          ),
          verticalSpace(40.h),
          SignUpBlocListener(),
        ],
      ),
    );
  }

  void validateThenDoRegister(BuildContext context) {
    if (context.read<RegisterCubit>().formKey.currentState!.validate()) {
      context.read<RegisterCubit>().emitRegisterStates();
    }
  }
}
