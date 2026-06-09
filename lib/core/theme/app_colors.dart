import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2B7FFF);
  static const Color secondary = Color(0xFF23C4B8);
  static const Color accent = Color(0xFFFFB648);
  static const Color pink = Color(0xFFFF6FAE);
  static const Color surfaceLight = Color(0xFFF8FAFF);
  static const Color ink = Color(0xFF1B2559);
}

class AppGradients {
  static const LinearGradient sky = LinearGradient(
    colors: [Color(0xFF74A5FF), Color(0xFF66D6C8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient candy = LinearGradient(
    colors: [Color(0xFFFF8CC9), Color(0xFFFFC67C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient violetBlue = LinearGradient(
    colors: [Color(0xFF5C7CFF), Color(0xFF7D57FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
