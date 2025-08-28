import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecervationPriceFormWidget extends StatelessWidget {
  const RecervationPriceFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Form(
      key: context.read<TrainerReservationCubit>().formKey,
      child: CustomTextFormField(
          hintText: 'سعر الرحلة',
          textStyle: TextStyles.font16BlackRegular,
          textInputType: TextInputType.number,
          controller: context.read<TrainerReservationCubit>().priceController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'لا يجب ان يكون الحقل فارغ';
            }
            return null;
          }),
    ));
  }
}
