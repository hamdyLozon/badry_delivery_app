import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtonStatusChangeBlocBuilder extends StatelessWidget {
  final ProfileCubit profileCubit;
  final bool isImageUpdate;
  const ButtonStatusChangeBlocBuilder(
      {super.key, required this.profileCubit, required this.isImageUpdate});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) {
        return current is ProfileUpdateAvaiailbilty;
      },
      builder: (context, state) {
        return state.maybeWhen(
          profileUpdateAvaiailbilty: (isAvailableForUpdate) {
            return CustomButton(
              minWidth: double.infinity,
              onPressed: () async {
                if (isImageUpdate) {
                  profileCubit.emitUserDataEditingStates();
                } else if (isAvailableForUpdate) {
                  validateThenEdit();
                } else {
                  profileCubit.emitUpdateVisibility(!isAvailableForUpdate);
                }
              },
              child: Text(
                isImageUpdate
                    ? 'تحديث الصورة'
                    : isAvailableForUpdate
                        ? 'حفظ'
                        : 'تعديل',
                style: TextStyles.font17DarkGrayBold,
              ),
            );
          },
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  void validateThenEdit() {
    if (profileCubit.formKey.currentState!.validate()) {
      profileCubit.emitUserDataEditingStates();
    }
  }
}
