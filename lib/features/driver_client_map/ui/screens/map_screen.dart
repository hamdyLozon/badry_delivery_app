import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/bottom_sheets_bloc_listener.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/client_driver_bloc_listener.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/map_bloc_builder.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/sending_request_to_driver_bloc_listener.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/status_bloc_listener.dart';
import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: StatusBlocListener(
          child: ClientDriverBlocListener(
            child: SendingRequestToDriverBlocListener(
              child: BottomSheetsBlocListener(
                child: MapBlocBuilder(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
