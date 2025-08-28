import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class RowWithTextAndArrowIconWidget extends StatelessWidget {
  final String text;
  final Icon? icon;
  final IconData? iconData;
  const RowWithTextAndArrowIconWidget(
      {super.key, required this.text, this.icon, this.iconData});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            text,
            style: TextStyles.font16LighterGrayRegular,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        icon ??
            Icon(
              iconData ?? Icons.keyboard_arrow_down_outlined,
              size: 24,
              color: ColorsManager.lighterGray,
            ),
      ],
    );
  }
}
