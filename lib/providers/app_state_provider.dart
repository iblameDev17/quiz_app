import 'package:flutter/material.dart';

import '../services/local_storage_service.dart';

class AppStateProvider extends ChangeNotifier {
  static const _themeKey = 'theme_dark';
  static const _onboardingKey = 'onboarding_done';
  static const _soundKey = 'sound_enabled';

  bool _darkMode = false;
  bool _onboardingSeen = false;
  bool _soundEnabled = true;
  bool _isReady = false;

  bool get darkMode => _darkMode;
  bool get onboardingSeen => _onboardingSeen;
  bool get soundEnabled => _soundEnabled;
  bool get isReady => _isReady;

  Future<void> init() async {
    _darkMode = await LocalStorageService.instance.getBool(_themeKey);
    _onboardingSeen = await LocalStorageService.instance.getBool(_onboardingKey);
    _soundEnabled = await LocalStorageService.instance.getBool(_soundKey, fallback: true);
    _isReady = true;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _darkMode = !_darkMode;
    await LocalStorageService.instance.saveBool(_themeKey, _darkMode);
    notifyListeners();
  }

  Future<void> toggleSound() async {
    _soundEnabled = !_soundEnabled;
    await LocalStorageService.instance.saveBool(_soundKey, _soundEnabled);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingSeen = true;
    await LocalStorageService.instance.saveBool(_onboardingKey, true);
    notifyListeners();
  }
}
