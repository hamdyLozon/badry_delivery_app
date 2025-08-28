import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class TwoTextWithRowWidget extends StatelessWidget {
  final String whiteText;
  final String amberText;
  const TwoTextWithRowWidget(
      {super.key, required this.whiteText, required this.amberText});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          whiteText,
          style: TextStyles.font16WhiteBold,
        ),
        Text(
          amberText,
          style: TextStyles.font16AmberMedium,
        ),
      ],
    );
  }
}
