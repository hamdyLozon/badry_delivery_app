import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/admin_view_users/logic/admin_view_users_cubit.dart';
import 'package:badry_flutter_app/features/admin_view_users/logic/admin_view_users_state.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_users_list_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_users_shimmer_loading.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminViewDriversBlocBuilder extends StatelessWidget {

  const AdminViewDriversBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminViewUsersCubit, AdminViewUsersState>(
      buildWhen: (previous, current) =>
          current is AdminViewDriversLoading ||
          current is AdminViewDriversSuccess ||
          current is AdminViewDriversError,
      builder: (context, state) {
        return state.maybeWhen(
          getAdminViewDriversLoading: () => const AdminViewUsersShimmerLoading(),
          getAdminViewDriversSuccess: (trainerForAdminResponse ) {
            return AdminViewTrainerListBuilder(
              userRole: UserRole.trainer,
              trainers: trainerForAdminResponse.data,
            );
          },
          getAdminViewDriversError: (apiErrorModel) {
            return Center(
              child: Text(
                apiErrorModel.getAllErrorMessages(),
                style: TextStyles.font16WhiteBold,
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
