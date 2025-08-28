import 'package:badry_flutter_app/features/driver_map/ui/widget/driver_map_bloc_builder.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/driver_state_bloc_listener.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/status_trip_bloc_listener.dart';
import 'package:flutter/material.dart';

class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DriverStateBlocListener(
        child: StatusTripBlocListener(
          child: DriverMapBlocBuilder(),
        ),
      ),
    );
  }
}
