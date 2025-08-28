import 'package:badry_flutter_app/core/shared/logic/activation_user_cubit.dart';
import 'package:badry_flutter_app/core/shared/logic/activation_user_state.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActivationUserChangeBlocBuilder extends StatelessWidget {
  final UserRole userRole;
  final UserData trainerResponse;
  const ActivationUserChangeBlocBuilder(
      {super.key, required this.trainerResponse, required this.userRole});

  @override
  Widget build(BuildContext context) {
    int roleNumber = userRole == UserRole.trainer ? 2 : 4;
    return BlocBuilder<ActivationUserCubit, ActivationUserState>(
      builder: (context, state) {
        final cubit = context.read<ActivationUserCubit>();
        final isActive = cubit.getActivationStatus(
          trainerResponse.id,
          trainerResponse.accepted == 1, // default
        );

        return Switch(
          value: isActive,
          onChanged: (value) async {
            cubit.emitUserActivation(trainerResponse.id, isActive,
                roleNumber); // 2 for trainer,4 for trainer  role ID
          },
          activeColor: ColorsManager.amber,
          activeTrackColor: ColorsManager.amber.withValues(alpha: 0.5),
          inactiveThumbColor: Colors.grey,
          inactiveTrackColor: Colors.grey.withValues(alpha: 0.5),
        );
      },
    );
  }
}
