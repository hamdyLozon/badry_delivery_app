import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class HeaderReatingSectionWidget extends StatelessWidget {
  const HeaderReatingSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/check_mark_image.png'),
        const SizedBox(height: 16),
        Text(
          'تم الانتهاء من الرحلة بنجاح',
          style: TextStyles.font16MediumLighterGrayBold,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}