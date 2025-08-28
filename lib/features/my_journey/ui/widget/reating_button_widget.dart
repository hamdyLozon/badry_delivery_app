import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReatingButtonWidget extends StatelessWidget {
  final Reservation reservation;
  const ReatingButtonWidget({super.key, required this.reservation});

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
    if (context.read<ReservationCubit>().formKey.currentState!.validate()) {
      context.read<ReservationCubit>().emitReviewTrainerClientStates(reservation);
    }
  }
}