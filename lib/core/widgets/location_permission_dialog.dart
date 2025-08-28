import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationPermissionDialog extends StatelessWidget {
  final String message;
  const LocationPermissionDialog({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/images/animation_location.json',
              width: 120,
              height: 120,
              repeat: true,
            ),
            verticalSpace(16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyles.font16BlackRegular,
            ),
            verticalSpace(24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("إلغاء", style: TextStyles.font14BlackMedium),
                  ),
                ),
                horizontalSpace(8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsManager.appPrimaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () async {
                      await openAppSettings();
                      Navigator.pop(context);
                    },
                    child: Text("فتح الإعدادات",
                        style: TextStyles.font14WhiteMedium),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
