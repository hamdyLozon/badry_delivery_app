import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_drivers_body_request.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_list_bloc_builder.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_rating_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientDriverBlocListener extends StatelessWidget {
  final Widget child;
  const ClientDriverBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<MapCubit, MapState>(
      listenWhen: (prev, curr) =>
          curr is TripExpired || curr is WaitingForDriverAcceptance,
      listener: (context, state) {
        state.whenOrNull(
          tripExpired: (tripData) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => BlocProvider.value(
                value: context.read<MapCubit>(),
                child: DriverRatingDialog(
                  tripData: tripData,
                ),
              ),
            );
          },
          waitingForDriverAcceptance: (tripData, _,__) {
            if (tripData.accepted == 0 && tripData.driver == null) {
              _showModal(
                context,
                (_) {
                  return BlocProvider.value(
                      value: context.read<MapCubit>()
                        ..requestOrderFromDriverClient(
                          NearestDriversBodyRequest(
                            latFrom: double.parse(tripData.latFrom!),
                            lonFrom: double.parse(tripData.lonFrom!),
                            latTo: double.parse(tripData.latTo!),
                            lonTo: double.parse(tripData.lonTo!),
                          ),
                        ),
                      child: DriverListBlocBuilder());
                },
              );
            }
          },
        );
      },
      child: child,
    );
  }

  void _showModal(
    BuildContext context,
    Widget Function(BuildContext) builder,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: builder,
    );
  }
}
