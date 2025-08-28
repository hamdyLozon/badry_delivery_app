import 'package:badry_flutter_app/core/helper/app_regex.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/widgets/custom_hint_text_field.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/admin_data_text_field_widget.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/gender_dropdown_bloc_listener.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/trainer_data_text_field_widget.dart';
import 'package:flutter/material.dart';

class EditProfileFormWidget extends StatelessWidget {
  final ProfileCubit profileCubit;
  final bool isAvailableForUpdate;
  final UserRole userRole;
  const EditProfileFormWidget(
      {super.key,
      required this.isAvailableForUpdate,
      required this.userRole,
      required this.profileCubit});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: profileCubit.formKey,
      child: Column(
        children: [
          CustomHintTextField(
            controller: profileCubit.nameController,
            readOnly: isAvailableForUpdate,
            hintText: 'الاسم',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(12),
          GenderDropdownBlocListener(
            isAvailableForUpdate: isAvailableForUpdate,
          ),
          verticalSpace(12),
          CustomHintTextField(
            controller: profileCubit.mobileNumberController,
            readOnly: isAvailableForUpdate,
            textInputType: TextInputType.phone,
            hintText: 'رقم الجوال',
            suffixIcon: Icon(Icons.phone),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              } else if (!AppRegex.isPhoneNumberValid(value)) {
                return 'رجاءً ادخل رقم هاتف صحيح';
              } else {
                return null;
              }
            },
          ),
          verticalSpace(12),
          CustomHintTextField(
            controller: profileCubit.cityController,
            readOnly: isAvailableForUpdate,
            hintText: 'المدينة',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(12),
          CustomHintTextField(
            controller: profileCubit.regionController,
            readOnly: isAvailableForUpdate,
            hintText: 'الحي',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(12),
          userRole == UserRole.admin
              ? AdminDataTextFieldWidget(
                  profileCubit: profileCubit,
                  isAvailableForUpdate: isAvailableForUpdate,
                )
              : SizedBox.shrink(),
          userRole == UserRole.trainer || userRole == UserRole.driver
              ? TrainerDataTextFieldWidget(
                  profileCubit: profileCubit,
                  isAvailableForUpdate: isAvailableForUpdate,
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
