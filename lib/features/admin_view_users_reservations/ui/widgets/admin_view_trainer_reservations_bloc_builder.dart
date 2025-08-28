import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/error_text_widget.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/logic/admin_view_users_reservations_cubit.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/logic/admin_view_users_reservations_state.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/widgets/admin_view_users_reservations_list_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/widgets/admin_view_users_reservations_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminViewTrainerReservationsBlocBuilder extends StatelessWidget {
  const AdminViewTrainerReservationsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminViewUsersReservationsCubit,
        AdminViewUsersReservationsState>(
      buildWhen: (prev, curr) =>
          curr is AdminViewTrainersLoading ||
          curr is AdminViewTrainersSuccess ||
          curr is AdminViewTrainersError,
      builder: (context, state) {
        return state.maybeWhen(
          getAdminViewTrainersLoading: () =>
              AdminViewUsersReservationsShimmerLoading(),
          getAdminViewTrainersSuccess: (adminTrainerReservationsResponse) {
            if (adminTrainerReservationsResponse
                .data.bookingClientTrainerData.isEmpty) {
              return Center(
                child: Text(
                  textAlign: TextAlign.center,
                  'لا توجد حجوزات متاحة',
                  style: TextStyles.font16WhiteBold,
                ),
              );
            }
            return AdminViewUsersReservationsListBuilder(
              trainerReservationData: adminTrainerReservationsResponse
                  .data.bookingClientTrainerData,
            );
          },
          getAdminViewTrainersError: (error) => ErrorTextWidget(
            errorMessage: error.getAllErrorMessages(),
          ),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
