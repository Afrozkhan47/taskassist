import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Text(
          'Login Screen Placeholder',
          style: TextStyle(color: AppColors.textColor),
        ),
      ),
    );
  }
}
