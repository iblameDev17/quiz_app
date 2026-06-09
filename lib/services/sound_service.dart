import 'package:flutter/services.dart';

class SoundService {
  SoundService._();

  static final SoundService instance = SoundService._();

  Future<void> tap() async {
    try {
      await SystemSound.play(SystemSoundType.click);
    } catch (_) {
      try {
        await HapticFeedback.selectionClick();
      } catch (_) {
        // Keep interaction safe even if platform feedback is unavailable.
      }
    }
  }

  Future<void> success() async {
    try {
      await SystemSound.play(SystemSoundType.alert);
    } catch (_) {
      try {
        await HapticFeedback.lightImpact();
      } catch (_) {
        // Keep interaction safe even if platform feedback is unavailable.
      }
    }
  }
}
