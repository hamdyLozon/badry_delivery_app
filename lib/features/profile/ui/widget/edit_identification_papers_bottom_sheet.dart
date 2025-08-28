import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/user_profile_document_grid_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditIdentificationPapersBottomSheet extends StatelessWidget {
  final bool isAvailableForUpdate;
  final ProfileCubit profileCubit;
  const EditIdentificationPapersBottomSheet(
      {super.key,
      required this.isAvailableForUpdate,
      required this.profileCubit});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: 24.w,
              top: 26.h,
            ),
            child: Text(
              'تعديل أوراق الثبوت',
              style: TextStyles.font16BlackBold,
            ),
          ),
          verticalSpace(16),
          Container(
            color: ColorsManager.morLightGrayish,
            width: double.infinity,
            height: 1,
          ),
          Container(
            padding: EdgeInsetsDirectional.only(
              top: 16.h,
              bottom: 30.h,
            ),
            child: Column(
              children: [
                UserProfileDocumentGridBuilder(),
                verticalSpace(12),
                // ButtonStatusChangeBlocBuilder(
                //   profileCubit: profileCubit,
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
