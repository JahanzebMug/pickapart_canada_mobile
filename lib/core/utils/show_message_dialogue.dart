import 'package:flutter/material.dart';
import 'package:picksapart/core/widgets/common/message_dialogue.dart';

void showMessageDialog(BuildContext context, String message,
    {bool isError = false,
    bool isWarning = false,
    bool isLoginWarning = false}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      Future.delayed(const Duration(seconds: 3), () {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      });
      return MessageDialog(
        message: message,
        isError: isError,
        warning: isWarning,
        isLoginWarning: isLoginWarning,
      );
    },
  );
}
