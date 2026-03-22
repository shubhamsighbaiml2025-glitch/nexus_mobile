import 'package:flutter/material.dart';

class UIHelpers {
  // Standard vertical spacing
  static const Widget verticalSpaceSmall = SizedBox(height: 10);
  static const Widget verticalSpaceMedium = SizedBox(height: 25);

  // Quick Snackbars
  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.deepPurple,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}