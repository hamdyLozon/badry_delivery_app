import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/driver_recervation_price_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class DriverFinishReservationDialog extends StatelessWidget {
  final Animation<double> anim1;
  final int tripId;
  final BuildContext context;
  const DriverFinishReservationDialog(
      {super.key,
      required this.anim1,
      required this.tripId,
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
                repeat: false,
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
          value: context.read<TripCubit>(),
          child: DriverRecervationPriceFormWidget(),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                final cubit = context.read<TripCubit>();
                final priceText = cubit.priceController.text;

                if (priceText.isNotEmpty) {
                  cubit.endTrip(
                    tripId,
                    int.parse(priceText),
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
