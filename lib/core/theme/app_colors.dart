import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFF1F5F9);
  static const Color lightTextPrimary = ink;
  static const Color lightTextSecondary = Color(0xFF526570);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightErrorContainer = Color(0xFFFDECEC);

  static const Color darkBackground = Color(0xFF0A1921);
  static const Color darkSurface = ink;
  static const Color darkSurfaceMuted = Color(0xFF163240);
  static const Color darkPrimaryContainer = Color(0xFF0E4A5C);
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF9FB3BE);
  static const Color darkBorder = Color(0xFF234454);
  static const Color darkErrorContainer = Color(0xFF4A1D21);
}
