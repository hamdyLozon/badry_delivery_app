import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ContactOptionsWidget extends StatefulWidget {
  final VoidCallback onPhoneTap;
  final VoidCallback onInstagramTap;
  final VoidCallback onTwitterTap;

  const ContactOptionsWidget({
    super.key,
    required this.onPhoneTap,
    required this.onInstagramTap,
    required this.onTwitterTap,
  });

  @override
  State<ContactOptionsWidget> createState() => _ContactOptionsWidgetState();
}

class _ContactOptionsWidgetState extends State<ContactOptionsWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: SvgPicture.asset(
            'assets/images/ic_phone.svg',
            width: 42.w,
            height: 42.h,
            colorFilter: ColorFilter.mode(
              ColorsManager.offWhite,
              BlendMode.srcIn,
            ),
          ),
          onPressed: widget.onPhoneTap,
        ),
        IconButton(
          icon: SvgPicture.asset(
            'assets/images/ic_instagram.svg',
            width: 42.w,
            height: 42.h,
            colorFilter: ColorFilter.mode(
              ColorsManager.offWhite,
              BlendMode.srcIn,
            ),
          ),
          onPressed: widget.onInstagramTap,
        ),
        IconButton(
          icon: SvgPicture.asset(
            'assets/images/ic_x.svg',
            width: 48.w,
            height: 48.h,
            colorFilter: ColorFilter.mode(
              ColorsManager.offWhite,
              BlendMode.srcIn,
            ),
          ),
          onPressed: widget.onTwitterTap,
        ),
      ],
    );
  }
}
