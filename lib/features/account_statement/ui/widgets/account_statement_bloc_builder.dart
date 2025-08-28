import 'package:badry_flutter_app/features/account_statement/logic/account_statement_cubit.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_state.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainers_reservations_list_builder.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainers_reservations_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountStatementBlocBuilder extends StatelessWidget {
  final bool isTrainer;
  const AccountStatementBlocBuilder({super.key, required this.isTrainer});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountStatementCubit, AccountStatementState>(
      buildWhen: (prev, curr) =>
          curr is TrainerReservationLoading ||
          curr is TrainerReservationSuccess ||
          curr is TrainerReservationError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerReservationLoading: () =>
              const TrainersReservationsShimmerLoading(),
          getTrainerReservationSuccess: (trainerReservationResponse) {
            return TrainersReservationsListBuilder(
                isTrainer: isTrainer,
                trainerReservationResponse: trainerReservationResponse);
          },
          getTrainerReservationError: (error) => Center(
            child: Text(error.getAllErrorMessages()),
          ),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
