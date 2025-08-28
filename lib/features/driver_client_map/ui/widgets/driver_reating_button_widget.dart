import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverReatingButtonWidget extends StatelessWidget {
  final TripData tripData;
  const DriverReatingButtonWidget({super.key, required this.tripData});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      minWidth: double.infinity,
      onPressed: () {
        _handleSubmit(context);
      },
      child: Text(
        'تأكيد',
        style: TextStyles.font14DarkGrayBold,
      ),
    );
  }

  void _handleSubmit(BuildContext context) {
    final cubit = context.read<MapCubit>();
    if (cubit.formKey.currentState!.validate()) {
      cubit
          .emitReviewTrainerClientStates(tripData);
    }
  }
}
