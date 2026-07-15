import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/habit.dart';
import '../models/achievement.dart';
import '../sample_data.dart';

/// Section 3 — "The Bloom Journey": six growth stages driven by streak length.
class BloomStage {
  const BloomStage(this.label, this.emoji, this.minDays, this.maxDays, this.feeling);
  final String label;
  final String emoji;
  final int minDays;
  final int maxDays; // -1 = open-ended
  final String feeling;

  static const stages = [
    BloomStage('Seed', '🌱', 1, 3, '"You planted something."'),
    BloomStage('Sprout', '🌿', 4, 7, '"It\'s alive."'),
    BloomStage('Bud', '🌷', 8, 14, '"Something\'s forming."'),
    BloomStage('Flower', '🌸', 15, 30, '"You\'ve grown something beautiful."'),
    BloomStage('Bloom', '🌺', 31, 60, '"Full bloom — this is a lifestyle now."'),
    BloomStage('Magical Garden', '🌳', 61, -1, '"You\'ve built an ecosystem."'),
  ];

  static BloomStage forStreak(int days) {
    for (final s in stages) {
      if (days >= s.minDays && (s.maxDays == -1 || days <= s.maxDays)) return s;
    }
    return stages.first;
  }
}

@immutable
class AppState {
  const AppState({
    required this.habits,
    required this.achievements,
    required this.xp,
    required this.coins,
    required this.streakDays,
    required this.longestStreak,
    required this.freezeTokens,
    required this.themeMode,
    required this.onboardingComplete,
    required this.focusAreas,
    this.todayMood,
  });

  final List<Habit> habits;
  final List<Achievement> achievements;
  final int xp;
  final int coins;
  final int streakDays;
  final int longestStreak;
  final int freezeTokens;
  final ThemeMode themeMode;
  final bool onboardingComplete;
  final List<String> focusAreas;
  final String? todayMood;

  int get level => (xp ~/ 100) + 1;
  double get levelProgress => (xp % 100) / 100;
  int get completedTodayCount => habits.where((h) => h.completedToday).length;
  double get todayProgress => habits.isEmpty ? 0 : completedTodayCount / habits.length;
  BloomStage get stage => BloomStage.forStreak(streakDays);

  AppState copyWith({
    List<Habit>? habits,
    List<Achievement>? achievements,
    int? xp,
    int? coins,
    int? streakDays,
    int? longestStreak,
    int? freezeTokens,
    ThemeMode? themeMode,
    bool? onboardingComplete,
    List<String>? focusAreas,
    String? todayMood,
  }) {
    return AppState(
      habits: habits ?? this.habits,
      achievements: achievements ?? this.achievements,
      xp: xp ?? this.xp,
      coins: coins ?? this.coins,
      streakDays: streakDays ?? this.streakDays,
      longestStreak: longestStreak ?? this.longestStreak,
      freezeTokens: freezeTokens ?? this.freezeTokens,
      themeMode: themeMode ?? this.themeMode,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      focusAreas: focusAreas ?? this.focusAreas,
      todayMood: todayMood ?? this.todayMood,
    );
  }
}

class AppStateNotifier extends StateNotifier<AppState> {
  AppStateNotifier()
      : super(AppState(
          habits: seedHabits(),
          achievements: seedAchievements(),
          xp: 320,
          coins: 40,
          streakDays: 12,
          longestStreak: 18,
          freezeTokens: 1,
          themeMode: ThemeMode.light,
          onboardingComplete: false,
          focusAreas: const [],
        ));

  /// Section 5 — Completion Animation: tap → XP/coins update → streak &
  /// achievements recompute. Un-completing a habit reverses the reward.
  void toggleHabit(String id) {
    final habits = [
      for (final h in state.habits)
        if (h.id == id) h.copyWith(completedToday: !h.completedToday, streak: h.completedToday ? h.streak - 1 : h.streak + 1) else h,
    ];
    final toggled = habits.firstWhere((h) => h.id == id);
    final delta = toggled.completedToday ? toggled.difficulty.xpValue : -toggled.difficulty.xpValue;
    final coinDelta = toggled.completedToday ? 2 : -2;

    final allDone = habits.isNotEmpty && habits.every((h) => h.completedToday);
    final newStreak = allDone ? state.streakDays + (state.streakDays == 0 ? 1 : 0) : state.streakDays;

    state = state.copyWith(
      habits: habits,
      xp: (state.xp + delta).clamp(0, 1 << 30),
      coins: (state.coins + coinDelta).clamp(0, 1 << 30),
      streakDays: newStreak,
      longestStreak: newStreak > state.longestStreak ? newStreak : state.longestStreak,
    );
  }

  void addHabit(Habit habit) {
    state = state.copyWith(habits: [...state.habits, habit]);
  }

  void setMood(String mood) => state = state.copyWith(todayMood: mood);

  void setThemeMode(ThemeMode mode) => state = state.copyWith(themeMode: mode);

  void useFreezeToken() {
    if (state.freezeTokens <= 0) return;
    state = state.copyWith(freezeTokens: state.freezeTokens - 1);
  }

  void completeOnboarding(List<String> focusAreas) {
    state = state.copyWith(onboardingComplete: true, focusAreas: focusAreas);
  }
}

final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>((ref) {
  return AppStateNotifier();
});
