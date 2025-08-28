import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_list_bottom_sheet.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/shimmer_driver_list_item_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverListBlocBuilder extends StatelessWidget {
  const DriverListBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      buildWhen: (previous, current) =>
          current is RequestDriverLoading ||
          current is RequestDriverSuccess ||
          current is RequestDriverError,
      builder: (context, state) {
        return state.maybeWhen(
          requestDriverLoading: () => ShimmerDriverListItemShimmerLoading(),
          requestDriverSuccess: (narestDriverResponse) {
            return DriverListBottomSheet(
              nearestDriveData: narestDriverResponse.nearestDriveData,
            );
          },
          requestDriverError: (apiErrorModel) => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Center(
              child: Text(
                apiErrorModel.getAllErrorMessages(),
                style: TextStyles.font18DarkGrayBold,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
