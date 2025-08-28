import 'package:badry_flutter_app/core/helper/app_regex.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/widgets/custom_hint_text_field.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:flutter/material.dart';

class AdminDataTextFieldWidget extends StatelessWidget {
  final bool isAvailableForUpdate;
  final ProfileCubit profileCubit;
  const AdminDataTextFieldWidget(
      {super.key,
      required this.isAvailableForUpdate,
      required this.profileCubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomHintTextField(
          controller: profileCubit.basePriceController,
          readOnly: isAvailableForUpdate,
          textInputType: TextInputType.number,
          hintText: 'السعر الأساسي',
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
          controller: profileCubit.pricePerKMController,
          readOnly: isAvailableForUpdate,
          textInputType: TextInputType.number,
          hintText: 'السعر لكل كيلومتر',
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
          controller: profileCubit.pricePerMinuteController,
          readOnly: isAvailableForUpdate,
          textInputType: TextInputType.number,
          hintText: 'السعر في الدقيقة',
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
          controller: profileCubit.commissionController,
          readOnly: isAvailableForUpdate,
          textInputType: TextInputType.number,
          hintText: 'العمولة',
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
