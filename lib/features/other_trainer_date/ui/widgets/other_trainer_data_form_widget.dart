import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtherTrainerDataFormWidget extends StatefulWidget {
  const OtherTrainerDataFormWidget({super.key});

  @override
  State<OtherTrainerDataFormWidget> createState() =>
      _IdentificationPapersFormWidgetState();
}

class _IdentificationPapersFormWidgetState
    extends State<OtherTrainerDataFormWidget> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OtherTrainerDataCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          //GenderSelector(),
          verticalSpace(20),
          CustomTextFormField(
            hintText: 'عدد سنوات القيادة',
            textInputType: TextInputType.number,
            controller: cubit.experienceController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20),
          CustomTextFormField(
            hintText: 'اسم السيارة',
            controller: cubit.carNameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20),
          CustomTextFormField(
            hintText: 'سعر الساعة',
            textInputType: TextInputType.number,
            controller: cubit.hourPriceController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
