import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/ui/screen/my_journey_screen.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/journey_item_shimmer_loading.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/ui/screen/trainer_reservation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReservationsScreen extends StatelessWidget {
  const ReservationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getUserRole(),
      builder: (context, snapshot) {
        if (snapshot.data == null) {
          return JourneyItemShimmerLoading();
        }
        if (snapshot.data == UserRole.trainer) {
          return BlocProvider(
              create: (context) => getIt<TrainerReservationCubit>()
                ..emitAllTrainerReservationsStates(),
              child: TrainerReservationScreen());
        } else {
          return BlocProvider(
              create: (context) =>
                  getIt<ReservationCubit>()..emitAllReservationsStates(),
              child: MyJourneyScreen());
        }
      },
    );
  }

  Future<UserRole> getUserRole() async {
    final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(roleNumber);
  }
}
