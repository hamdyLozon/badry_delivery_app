import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/edit_profile_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBottomSheetBlocBuilder extends StatelessWidget {
  final UserRole userRole;
  final ProfileCubit profileCubit;
  const ProfileBottomSheetBlocBuilder(
      {super.key, required this.userRole, required this.profileCubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) {
        return current is ProfileUpdateAvaiailbilty ||
            current is UserDataLoading;
      },
      builder: (context, state) {
        return state.maybeWhen(
          getUserDataLoading: () {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.appPrimaryColor,
              ),
            );
          },
          profileUpdateAvaiailbilty: (isAvailableForUpdate) {
            return EditProfileBottomSheetWidget(
              profileCubit: profileCubit,
              isAvailableForUpdate: !isAvailableForUpdate,
              userRole: userRole,
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
