import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class StartTripButtonWidget extends StatelessWidget {
  const StartTripButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: CustomButton(
        onPressed: () {},
        minWidth: double.infinity,
        buttonName: 'ابدأ الرحلة',
        child: Text(
          'ابدأ الرحلة',
          style: TextStyles.font16DarkerGrayBold,
        ),
      ),
    );
  }
}
