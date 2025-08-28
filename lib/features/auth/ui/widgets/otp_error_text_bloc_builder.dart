import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:badry_flutter_app/features/auth/logic/verification_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpErrorTextBlocBuilder extends StatelessWidget {
  const OtpErrorTextBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationCodeCubit, AuthState>(
      builder: (context, state) {
        return state.maybeWhen(
          otpValidationError: (error) {
            return Text(error!, style: TextStyles.font14RedRegular);
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
