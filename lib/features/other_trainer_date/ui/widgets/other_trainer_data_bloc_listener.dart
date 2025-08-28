import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_cubit.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtherTrainerDataBlocListener extends StatelessWidget {
  const OtherTrainerDataBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<OtherTrainerDataCubit, OtherTrainerDataState>(
      listenWhen: (previous, current) {
        return current is UserDataUploadingLoading ||
            current is UserDataUploadingSuccess ||
            current is UserDataUploadingError;
      },
      listener: (context, state) {
        state.whenOrNull(
          uploadUserDataLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          uploadUserDataSuccess: (authResponse) async {
            final userRole = await SharedPrefHelper.getInt(SharedPrefKeys.role);
            if (context.mounted) {
              context.pop();
              if (UserRole.mapRole(userRole-1) == UserRole.driver) {
                context.pushNamed(Routes.mapScreen);
              } else {
                context.pushNamed(
                  Routes.trainerSelectionScheduleScreen,
                  arguments: {
                    ConstantString.trainerSchedule: null,
                  },
                );
              }
            }
          },
          uploadUserDataError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
