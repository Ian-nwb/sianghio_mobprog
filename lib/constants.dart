import 'package:flutter/material.dart';

// Values used in many places: the app name and its colors.

// Enhancement 4: the app is renamed to Sianghio Larpbook.
class AppStrings {
  AppStrings._();

  static const String appName = 'Sianghio Larpbook';
}

// Enhancement 5: the Sianghio Larpbook color palette (red and warm white).
class AppColors {
  AppColors._();

  // Main brand color, used for the app bar title, the like button,
  // and the selected bottom navigation item.
  static const Color primary = Color(0xFFFF1900);
  // Soft red, used behind avatars without a picture.
  static const Color primaryLight = Color(0xFFFFD6D1);
  static const Color white = Colors.white;
  static const Color black = Color(0xFF2B1D1B);
  static const Color grey = Color(0xFF8C7A78);
  static const Color lightGrey = Color(0xFFF5E9E7);
  static const Color background = Color(0xFFFFF6F4);
}
