import 'package:flutter/material.dart';

void successBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.grey,
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 1),
      content: Text(message),
    ),
  );
}
