import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:quizapp/core/theme/app_theme.dart';
import 'package:quizapp/providers/app_state_provider.dart';
import 'package:quizapp/providers/leaderboard_provider.dart';
import 'package:quizapp/providers/profile_provider.dart';
import 'package:quizapp/providers/progress_provider.dart';
import 'package:quizapp/providers/quiz_provider.dart';
import 'package:quizapp/screens/onboarding_screen.dart';
import 'package:quizapp/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KidsLearningApp());
}

class KidsLearningApp extends StatelessWidget {
  const KidsLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()..init()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()..init()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()..init()),
        ChangeNotifierProvider(create: (_) => LeaderboardProvider()..init()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
      ],
      child: Consumer<AppStateProvider>(
        builder: (context, appState, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Kids Learning',
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: appState.darkMode ? ThemeMode.dark : ThemeMode.light,
            home: const SplashScreen(),
            routes: {
              OnboardingScreen.route: (_) => const OnboardingScreen(),
            },
          );
        },
      ),
    );
  }
}
