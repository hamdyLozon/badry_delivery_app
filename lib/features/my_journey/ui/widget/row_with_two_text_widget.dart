import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class RowWithTwoTextWidget extends StatelessWidget {
  final String firstText;
  final String secoundText;

  const RowWithTwoTextWidget({
    super.key,
    required this.firstText,
    required this.secoundText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          firstText,
          style: TextStyles.font14DeepGrayRegular,
        ),
        Expanded(
          child: Text(
            secoundText,
            style: TextStyles.font14DeepGrayRegular,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
