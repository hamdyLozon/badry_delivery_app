import 'package:badry_flutter_app/core/shared/widgets/admin_user_activation_listener.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/trainer_clinet_booking_bloc_listener.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/trainer_data_bloc_builder.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TrainerCubit trainerCubit = context.read<TrainerCubit>();
    return Scaffold(
      appBar: customAppBar(context, backgroundColor: ColorsManager.amber),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderWidget(),
            Column(
              children: [
                TrainerDataBlocBuilder(),
                FutureBuilder(
                    future: trainerCubit.getUserRole(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const SizedBox.shrink();
                      }
                      return snapshot.data != UserRole.admin
                          ? Padding(
                              padding: EdgeInsetsDirectional.only(
                                  start: 28.w,
                                  end: 28.w,
                                  top: 26.h,
                                  bottom: 40.h),
                              child: CustomButton(
                                minWidth: double.infinity,
                                onPressed: () async {
                                  trainerCubit.emitBookingTrainerClinetStates();
                                },
                                child: Text(
                                  'احجز',
                                  style: TextStyles.font17DarkGrayBold,
                                ),
                              ),
                            )
                          : const SizedBox.shrink();
                    }),
                TrainerClinetBookingBlocListener(),
                AdminUserActivationListener(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
