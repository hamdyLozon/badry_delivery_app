import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_cubit.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentificationPapersBlocListener extends StatelessWidget {
  const IdentificationPapersBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<IdentificationPapersCubit, IdentificationPapersState>(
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
          uploadUserDataSuccess: (authResponse) {
            // showSuccessDialog(
            //     context: context,
            //     title: authResponse.message!,
            //     buttonName: 'موافق');
            context.pop();
            // SharedPrefHelper.setData(
            //     SharedPrefKeys.isFillIdentificationPapers, true);
            context.pushNamed(Routes.otherTrainerDataScreen);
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
