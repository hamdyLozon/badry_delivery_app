import 'package:badry_flutter_app/core/widgets/error_dialog.dart';
import 'package:badry_flutter_app/core/widgets/success_dialog.dart';
import 'package:flutter/material.dart';

void showSuccessDialog({
  required BuildContext context,
  required String title,
  String? description,
  required String buttonName,
}) {
  // Close any existing dialogs
  Navigator.of(context).pop();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return SuccessDialog(
        title: title,
        description: description,
        buttonName: buttonName,
      );
    },
  );
}

void showErrorDialog(BuildContext context, String error,
    {bool popBefore = true, String buttonText = 'موافق'}) {
  if (popBefore && Navigator.canPop(context)) {
    Navigator.of(context).pop();
  }

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return ErrorDialog(
        errorMessage: error,
        buttonText: buttonText,
      );
    },
  );
}
