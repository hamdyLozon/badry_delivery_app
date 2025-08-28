import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/edit_identification_papers_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentificationPapersBlocBuilder extends StatelessWidget {
  final ProfileCubit profileCubit;
  const IdentificationPapersBlocBuilder(
      {super.key,required this.profileCubit});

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
            return EditIdentificationPapersBottomSheet(
              profileCubit: profileCubit,
              isAvailableForUpdate: !isAvailableForUpdate,
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}