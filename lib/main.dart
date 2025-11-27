import 'package:flutter/material.dart';
import 'package:ui_layouts/colors.dart';
import 'package:ui_layouts/signup_screen.dart';
import 'package:ui_layouts/textstyles.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SignUp Screen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
        fontFamily: AppTextStyles.poppins,
      ),

      home: const SignUpScreen(),
    );
  }
}
