import 'dart:io';

import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/document_card_item_widget.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/button_status_change_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserProfileDocumentGridBuilder extends StatelessWidget {
  const UserProfileDocumentGridBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) =>
          current is TrainingLicenseImageChanged ||
          current is VerifiedLicenseImageChanged ||
          current is IdCardImageChanged,
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();

        final items = [
          DocumentCardItemWidget(
            title: 'رخصة تدريب القيادة',
            imagePath: cubit.drivingTrainingLicensePath,
            isLocal: File(cubit.drivingTrainingLicensePath).existsSync(),
            onTapEdit: () {
              cubit.changeImageFromDevice(context, 'training');
            },
          ),
          DocumentCardItemWidget(
            title: 'رخصة قيادة موثقة',
            imagePath: cubit.verifiedDrivingLicensePath,
            isLocal: File(cubit.verifiedDrivingLicensePath).existsSync(),
            onTapEdit: () {
              cubit.changeImageFromDevice(context, 'verified');
            },
          ),
          DocumentCardItemWidget(
            title: 'الهوية الشخصية',
            imagePath: cubit.idCardImagePath,
            isLocal: File(cubit.idCardImagePath).existsSync(),
            onTapEdit: () {
              cubit.changeImageFromDevice(context, 'id');
            },
          ),
        ];

        return Column(
          children: [
            SizedBox(
              height: 160.h,
              child: GridView.builder(
                scrollDirection: Axis.horizontal,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  mainAxisSpacing: 12.w,
                  childAspectRatio: 0.8,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final isFirst = index == 0;
                  final isLast = index == items.length - 1;

                  return Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: isFirst ? 24.w : 0,
                      end: isLast ? 24.w : 0,
                    ),
                    child: items[index],
                  );
                },
              ),
            ),
            verticalSpace(12),
            Padding(
              padding: EdgeInsetsDirectional.only(start: 24.w, end: 24.w),
              child: ButtonStatusChangeBlocBuilder(
                profileCubit: cubit,
                isImageUpdate: true,
              ),
            ),
          ],
        );
      },
    );
  }
}
