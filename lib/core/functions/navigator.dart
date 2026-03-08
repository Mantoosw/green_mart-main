import 'package:flutter/material.dart';

class AppNavigator {

  // push
  static void push(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // pushReplacement
  static void pushReplacement(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // pop
  static void pop(BuildContext context) {
    Navigator.pop(context);
  }

}
