import 'dart:io';

import 'package:badry_flutter_app/core/helper/header_with_concave_corners.dart';
import 'package:badry_flutter_app/core/networking/api_constants.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserHeaderWidget extends StatelessWidget {
  final Widget? textStartAboveContainer;
  final Widget? cameraIcon;
  final String? netowkImage;
  final File? fileImage;
  final void Function()? onTap;

  const UserHeaderWidget({
    super.key,
    this.textStartAboveContainer,
    this.cameraIcon,
    this.netowkImage,
    this.fileImage,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return SizedBox(
      height: width * 0.35 + 10,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          CustomPaint(
            size: Size(width, width * 0.21),
            painter: HeaderWithConcaveCorners(),
          ),
          Positioned(
            top: width * 0.23 - 80,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorsManager.darkerGray,
                ),
                child: Stack(
                  children: [
                    ClipOval(
                      child: SizedBox.fromSize(
                        size: Size.fromRadius(55.r),
                        child: fileImage == null
                            ? Image.network(
                                '${ApiConstants.apiBaseUrl}public/$netowkImage',
                                fit: BoxFit.cover,
                              )
                            : Image.file(
                                fileImage!,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                    cameraIcon ?? const SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
