import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'data/providers/app_state.dart';
import 'features/splash/splash_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/shell/main_shell.dart';
import 'features/habits/habit_details_screen.dart';
import 'features/habits/add_habit_screen.dart';
import 'features/streak/streak_screen.dart';
import 'features/achievements/achievements_screen.dart';
import 'features/statistics/statistics_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/habits/daily_habits_screen.dart';
import 'data/models/habit.dart';

class BloomApp extends ConsumerWidget {
  const BloomApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appStateProvider.select((s) => s.themeMode));

    return MaterialApp(
      title: 'Bloom',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/home': (_) => const MainShell(),
        '/streak': (_) => const StreakScreen(),
        '/achievements': (_) => const AchievementsScreen(),
        '/statistics': (_) => const StatisticsScreen(),
        '/settings': (_) => const SettingsScreen(),
        '/add-habit': (_) => const AddHabitScreen(),
        '/daily-habits': (_) => const DailyHabitsScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/habit-details') {
          final habit = settings.arguments as Habit;
          return MaterialPageRoute(
            builder: (_) => HabitDetailsScreen(habit: habit),
          );
        }
        return null;
      },
    );
  }
}
