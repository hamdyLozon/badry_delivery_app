import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:badry_flutter_app/features/auth/logic/sign_in_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RolesSetBlocListener extends StatelessWidget {
  const RolesSetBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          setRoleLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          setRoleSuccess: (baseResponse) async {
            context.pop();

            final userData = await SharedPrefHelper.getUser();
            final roleNumber =
                await SharedPrefHelper.getInt(SharedPrefKeys.role);
            if (context.mounted) {
              loginAsDriverOrTrainerIfTheyDoNotCompleteTheRestOfData(
                roleNumber,
                userData!,
                context,
              );
            }
          },
          setRoleError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }

  void loginAsDriverOrTrainerIfTheyDoNotCompleteTheRestOfData(
    int roleNumber,
    AuthData authData,
    BuildContext context,
  ) {
    if (authData.user!.drivingTrainingLicense == null) {
      SharedPrefHelper.setData(SharedPrefKeys.role, authData.role![0]);
      context.pushNamed(
        Routes.identificationPapersScreen,
      );
    } else if (authData.user!.careName == null) {
      context.pushNamed(
        Routes.otherTrainerDataScreen,
      );
    } else {
      loginAsDriverOrTrainerIfTheyDoNotSavePossession(
          roleNumber, authData, context);
    }
  }

  void loginAsDriverOrTrainerIfTheyDoNotSavePossession(
    int roleNumber,
    AuthData authData,
    BuildContext context,
  ) {
    if (UserRole.mapRole(roleNumber) == UserRole.trainer ||
        UserRole.mapRole(roleNumber) == UserRole.driver) {
      if (double.parse(authData.user!.latitude!) == 0 &&
          double.parse(authData.user!.longitude!) == 0) {
        context.pushNamedAndRemoveUntil(
          Routes.mapScreen,
          predicate: (route) => false,
        );
      } else {
        context.pushNamedAndRemoveUntil(
          Routes.homeScreen,
          predicate: (route) => false,
        );
      }
    } else {
      context.pushNamedAndRemoveUntil(
        Routes.homeScreen,
        predicate: (route) => false,
      );
    }
  }
}
