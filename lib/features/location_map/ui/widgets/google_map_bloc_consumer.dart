import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/gps_disabled_widget.dart';
import 'package:badry_flutter_app/core/widgets/location_permission_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_state.dart';
import 'package:badry_flutter_app/features/location_map/ui/widgets/modal_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapBlocConsumer extends StatefulWidget {
  final UserRole userRole;
  const GoogleMapBlocConsumer({super.key, required this.userRole});

  @override
  State<GoogleMapBlocConsumer> createState() => _GoogleMapBlocConsumerState();
}

class _GoogleMapBlocConsumerState extends State<GoogleMapBlocConsumer> {
  PersistentBottomSheetController? _bottomSheetController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LocationMapCubit, LocationMapState>(
      listenWhen: (previous, current) =>
          current is LocationChanged || current is LocationPermissionError,
      listener: (context, state) {
        state.whenOrNull(
          changeLocation: (address, position) {
              showBottomSheetDialog(
                  context, address, position, widget.userRole);
          },
          locationPermissionError: (message) {
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => LocationPermissionDialog(message: message),
            );
          },
        );
      },
      buildWhen: (previous, current) =>
          current is LocationMapLoading ||
          current is LocationMapLoaded ||
          current is LocationMapError,
      builder: (context, state) => state.maybeWhen(
        locationMapLoading: () => Center(
          child: CircularProgressIndicator(
            color: ColorsManager.appPrimaryColor,
          ),
        ),
        locationMapLoaded: (position, isGpsEnable) {
          if (isGpsEnable) {
            return GoogleMap(
              initialCameraPosition: CameraPosition(
                target: position,
                zoom: 15,
              ),
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              //circles: _createCircle(position),
              onTap: (latLng) async {
                await context
                    .read<LocationMapCubit>()
                    .getAddressFromLatLng(latLng);
              },
            );
          } else {
            closeBottomSheet();
            return GpsDisabledWidget();
          }
        },
        locationMapError: (message) {
          return Center(
            child: Text(
              message,
              style: TextStyles.font16WhiteBold,
              textAlign: TextAlign.center,
            ),
          );
        },
        orElse: () => SizedBox.shrink(),
      ),
    );
  }

  void closeBottomSheet() {
  if (_bottomSheetController != null) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bottomSheetController?.close();
      _bottomSheetController = null;
    });
  }
}

  void showBottomSheetDialog(BuildContext context, String address,
      LatLng position, UserRole userRole) {
    _bottomSheetController = showBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      builder: (BuildContext context) {
        return ModalBottomSheetWidget(
          address: address,
          position: position,
          onPressed: () async {
            if (context.mounted) {
              context.read<LocationMapCubit>().saveUserLocation(
                    position,
                    userRole,
                  );
            }
          },
        );
      },
    );
    _bottomSheetController!.closed.then((_) {
      _bottomSheetController = null;
    });
  }
}
