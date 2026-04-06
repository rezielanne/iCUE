import 'package:flutter/material.dart';
import 'package:icue_ph/theme/app_theme.dart';
import 'package:icue_ph/ui/auth/landing_screen.dart';

void main() {
  runApp(const ICueApp());
}

class ICueApp extends StatelessWidget {
  const ICueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iCUE PH – Your Daily Source of Truth',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const LandingScreen(),
    );
  }
}

