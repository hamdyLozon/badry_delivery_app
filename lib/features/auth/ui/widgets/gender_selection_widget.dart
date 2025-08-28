import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GenderSelectionWidget extends StatelessWidget {
  final VoidCallback onNext;
  const GenderSelectionWidget({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: () {
                context.read<RegisterCubit>().gender = 'male';
                onNext();
              },
              child: Column(
                children: [
                  Image.asset('assets/images/male_image.png'),
                  Text(
                    'ذكر',
                    style: TextStyles.font16VeryLightGrayBold,
                  )
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                context.read<RegisterCubit>().gender = 'female';
                onNext();
              },
              child: Column(
                children: [
                  Image.asset('assets/images/female_image.png'),
                  Text(
                    'انثى',
                    style: TextStyles.font16VeryLightGrayBold,
                  )
                ],
              ),
            ),
          ],
        ),
        verticalSpace(20)
      ],
    );
  }
}
