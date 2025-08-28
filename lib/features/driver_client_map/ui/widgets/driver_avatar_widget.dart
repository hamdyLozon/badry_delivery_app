import 'package:badry_flutter_app/core/networking/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverAvatarWidget extends StatelessWidget {
  final String imageUrl;
  const DriverAvatarWidget({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30.r, // Outer circle radius
      child: ClipOval(
        child: Image.network(
          '${ApiConstants.apiBaseUrl}public/$imageUrl',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.person, size: 30, color: Colors.grey[600]);
          },
        ),
      ),
    );
  }
}
