import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Zylu HR';
  static const String appTagline = 'Employee Management';

  // Brand Colors — Black & White only
  static const Color primaryColor = Color(0xFF000000);
  static const Color secondaryColor = Color(0xFF1A1A1A);
  static const Color accentColor = Color(0xFF333333);

  // Gradient — dark premium black
  static const List<Color> splashGradient = [
    Color(0xFF0A0A0A),
    Color(0xFF1C1C1C),
    Color(0xFF2D2D2D),
  ];

  // Status Colors
  static const Color activeGreen = Color(0xFF00E676);
  static const Color inactiveGray = Color(0xFF757575);
  static const Color seniorBadgeColor = Color(0xFF00E676);

  // Text Colors
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF999999);

  // Background
  static const Color bgLight = Color(0xFFF5F5F5);
  static const Color bgCard = Color(0xFFFFFFFF);
  static const Color bgDark = Color(0xFF0A0A0A);

  // Glass Effect
  static const Color glassWhite = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);

  // Spacing
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 20.0;
  static const double radiusXL = 30.0;

  // Animation
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration animationFast = Duration(milliseconds: 300);
  static const Duration animationMedium = Duration(milliseconds: 600);

  static const List<String> avatarPalette = [
    '#6C63FF',
    '#00C9A7',
    '#FF6584',
    '#FFB800',
    '#4D96FF',
    '#FF7849',
    '#9B5DE5',
    '#00BBF9',
  ];
}
