import 'package:flutter/material.dart';

class AppSettings {
  final double textSize;
  final Color textColor;
  final double bgOpacity;
  final bool mirrorH;
  final bool mirrorV;
  final String orientation; // 'portrait' | 'landscape'
  final double scrollSpeed;
  final String scrollMode; // 'manual' | 'auto'
  final String language;
  final bool onboardingComplete;
  final int selectedFps; // 30 | 60

  const AppSettings({
    this.textSize = 28.0,
    this.textColor = const Color(0xFFFFFFFF),
    this.bgOpacity = 0.7,
    this.mirrorH = false,
    this.mirrorV = false,
    this.orientation = 'portrait',
    this.scrollSpeed = 80.0,
    this.scrollMode = 'manual',
    this.language = 'en',
    this.onboardingComplete = false,
    this.selectedFps = 30,
  });

  AppSettings copyWith({
    double? textSize,
    Color? textColor,
    double? bgOpacity,
    bool? mirrorH,
    bool? mirrorV,
    String? orientation,
    double? scrollSpeed,
    String? scrollMode,
    String? language,
    bool? onboardingComplete,
    int? selectedFps,
  }) {
    return AppSettings(
      textSize: textSize ?? this.textSize,
      textColor: textColor ?? this.textColor,
      bgOpacity: bgOpacity ?? this.bgOpacity,
      mirrorH: mirrorH ?? this.mirrorH,
      mirrorV: mirrorV ?? this.mirrorV,
      orientation: orientation ?? this.orientation,
      scrollSpeed: scrollSpeed ?? this.scrollSpeed,
      scrollMode: scrollMode ?? this.scrollMode,
      language: language ?? this.language,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      selectedFps: selectedFps ?? this.selectedFps,
    );
  }
}
