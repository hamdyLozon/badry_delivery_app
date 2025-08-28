import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class InfoItemWidget extends StatelessWidget {
  final IconData? icon;
  final String text;
  final String title;
  const InfoItemWidget(
      {super.key, this.icon, required this.text, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyles.font14LightGrayMedium,
        ),
        verticalSpace(6),
        Row(
          children: [
            if (icon != null) Icon(icon, size: 16, color: Colors.black54),
            Text(
              text,
              style: TextStyles.font14VeryDarkNavyBold,
            ),
          ],
        ),
      ],
    );
  }
}
