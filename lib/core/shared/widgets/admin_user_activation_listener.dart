import 'package:badry_flutter_app/core/shared/logic/activation_user_cubit.dart';
import 'package:badry_flutter_app/core/shared/logic/activation_user_state.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminUserActivationListener extends StatelessWidget {
  const AdminUserActivationListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ActivationUserCubit, ActivationUserState>(
      listenWhen: (previous, current) =>
          current is ToggleUserActivationLoading ||
          current is ToggleUserActivationSuccess ||
          current is ToggleUserActivationError,
      listener: (context, state) {
        state.whenOrNull(
          toggleUserActivationLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          toggleUserActivationSuccess: (response) {
            showSuccessDialog(
                context: context,
                title: response.message!,
                buttonName: 'موافق');
            // You may also trigger a refresh here if needed
            //context.read<AdminViewUsersCubit>().emitAdminViewTrainersStates();
          },
          toggleUserActivationError: (error) {
            showErrorDialog(context, error.getAllErrorMessages());
          },
        );
      },
      child: SizedBox.shrink(),
    );
  }
}
