import 'package:badry_flutter_app/core/helper/app_regex.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/widgets/custom_hint_text_field.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:flutter/material.dart';

class TrainerDataTextFieldWidget extends StatelessWidget {
  final ProfileCubit profileCubit;
  final bool isAvailableForUpdate;
  const TrainerDataTextFieldWidget(
      {super.key,
      required this.isAvailableForUpdate,
      required this.profileCubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // CustomHintTextField(
        //   controller: profileCubit.cardNumberController,
        //   readOnly: isAvailableForUpdate,
        //   textInputType: TextInputType.number,
        //   hintText: 'رقم البطاقة',
        //   validator: (value) {
        //     if (value == null || value.isEmpty) {
        //       return 'لا يجب ان يكون الحقل فارغ';
        //     } else if (!AppRegex.hasNumber(value)) {
        //       return 'الرجاء إدخال قيمة رقمية';
        //     } else {
        //       return null;
        //     }
        //   },
        // ),
        //verticalSpace(12),
        CustomHintTextField(
          controller: profileCubit.experienceController,
          readOnly: isAvailableForUpdate,
          textInputType: TextInputType.number,
          hintText: 'عدد سنوات القيادة',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'لا يجب ان يكون الحقل فارغ';
            } else if (!AppRegex.hasNumber(value)) {
              return 'الرجاء إدخال قيمة رقمية';
            } else {
              return null;
            }
          },
        ),
        verticalSpace(12),
        CustomHintTextField(
          controller: profileCubit.carNameController,
          readOnly: isAvailableForUpdate,
          hintText: 'اسم السيارة',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'لا يجب ان يكون الحقل فارغ';
            } else {
              return null;
            }
          },
        ),
        verticalSpace(12),
        CustomHintTextField(
          controller: profileCubit.priceHourController,
          readOnly: isAvailableForUpdate,
          hintText: 'سعر الساعة',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'لا يجب ان يكون الحقل فارغ';
            } else if (!AppRegex.hasNumber(value)) {
              return 'الرجاء إدخال قيمة رقمية';
            } else {
              return null;
            }
          },
        ),
      ],
    );
  }
}
