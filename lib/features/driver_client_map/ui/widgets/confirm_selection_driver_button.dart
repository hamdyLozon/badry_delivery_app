import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class ConfirmSelectionDriverButton extends StatelessWidget {
  final void Function() onPressed;
  const ConfirmSelectionDriverButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10), topRight: Radius.circular(10)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 6,
              spreadRadius: 2,
              offset: Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: CustomButton(
          onPressed: onPressed,
          buttonName: 'تأكيد السائق',
        ),
      ),
    );
  }
}
