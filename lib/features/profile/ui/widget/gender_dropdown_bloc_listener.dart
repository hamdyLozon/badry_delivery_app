import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_dropdown_button.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GenderDropdownBlocListener extends StatefulWidget {
  final bool isAvailableForUpdate;
  const GenderDropdownBlocListener(
      {super.key, required this.isAvailableForUpdate});

  @override
  State<GenderDropdownBlocListener> createState() =>
      _GenderDropdownBlocListenerState();
}

class _GenderDropdownBlocListenerState
    extends State<GenderDropdownBlocListener> {
  @override
  Widget build(BuildContext context) {
    return CustomDropdownButton(
      items: context.read<ProfileCubit>().genderMap,
      hint: Text(
        'الجنس',
        style: TextStyles.font16BlackRegular,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'لا يجب ان يكون الحقل فارغ';
        }
        return null;
      },
      onChanged: !widget.isAvailableForUpdate
          ? (value) {
              setState(() {
                context.read<ProfileCubit>().gender = value;
              });
            }
          : null,
      value: context.read<ProfileCubit>().gender,
    );
  }
}
