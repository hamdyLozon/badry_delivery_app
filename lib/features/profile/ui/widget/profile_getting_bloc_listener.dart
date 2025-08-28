import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileGettingBlocListener extends StatelessWidget {
  final BuildContext bottomSheetContext;
  const ProfileGettingBlocListener(
      {super.key, required this.bottomSheetContext});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          current is UserDataSuccess || current is UserDataError,
      listener: (context, state) {
        state.whenOrNull(
          getUserDataSuccess: (authResponse) async {
            final cubit = context.read<ProfileCubit>();
            cubit.nameController.text = authResponse.data.user!.name!;

            cubit.mobileNumberController.text =
                authResponse.data.user!.noMobile!;

            cubit.cityController.text = authResponse.data.user!.city!;

            cubit.regionController.text = authResponse.data.user!.region!;

            cubit.gender = authResponse.data.user!.gender!;

            cubit.imageFromResponse = authResponse.data.user!.image!;
            final userRole = await cubit.getUserRole();
            if (userRole == UserRole.trainer || userRole == UserRole.driver) {
              cubit.carNameController.text = authResponse.data.user!.careName!;
              cubit.experienceController.text =
                  authResponse.data.user!.experience!.toString();
              cubit.priceHourController.text =
                  authResponse.data.user!.priceHour!.toString();

              cubit.drivingTrainingLicensePath =
                  authResponse.data.user!.drivingTrainingLicense!;

              cubit.verifiedDrivingLicensePath =
                  authResponse.data.user!.verifiedDrivingLicense!;
                  
              cubit.idCardImagePath = authResponse.data.user!.cardNo!;
            } else if (userRole == UserRole.admin) {
              cubit.basePriceController.text =
                  authResponse.data.user!.basePrice!.toString();
              cubit.pricePerKMController.text =
                  authResponse.data.user!.pricePerKm!.toString();
              cubit.pricePerMinuteController.text =
                  authResponse.data.user!.pricePerMinute!.toString();
              cubit.commissionController.text =
                  authResponse.data.user!.commission!.toString();
            }
          },
          getUserDataError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages(),
                popBefore: true);
          },
        );
      },
      child: SizedBox.shrink(),
    );
  }
}
