import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Core palette — deep navy + electric coral
  static const Color background = Color(0xFF0D0F1A);
  static const Color surface = Color(0xFF1A1D2E);
  static const Color surfaceElevated = Color(0xFF252840);
  static const Color surfaceHighlight = Color(0xFF2E3250);

  // Brand accents
  static const Color primary = Color(0xFFFF6B6B); // Electric coral
  static const Color primaryDark = Color(0xFFE85555);
  static const Color secondary = Color(0xFFFFB347); // Amber
  static const Color accent = Color(0xFF6C63FF); // Indigo violet

  // Text
  static const Color textPrimary = Color(0xFFF0F0FF);
  static const Color textSecondary = Color(0xFFB0B3CC);
  static const Color textMuted = Color(0xFF6B6F8C);

  // Gradient stops
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [Color(0xFF1A1D2E), Color(0xFF252840)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0D0F1A), Color(0xFF1A1D2E), Color(0xFF252840)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Teleprompter text color palette (8 options — FR-DISP-003)
  static const List<Color> teleprompterTextColors = [
    Color(0xFFFFFFFF), // White
    Color(0xFFFFFF00), // Yellow
    Color(0xFF00FFFF), // Cyan
    Color(0xFF00FF88), // Green
    Color(0xFFFF88CC), // Pink
    Color(0xFFFF6B6B), // Coral/Red
    Color(0xFFFFB347), // Orange
    Color(0xFF88CCFF), // Light Blue
  ];

  // Status colors
  static const Color recording = Color(0xFFFF4444);
  static const Color paused = Color(0xFFFFB347);
  static const Color success = Color(0xFF4CAF50);
}
