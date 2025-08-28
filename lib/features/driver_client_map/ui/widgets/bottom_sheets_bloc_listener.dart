import 'package:badry_flutter_app/core/widgets/error_dialog.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_drivers_body_request.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_list_bloc_builder.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/location_details_bottom_sheet.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/overview_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomSheetsBlocListener extends StatelessWidget {
  final Widget child;
  const BottomSheetsBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<MapCubit, MapState>(
      listener: (context, state) {
        final cubit = context.read<MapCubit>();

        // --- Handle Location Details Bottom Sheet ---
        SearchContext? detailsContext;
        state.mapOrNull(
          sourceSelected: (s) {
            detailsContext = s.searchContext;
          },
          selectingDestination: (s) => detailsContext = s.searchContext,
          destinationSelected: (s) => detailsContext = s.searchContext,
        );

        if (detailsContext != null
            //cubit.shouldShowDetailsSheet(detailsContext!)
            ) {
          final location = cubit.lastSelectedLocationForDetails;
          if (location != null) {
            _showModal(
              context,
              cubit,
              (_) => BlocBuilder<MapCubit, MapState>(
                builder: (context, state) {
                  return LocationDetailsBottomSheet(
                    location: cubit.lastSelectedLocationForDetails!,
                    contextType: detailsContext!,
                    onPressed: () {
                      if (detailsContext == SearchContext.source) {
                        context
                            .read<MapCubit>()
                            .confirmSourceAndSelectDestination();
                      } else {
                        context
                            .read<MapCubit>()
                            .confirmDestinationLocation(location);
                      }
                      context.pop();
                    },
                  );
                },
              ),
            );
          }
        }

        // --- Handle Overview Bottom Sheet (Example: Show on Route Calculated) ---
        state.mapOrNull(
          routeCalculated: (s) {
            _showModal(
              context,
              cubit,
              (_) => BlocBuilder<MapCubit, MapState>(
                builder: (context, state) {
                  final cubit = context.read<MapCubit>();

                  return OverviewBottomSheet(
                    onSourceTap: () {
                      context.pop();
                      cubit.editSourceLocation();
                    },
                    onDestinationTap: () {
                      context.pop();
                      cubit.editDestinationLocation();
                    },
                    onConfirmPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.white,
                        builder: (_) => BlocProvider.value(
                          value: cubit
                            ..requestOrderFromDriverClient(
                              NearestDriversBodyRequest(
                                latFrom: s.sourceLocation.latitude,
                                lonFrom: s.sourceLocation.longitude,
                                latTo: s.destinationLocation.latitude,
                                lonTo: s.destinationLocation.longitude,
                              ),
                            ),
                          child: const DriverListBlocBuilder(),
                        ),
                      );
                    },
                    sourceLocation: s.sourceLocation,
                    destinationLocation: s.destinationLocation,
                  );
                },
              ),
            );
          },
        );

        state.whenOrNull(
          checkGpsStatus: (isEnabled) {
            if (!isEnabled && cubit.bottomSheetController != null) {
              cubit.bottomSheetController!.close();
              cubit.bottomSheetController = null;
            }
          },
        );

        // --- Handle Errors ---
        state.mapOrNull(
          error: (s) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text('Error: ${s.message}'),
                    backgroundColor: Colors.red),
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
    MapCubit cubit,
    Widget Function(BuildContext) builder, {
    bool isEnableSwipeToDismiss = false,
  }) {
    cubit.bottomSheetController?.close();
    cubit.bottomSheetController = null;

    cubit.bottomSheetController = showBottomSheet(
      context: context,
      enableDrag: isEnableSwipeToDismiss,
      backgroundColor: Colors.white,
      builder: builder,
    );

    cubit.bottomSheetController!.closed.then((_) {
      cubit.bottomSheetController = null;
    });
  }
}
