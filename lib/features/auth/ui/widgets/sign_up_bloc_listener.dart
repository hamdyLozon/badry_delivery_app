import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_screen_enum.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpBlocListener extends StatelessWidget {
  const SignUpBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, AuthState>(
      listenWhen: (previous, current) {
        return current is RegisterLoading ||
            current is RegisterSuccess ||
            current is RegisterError;
      },
      listener: (context, state) {
        state.whenOrNull(
          registerLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          registerSuccess: (authResponse) {
            context.pop();
            context.pushNamed(Routes.verifyOtp,
                arguments: {ConstantString.userId : authResponse.data.user!.id , ConstantString.screenType : AuthScreenEnum.signUp});
            // showSuccessDialog(
            //   context: context,
            //   title: 'إنشاء حساب',
            //   description: authResponse.message,
            //   buttonName: 'اكمل',
            // );
            // if (authResponse.data.roleNumber == 2 ||
            //     authResponse.data.roleNumber == 4) {
            //   context.pushNamed(Routes.homeScreen);
            // } else {
            //   context.pushNamed(Routes.identificationPapersScreen);
            // }
          },
          registerError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
