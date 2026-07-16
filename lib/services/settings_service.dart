import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';

class SettingsService {
  static final SettingsService instance = SettingsService._internal();
  SettingsService._internal();

  late SharedPreferences _prefs;
  late AppSettings _settings;

  AppSettings get settings => _settings;

  // Convenience getters
  double get textSize => _settings.textSize;
  Color get textColor => _settings.textColor;
  double get bgOpacity => _settings.bgOpacity;
  bool get mirrorH => _settings.mirrorH;
  bool get mirrorV => _settings.mirrorV;
  double get scrollSpeed => _settings.scrollSpeed;
  String get scrollMode => _settings.scrollMode;
  String get language => _settings.language;
  String get orientation => _settings.orientation;
  bool get onboardingComplete => _settings.onboardingComplete;
  int get selectedFps => _settings.selectedFps;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _settings = _load();
  }

  AppSettings _load() {
    return AppSettings(
      textSize: _prefs.getDouble('textSize') ?? 28.0,
      textColor: Color(_prefs.getInt('textColor') ?? 0xFFFFFFFF),
      bgOpacity: _prefs.getDouble('bgOpacity') ?? 0.7,
      mirrorH: _prefs.getBool('mirrorH') ?? false,
      mirrorV: _prefs.getBool('mirrorV') ?? false,
      orientation: _prefs.getString('orientation') ?? 'portrait',
      scrollSpeed: _prefs.getDouble('scrollSpeed') ?? 80.0,
      scrollMode: _prefs.getString('scrollMode') ?? 'manual',
      language: _prefs.getString('language') ?? 'en',
      onboardingComplete: _prefs.getBool('onboardingComplete') ?? false,
      selectedFps: _prefs.getInt('selectedFps') ?? 30,
    );
  }

  Future<void> save(AppSettings settings) async {
    _settings = settings;
    await Future.wait([
      _prefs.setDouble('textSize', settings.textSize),
      _prefs.setInt('textColor', settings.textColor.toARGB32()),
      _prefs.setDouble('bgOpacity', settings.bgOpacity),
      _prefs.setBool('mirrorH', settings.mirrorH),
      _prefs.setBool('mirrorV', settings.mirrorV),
      _prefs.setString('orientation', settings.orientation),
      _prefs.setDouble('scrollSpeed', settings.scrollSpeed),
      _prefs.setString('scrollMode', settings.scrollMode),
      _prefs.setString('language', settings.language),
      _prefs.setBool('onboardingComplete', settings.onboardingComplete),
      _prefs.setInt('selectedFps', settings.selectedFps),
    ]);
  }

  Future<void> update(AppSettings Function(AppSettings) updater) async {
    await save(updater(_settings));
  }

  Future<void> setOnboardingComplete() async {
    await update((s) => s.copyWith(onboardingComplete: true));
  }
}
