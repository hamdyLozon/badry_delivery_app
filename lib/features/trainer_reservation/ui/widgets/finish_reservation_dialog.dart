import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/trainer_finish_reservation_body_request.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/ui/widgets/recervation_price_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class FinishReservationDialog extends StatelessWidget {
  final Animation<double> anim1;
  final Reservation reservation;
  final BuildContext context;
  const FinishReservationDialog(
      {super.key,
      required this.anim1,
      required this.reservation,
      required this.context});

  @override
  Widget build(_) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOut)),
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Lottie.asset(
                'assets/images/animation_price.json',
                width: 80,
                height: 80,
                repeat: true,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'ادخل سعر الرحلة',
              style: TextStyles.font16DarkerGrayRegular,
            ),
          ],
        ),
        content: BlocProvider.value(
          value: context.read<TrainerReservationCubit>(),
          child: RecervationPriceFormWidget(),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                final cubit = context.read<TrainerReservationCubit>();
                final priceText = cubit.priceController.text;

                if (priceText.isNotEmpty) {
                  cubit.emitFinishReservationStates(
                    reservation.id!,
                    TrainerFinishReservationBodyRequest(
                      endPrice: int.parse(priceText),
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.appPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              label: Text(
                'موافق',
                style: TextStyles.font18WhiteSemiBold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
