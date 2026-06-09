import 'package:flutter/material.dart';

class GradientScaffold extends StatelessWidget {
  const GradientScaffold({
    super.key,
    required this.child,
    this.colors = const [Color(0xFFF1F7FF), Color(0xFFE9FFF9)],
    this.darkColors = const [Color(0xFF0E1735), Color(0xFF1A2248)],
  });

  final Widget child;
  final List<Color> colors;
  final List<Color> darkColors;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColors = isDark ? darkColors : colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: activeColors, begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: SafeArea(child: child),
    );
  }
}
