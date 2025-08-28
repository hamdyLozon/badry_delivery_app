import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/header_profile_shimmer.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/profile_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeaderProfileDataBlocBuilder extends StatelessWidget {
  final UserRole userRole;
  const HeaderProfileDataBlocBuilder({super.key, required this.userRole});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) =>
          current is UserDataSuccess ||
          current is UserDataLoading ||
          current is UserDataError,
      builder: (context, state) {
        return state.maybeWhen(
          getUserDataLoading: () => setupLoadingState(),
          getUserDataSuccess: (authResponse) {
            return setupSuccessState(authResponse.data.user!);
          },
          getUserDataError: (apiErrorModel) {
            return Center(
              child: Text(
                apiErrorModel.getAllErrorMessages(),
                style: TextStyles.font36VeryLightGrayBold,
                textAlign: TextAlign.center,
              ),
            );
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }

  Widget setupSuccessState(UserData userData) {
    return ProfileHeaderWidget(
      userRole: userRole,
      userData: userData,
    );
  }

  Widget setupLoadingState() {
    return HeaderProfileShimmer();
  }
}
