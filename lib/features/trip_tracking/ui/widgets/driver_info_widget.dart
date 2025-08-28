import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DriverInfoWidget extends StatelessWidget {
  const DriverInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                color: Colors.grey.shade200,
                child: const Icon(Icons.person),
              ),
            ),
          ),
          horizontalSpace(8),
          Expanded(
            child: Text(
              'محمد أحمد',
              style: TextStyles.font14VeryDarkNavyBold,
            ),
          ),
          Row(
            children: [
              SvgPicture.asset(
                'assets/images/ic_message.svg',
                width: 36.r,
                height: 36.r,
              ),
              horizontalSpace(10),
              SvgPicture.asset(
                'assets/images/ic_call.svg',
                width: 36.r,
                height: 36.r,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
