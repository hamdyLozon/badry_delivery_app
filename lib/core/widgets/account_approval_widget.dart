import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class AccountApprovalWidget extends StatelessWidget {
  final String message;
  const AccountApprovalWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Text(
          message,
          style: TextStyles.font20VeryLightGrayMedium,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
