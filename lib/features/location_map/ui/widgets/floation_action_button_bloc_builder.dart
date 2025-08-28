import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FloationActionButtonBlocBuilder extends StatelessWidget {
  const FloationActionButtonBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationMapCubit, LocationMapState>(
      buildWhen: (previous, current) => 
          current is LocationMapLoaded,
      builder: (context, state) {
        return state.maybeWhen(
          locationMapLoaded: (_, isGpsEnable) {
            if (isGpsEnable) {
              return FloatingActionButton(
                onPressed: () {
                  context.read<LocationMapCubit>().getCurrentLocationState();
                },
                backgroundColor: Colors.white,
                shape: CircleBorder(),
                child: Icon(
                  Icons.my_location_sharp,
                  color: Colors.black,
                ),
              );
            } else {
              return SizedBox.shrink();
            }
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
