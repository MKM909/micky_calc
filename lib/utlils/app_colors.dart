import 'package:flutter/material.dart';
import 'theme_manager.dart';

/// Central place to manage all calculator colors.
/// This class decides whether to return light or dark colors
/// based on ThemeManager.isDarkMode.
class AppColors {
  AppColors._();

  // Background gradient
  static List<Color> get backgroundGradient => ThemeManager.instance.isDarkMode
      ? [const Color(0xFF0F2027), const Color(0xFF2C5364)]
      : [Colors.white, const Color(0xFFE0E0E0)];

  // Frosted button background
  static Color get frostedBackground => ThemeManager.instance.isDarkMode
      ? Colors.white.withValues(alpha:0.1)
      : Colors.black.withValues(alpha:0.1);

  // Frosted border
  static Color get frostedBorder => ThemeManager.instance.isDarkMode
      ? Colors.white.withValues(alpha: 0.25)
      : Colors.black.withValues(alpha:0.15);

  // Button text/icon
  static Color get buttonText =>
      ThemeManager.instance.isDarkMode ? Colors.white : Colors.white;

  // Expression text
  static Color get expressionText => ThemeManager.instance.isDarkMode
      ? Colors.white70
      : Colors.black54;

  // Result text
  static Color get resultText => ThemeManager.instance.isDarkMode
      ? Colors.white
      : Colors.black;

  // Background color
  static Gradient? get bgGradient => ThemeManager.instance.isDarkMode
      ? LinearGradient(
      colors: [
        Colors.deepPurple.shade900,
        Colors.black,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,)
      : LinearGradient(
      colors: [
       //Colors.deepPurple.shade900,
        Colors.deepPurple.shade700,
        Colors.white,
      ],
      tileMode: TileMode.clamp,
      begin: Alignment.topCenter,
      end: Alignment.bottomRight,);

}