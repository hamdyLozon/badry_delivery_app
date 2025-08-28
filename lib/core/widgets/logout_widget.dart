import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LogoutWidget extends StatelessWidget {
  final void Function() logoutButtonPressed;
  const LogoutWidget({super.key, required this.logoutButtonPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      contentPadding: const EdgeInsets.all(16),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset(
            'assets/images/logout.json',
            height: 120,
            repeat: true,
          ),
          const SizedBox(height: 16),
          Text(
            'هل أنت متأكد أنك تريد تسجيل الخروج؟',
            style: TextStyles.font16DarkerGrayBold,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'إلغاء',
                  style: TextStyles.font14AmberBold,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.appPrimaryColor,
                ),
                onPressed: logoutButtonPressed,
                child: Text(
                  'تسجيل الخروج',
                  style: TextStyles.font14DarkGrayBold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
