import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  TtsService._();

  static final TtsService instance = TtsService._();
  final FlutterTts _tts = FlutterTts();

  Future<void> init() async {
    try {
      await _tts.setSpeechRate(0.42);
      await _tts.setPitch(1.08);
    } catch (_) {
      // Keep app stable if TTS initialization is not available on this device.
    }
  }

  Future<void> speak(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {
      // Ignore TTS failures to avoid breaking lesson screens.
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {
      // No-op.
    }
  }
}
