import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_users_tap_bar.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/logic/admin_view_users_reservations_cubit.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/widgets/admin_view_trainer_driver_bloc_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/widgets/admin_view_trainer_reservations_bloc_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/widgets/admin_view_users_reservations_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminViewUsersReservationsScreen extends StatelessWidget {
  const AdminViewUsersReservationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'الحجوزات',
            style: TextStyles.font18CloudGrayBold,
          ),
          backgroundColor: ColorsManager.stoneGray,
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(40.h),
            child: AdminViewUsersTapBar(),
          ),
        ),
        body: TabBarView(
          children: [
            BlocProvider(
              create: (context) => getIt<AdminViewUsersReservationsCubit>()
                ..emitAdminViewTrainersStates(),
              child: AdminViewUsersReservationsDataWidget(
                isTrainer: true,
                adminViewUsersReservationsBlocBuilder:
                    AdminViewTrainerReservationsBlocBuilder(),
              ),
            ),
            BlocProvider(
              create: (context) => getIt<AdminViewUsersReservationsCubit>()
                ..emitAdminViewDriversStates(),
              child: AdminViewUsersReservationsDataWidget(
                isTrainer: false,
                adminViewUsersReservationsBlocBuilder:
                    AdminViewTrainerDriverBlocBuilder(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
