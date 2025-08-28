import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileEditingBlocLisetener extends StatelessWidget {
  const ProfileEditingBlocLisetener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        state.whenOrNull(
          editUserDataLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          editUserDataSuccess: (authResponse) {
            showSuccessDialog(
                title: authResponse.message!,
                context: context,
                buttonName: 'موافق');
          },
          editUserDataError: (apiErrorModel) =>
              showErrorDialog(context, apiErrorModel.getAllErrorMessages()),
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
