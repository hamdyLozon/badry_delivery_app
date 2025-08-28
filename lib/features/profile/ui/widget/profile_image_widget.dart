import 'dart:io';

import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/user_header_widget.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileImageWidget extends StatelessWidget {
  final String? netowrkImage;
  final File? fileImage;
  const ProfileImageWidget({super.key, this.netowrkImage, this.fileImage});

  @override
  Widget build(BuildContext context) {
    return UserHeaderWidget(
      netowkImage: netowrkImage,
      fileImage: fileImage,
      cameraIcon: Container(
        width: 24.w,
        height: 24.h,
        margin: EdgeInsetsDirectional.only(start: 4.w, top: 10.h),
        decoration: BoxDecoration(
          color: ColorsManager.amber,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.camera_alt_outlined,
          color: Colors.white,
          size: 16,
        ),
      ),
      onTap: () {
        context.read<ProfileCubit>().changeImageFromDevice(context,'profile');
      },
    );
  }
}
