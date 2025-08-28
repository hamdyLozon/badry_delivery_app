import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class ErrorTextWidget extends StatelessWidget {
  final String errorMessage;
  const ErrorTextWidget({super.key, required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.font16WhiteBold,
      ),
    );
  }
}
