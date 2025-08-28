import 'package:badry_flutter_app/core/widgets/error_text_widget.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_cubit.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_state.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainer_statement_details_list_builder.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainer_statement_details_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerStatementBlocBuilder extends StatelessWidget {
  const TrainerStatementBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountStatementCubit, AccountStatementState>(
      buildWhen: (prev, curr) =>
          curr is TrainerStatementLoading ||
          curr is TrainerStatementSuccess ||
          curr is TrainerStatementError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerStatementLoading: () =>
              TrainerStatementDetailsShimmerLoading(),
          getTrainerStatementSuccess: (trainerStatmentAccountResponse) {
            return TrainerStatementDetailsListBuilder(
              trainerStatmentAccountDataList:
                  trainerStatmentAccountResponse.data,
            );
          },
          getTrainerStatementError: (error) => ErrorTextWidget(
            errorMessage: error.getAllErrorMessages(),
          ),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
