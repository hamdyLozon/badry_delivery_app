import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/gps_disabled_widget.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_cubit.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_state.dart';
import 'package:badry_flutter_app/features/admin_map/ui/widget/admin_map_stream_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminMapBlocConsumer extends StatelessWidget {
  const AdminMapBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminMapCubit, AdminMapState>(
      buildWhen: (previous, current) =>
          current is LoadingCurrentLocation || current is LoadSuccess,
      builder: (context, state) {
        return state.maybeWhen(
          loadingCurrentLocation: () => Center(
            child: CircularProgressIndicator(
              color: ColorsManager.appPrimaryColor,
            ),
          ),
          loadSuccess: (initialCameraPosition, markerStream, isGpsEnabled) {
            if (isGpsEnabled) {
              return AdminMapStreamBuilder(
                initialCameraPosition: initialCameraPosition,
                markerStream: markerStream,
              );
            } else {
              return GpsDisabledWidget();
            }
          },
          orElse: () => SizedBox.shrink(),
        );
      },
      listenWhen: (previous, current) => current is LoadFailure,
      listener: (context, state) {
        state.whenOrNull(
          loadFailure: (error) {
            showErrorDialog(context, error);
          },
        );
      },
    );
  }
}
