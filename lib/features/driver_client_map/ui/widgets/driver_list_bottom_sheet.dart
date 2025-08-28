import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/confirm_selection_driver_button.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/drivers_list_view_separated.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverListBottomSheet extends StatefulWidget {
  final NearestDriveData nearestDriveData;
  const DriverListBottomSheet({super.key, required this.nearestDriveData});

  @override
  State<DriverListBottomSheet> createState() => _DriverListBottomSheetState();
}

class _DriverListBottomSheetState extends State<DriverListBottomSheet> {
  int? selectedDriverId;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DraggableScrollableSheet(
          initialChildSize: 0.5,
          minChildSize: 0.3,
          maxChildSize: 1.0,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: DriversListViewSeparated(
                scrollController: scrollController,
                drivers: widget.nearestDriveData.drivers,
                selectedDriverId: selectedDriverId,
                onDriverSelected: (id) {
                  setState(() {
                    selectedDriverId = id;
                  });
                },
              ),
            );
          },
        ),
        if (selectedDriverId != null)
          ConfirmSelectionDriverButton(
            onPressed: () {
              context.read<MapCubit>().sendRequestOrderFromDriverClient(
                    widget.nearestDriveData.location.id,
                    widget.nearestDriveData.location.userIdClientDriver,
                    selectedDriverId!,
                  );
            },
          ),
      ],
    );
  }
}
