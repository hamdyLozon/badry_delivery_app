import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_state.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/trip_bottom_sheet_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverStateBlocListener extends StatefulWidget {
  final Widget child;
  const DriverStateBlocListener({super.key, required this.child});

  @override
  State<DriverStateBlocListener> createState() =>
      _DriverStateBlocListenerState();
}

class _DriverStateBlocListenerState extends State<DriverStateBlocListener> {
  PersistentBottomSheetController? _bottomSheetController;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TripCubit, TripState>(
      listenWhen: (previous, current) =>
          current is Loaded || current is CheckGpsStatus,
      listener: (context, state) {
        state.whenOrNull(
          loaded: (_, __, ___) {
            _showTripBottomSheet(context, state);
          },
          checkGpsStatus: (isEnabled) {
            if (!isEnabled && _bottomSheetController != null) {
              _bottomSheetController!.close();
              _bottomSheetController = null;
            }
          },
        );
      },
      child: widget.child,
    );
  }

  void _showTripBottomSheet(BuildContext context, TripState state) {
    // If it is already available, do not open another one.
    _bottomSheetController?.close();
    _bottomSheetController = null;

    _bottomSheetController = Scaffold.of(context).showBottomSheet(
      (sheetContext) {
        return TripBottomSheetContent(
          state: state,
        );
      },
      backgroundColor: Colors.transparent,
      enableDrag: false,
    );

    // When the BottomSheet is closed, the variable is emptied.
    _bottomSheetController!.closed.then((_) {
      _bottomSheetController = null;
    });
  }
}
