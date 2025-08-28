import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/location_permission_dialog.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SendingRequestToDriverBlocListener extends StatelessWidget {
  final Widget child;
  const SendingRequestToDriverBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<MapCubit, MapState>(
      listenWhen: (previous, current) =>
          current is SendRequestLoading ||
          current is SendRequestSuccess ||
          current is SendRequestError ||
          current is LocationPermissionError,
      listener: (context, state) {
        state.whenOrNull(
          locationPermissionError: (message) {
            showDialog(
              context: context,
              builder: (context) => LocationPermissionDialog(message: message),
            );
          },
          sendRequestLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          sendRequestSuccess: (clientRequestOrderResponse) {
            if (context.read<MapCubit>().bottomSheetController != null) {
            // Close the confirm trip bottom sheet if it was open
              context.pop();
            }

            // Close the loading dialog
            context.pop();
            showSuccessDialog(
              context: context,
              title: clientRequestOrderResponse.message!,
              buttonName: 'موافق',
            );
          },
          sendRequestError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: child,
    );
  }
}
