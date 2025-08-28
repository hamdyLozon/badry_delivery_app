import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentFormField extends StatelessWidget {
  const CommentFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<ReservationCubit>().formKey,
      child: CustomTextFormField(
        hintText: 'أضف تعليق',
        controller: context.read<ReservationCubit>().commentController,
        validator: (value) {
          if (value!.isEmpty) {
            return 'لا يجب ان يكون الحقل فارغ';
          } else if (context.read<ReservationCubit>().starsNumber == 0) {
            return 'يجب ان يكون هناك تقييم';
          }
          return null;
        },
        textStyle: TextStyles.font14DarkGrayBold,
        backgroundColor: ColorsManager.mediumLighterGray,
        maxLines: 3,
      ),
    );
  }
}
