import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RateNoteFormField extends StatelessWidget {
  const RateNoteFormField({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MapCubit>();
    return Form(
      key: cubit.formKey,
      child: CustomTextFormField(
        hintText: 'أضف تعليق',
        controller: cubit.commentController,
        validator: (value) {
          if (value!.isEmpty) {
            return 'لا يجب ان يكون الحقل فارغ';
          } else if (cubit.starsNumber == 0) {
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
