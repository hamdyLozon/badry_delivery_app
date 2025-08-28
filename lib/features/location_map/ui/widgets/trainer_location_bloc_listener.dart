import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrainerLocationBlocListener extends StatelessWidget {
  final LatLng position;
  const TrainerLocationBlocListener({super.key, required this.position});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationMapCubit, LocationMapState>(
      listenWhen: (previous, current) {
        return current is TrainerLocationLoading ||
            current is TrainerLocationSuccess ||
            current is TrainerLocationError;
      },
      listener: (context, state) {
        state.whenOrNull(
          saveTrainerLocationLoading: () {
            showDialog(
              context: context,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.appPrimaryColor,
                ),
              ),
            );
          },
          saveTrainerLocationSuccess: (nearestTrainersResponse) async {
            if (nearestTrainersResponse.status!) {
              final userRole =
                  await context.read<LocationMapCubit>().getUserRole();
              final isUserTrainerOrDriver =
                  userRole == UserRole.trainer || userRole == UserRole.driver;
              if (isUserTrainerOrDriver && context.mounted) {
                context.pop();

                context.pushNamedAndRemoveUntil(
                  Routes.homeScreen,
                  predicate: (route) => false,
                );
                showToast('تم حفظ الموقع بنجاح.');
              } else {
                if (context.mounted) {
                  context.pop();
                  context.pushNamed(
                    Routes.namesOfClosestCoachesScreen,
                    arguments: {
                      ConstantString.nearestTrainers: nearestTrainersResponse
                    },
                  );
                  showToast(nearestTrainersResponse.message!);
                }
              }
            }
          },
          saveTrainerLocationError: (apiErrorModel) {
            showErrorDialog(context, apiErrorModel.getAllErrorMessages());
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }

  

  void showToast(String message) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        textColor: Colors.black,
        fontSize: 16.0,
        fontAsset: 'fonts/tajawal_medium.ttf');
  }
}
