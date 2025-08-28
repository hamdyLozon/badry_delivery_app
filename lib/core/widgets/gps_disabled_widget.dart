import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';

class GpsDisabledWidget extends StatelessWidget {
  const GpsDisabledWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Circular GPS icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade200,
                ),
                child: Lottie.asset(
                  'assets/images/enable_location.json',
                  width: 120,
                  height: 120,
                  repeat: true,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'يرجى تفعيل الموقع لاستخدام الخريطة',
                textAlign: TextAlign.center,
                style: TextStyles.font16BlackRegular,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Geolocator.openLocationSettings();
                },
                icon: const Icon(Icons.settings),
                label: Text('فتح إعدادات الموقع',
                    style: TextStyles.font14WhiteMedium),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsManager.amber,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
