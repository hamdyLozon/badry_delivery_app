import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/trainer_details_shimmer.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_cubit.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_state.dart';
import 'package:badry_flutter_app/features/driver_details/ui/widgets/driver_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverDataBlocBuilder extends StatelessWidget {
  const DriverDataBlocBuilder({super.key,});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverDetailsCubit, DriverDetailsState>(
      buildWhen: (previous, current) =>
          current is DriverDataLoading ||
          current is DriverDataSuccess ||
          current is DriverDataError,
      builder: (context, state) {
        return state.maybeWhen(
          getDriverDataLoading: () {
            return setUpLoading();
          },
          getDriverDataSuccess: (authResponse) {
            return setUpSuccess(
              authResponse,
            );
          },
          getDriverDataError: (apiErrorModel) {
            showErrorDialog(
              context,
              apiErrorModel.getAllErrorMessages(),
            );
            return SizedBox.shrink();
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
    return DriverDataWidget(
      authResponse: authResponse,
    );
  }
}
