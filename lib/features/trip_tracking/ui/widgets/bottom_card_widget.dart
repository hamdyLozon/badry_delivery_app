import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/trip_tracking/logic/trip_tracking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomCardWidget extends StatelessWidget {
  const BottomCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: CustomButton(
          onPressed: () {
            context.read<TripTrackingCubit>().endTrip();
          },
          minWidth: double.infinity,
          height: 80.h,
          child: Text(
            'انتهاء الرحلة',
            style: TextStyles.font18DarkGrayBold,
          ),
        )
        //  Card(
        //   margin: const EdgeInsetsDirectional.symmetric(
        //     horizontal: 20,
        //     vertical: 20,
        //   ),
        //   color: Colors.white,
        //   child: Column(
        //     mainAxisSize: MainAxisSize.min,
        //     children: [
        //       DriverInfoWidget(),
        //       Container(
        //         width: double.infinity,
        //         height: 1.h,
        //         color: Colors.grey.shade300,
        //       ),
        //       TripDetailsWidget(),
        //       StartTripButtonWidget(),
        //     ],
        //   ),
        // ),
        );
  }
}
