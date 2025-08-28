import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentificationPapersFormWidget extends StatefulWidget {
  const IdentificationPapersFormWidget({super.key});

  @override
  State<IdentificationPapersFormWidget> createState() =>
      _IdentificationPapersFormWidgetState();
}

class _IdentificationPapersFormWidgetState
    extends State<IdentificationPapersFormWidget> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<IdentificationPapersCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          CustomTextFormField(
            hintText: 'الهوية',
            textInputType: TextInputType.number,
            controller: cubit.cardNumberController,
            readOnly: true,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(
                  () {
                    cubit.loaduserImage.showOptionsDialog(context, (file) {
                      cubit.cardNumberController.text = file.path;
                    });
                  },
                );
              },
              child: Icon(
                Icons.file_download_outlined,
                color: ColorsManager.lightGrayish,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20),
          CustomTextFormField(
            hintText: 'رخصة تدريب القيادة',
            controller: cubit.drivingTrainingLicenseController,
            readOnly: true,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(
                  () {
                    cubit.loaduserImage.showOptionsDialog(context, (file) {
                      cubit.drivingTrainingLicenseController.text = file.path;
                    });
                  },
                );
              },
              child: Icon(
                Icons.file_download_outlined,
                color: ColorsManager.lightGrayish,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20),
          CustomTextFormField(
            hintText: 'رقم الحساب البنكي',
            textInputType: TextInputType.text,
            controller: cubit.bankAccountNumberController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'لا يجب ان يكون الحقل فارغ';
              }
              return null;
            },
          ),
          verticalSpace(20),
          CustomTextFormField(
            hintText: 'رخصة قيادة معتمدة',
            controller: cubit.verifiedDrivingLicenseController,
            readOnly: true,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(
                  () {
                    cubit.loaduserImage.showOptionsDialog(context, (file) {
                      cubit.verifiedDrivingLicenseController.text = file.path;
                    });
                  },
                );
              },
              child: Icon(
                Icons.file_download_outlined,
                color: ColorsManager.lightGrayish,
              ),
            ),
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
