import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_screen_enum.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:badry_flutter_app/features/auth/logic/verification_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyOtpBlocListener extends StatelessWidget {
  final AuthScreenEnum screenType;

  const VerifyOtpBlocListener({super.key, required this.screenType});

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerificationCodeCubit, AuthState>(
      listenWhen: (previous, current) =>
          current is VerificationLoading ||
          current is VerificationSuccess ||
          current is VerificationError,
      listener: (context, state) {
        state.whenOrNull(
          sendVerificationCodeLoading: () {
            showDialog(
              context: context,
              builder: (_) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          sendVerificationCodeSuccess: (authResponse) {
            context.pop();

            if (screenType == AuthScreenEnum.signUp) {
              _handleSignUpNavigation(context, authResponse);
            } else if (screenType == AuthScreenEnum.signIn) {
              _handleSignInNavigation(context, authResponse);
            }
          },
          sendVerificationCodeError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }

  void _handleSignUpNavigation(
      BuildContext context, AuthResponse authResponse) {
    final role = authResponse.data.roleNumber;
    if (role == 2 || role == 4) {
      context.pushNamed(Routes.homeScreen);
    } else {
      context.pushNamed(Routes.identificationPapersScreen);
    }
  }

  void _handleSignInNavigation(
      BuildContext context, AuthResponse authResponse) {
    final roles = authResponse.data.role!;
    final user = authResponse.data.user!;

    if (roles.length > 1) {
      context.pushNamed(Routes.signInScreen, arguments: {
        ConstantString.rolesNumber: roles,
      });
      return;
    }

    final role = roles.first;
    SharedPrefHelper.setData(SharedPrefKeys.role, role);

    final isTrainerOrDriver =
        role == UserRole.mapRoleNumber(UserRole.trainer) ||
            role == UserRole.mapRoleNumber(UserRole.driver);

    if (isTrainerOrDriver) {
      if (user.drivingTrainingLicense == null) {
        context.pushNamed(Routes.identificationPapersScreen);
      } else if (user.careName == null) {
        context.pushNamed(Routes.otherTrainerDataScreen);
      } else {
        pushToNextScreen(authResponse.data, context);
      }
    } else {
      pushToNextScreen(authResponse.data, context);
    }
  }

  void pushToNextScreen(AuthData authData, BuildContext context) {
    final role = UserRole.mapRole(authData.role!.first);

    final lat = double.tryParse(authData.user?.latitude ?? '0') ?? 0;
    final lng = double.tryParse(authData.user?.longitude ?? '0') ?? 0;

    final needsLocation = role == UserRole.trainer || role == UserRole.driver;

    if (needsLocation && lat == 0 && lng == 0) {
      context.pushNamed(Routes.mapScreen);
    } else {
      context.pushNamed(Routes.homeScreen);
    }
  }
}
