import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_state.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/trainer_details_shimmer.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/trainer_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerDataBlocBuilder extends StatelessWidget {
  const TrainerDataBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerCubit, TrainerState>(
      buildWhen: (previous, current) =>
          current is TrainerDataLoading ||
          current is TrainerDataSuccess ||
          current is TrainerDataError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerDataLoading: () {
            return setUpLoading();
          },
          getTrainerDataSuccess: (authResponse) {
            return setUpSuccess(
              authResponse,
            );
          },
          getTrainerDataError: (apiErrorModel) {
            return Center(
              child: Text(
                apiErrorModel.getAllErrorMessages(),
                style: TextStyles.font16WhiteBold,
              ),
            );
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }

  Widget setUpLoading() {
    return TrainerDetailsShimmer();
  }

  Widget setUpSuccess(AuthResponse authResponse) {
    return TrainerDetailsWidget(
      authResponse: authResponse,
    );
  }
}
