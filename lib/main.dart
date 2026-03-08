import 'package:flutter/material.dart';
import 'package:green_mart/core/functions/colors.dart';
// import 'package:green_mart/featuers/intro/splash_screen.dart';
import 'package:green_mart/featuers/main/main_app_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});
  

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: appcolors.backcolor,
        appBarTheme: AppBarTheme(backgroundColor:appcolors.backcolor,)
      ),
      debugShowCheckedModeBanner: false,
      home:
       const MainAppScreen(),
    );
  }
}
