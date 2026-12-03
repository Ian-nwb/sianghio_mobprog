import 'package:flutter/material.dart';

// Values used in many places: the app name and its colors.

class AppStrings {
  AppStrings._();

  static const String appName = 'Sianghio Larpbook';
}

// Enhancement 5: the Sianghio Larpbook color palette (teal and mint).
class AppColors {
  AppColors._();

  // Main brand color, used for the app bar title, the like button,
  // and the selected bottom navigation item.
  static const Color primary = Color.fromARGB(255, 255, 25, 0);
  static const Color primaryLight = Color(0xFFB2DFDB);
  static const Color white = Colors.white;
  static const Color black = Color(0xFF1C2B2A);
  static const Color grey = Color(0xFF7A8C8A);
  static const Color lightGrey = Color(0xFFE6F2F0);
  static const Color background = Color(0xFFF1F8F7);
}
