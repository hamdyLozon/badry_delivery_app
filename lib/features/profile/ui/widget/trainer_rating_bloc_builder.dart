import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/my_review_list_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerRatingBlocBuilder extends StatelessWidget {
  const TrainerRatingBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) =>
          current is TrainerRatingGettingLoading ||
          current is TrainerRatingGettingSuccess ||
          current is TrainerRatingGettingError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerRatingLoading: () => const Center(
            child: CircularProgressIndicator(
              color: ColorsManager.appPrimaryColor,
            ),
          ),
          getTrainerRatingSuccess: (ratingResponse) {
            if (ratingResponse.data.isEmpty) {
              return Center(
                child: Text(
                  'لا يوجد تقييمات',
                  style: TextStyles.font16WhiteBold,
                ),
              );
            }
            return MyReviewListBuilder(
              ratingList: ratingResponse.data,
            );
          },
          getTrainerRatingError: (apiErrorModel) {
            return Center(
              child: Text(
                apiErrorModel.getAllErrorMessages(),
                style: TextStyles.font16WhiteBold,
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
