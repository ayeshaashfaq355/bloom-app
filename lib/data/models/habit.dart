import 'package:flutter/material.dart';

/// Section 5 — Habit categories, each mapped to a plant family in the Garden.
enum HabitCategory { health, study, mindfulness, work, creativity, social, finance, custom }

extension HabitCategoryX on HabitCategory {
  String get label {
    switch (this) {
      case HabitCategory.health:
        return 'Health';
      case HabitCategory.study:
        return 'Study';
      case HabitCategory.mindfulness:
        return 'Mindfulness';
      case HabitCategory.work:
        return 'Work';
      case HabitCategory.creativity:
        return 'Creativity';
      case HabitCategory.social:
        return 'Social';
      case HabitCategory.finance:
        return 'Finance';
      case HabitCategory.custom:
        return 'Custom';
    }
  }

  /// Which plant this category grows in the Garden (Section 4).
  String get plant {
    switch (this) {
      case HabitCategory.health:
        return 'Sturdy tree';
      case HabitCategory.study:
        return 'Sunflower';
      case HabitCategory.mindfulness:
        return 'Lavender';
      case HabitCategory.work:
        return 'Rose';
      case HabitCategory.creativity:
        return 'Wildflower';
      case HabitCategory.social:
        return 'Daisy';
      case HabitCategory.finance:
        return 'Succulent';
      case HabitCategory.custom:
        return 'Sprout';
    }
  }
}

enum HabitDifficulty { easy, medium, hard }

extension HabitDifficultyX on HabitDifficulty {
  String get label {
    switch (this) {
      case HabitDifficulty.easy:
        return 'Easy';
      case HabitDifficulty.medium:
        return 'Medium';
      case HabitDifficulty.hard:
        return 'Hard';
    }
  }

  /// XP yield by difficulty (Section 3).
  int get xpValue {
    switch (this) {
      case HabitDifficulty.easy:
        return 10;
      case HabitDifficulty.medium:
        return 20;
      case HabitDifficulty.hard:
        return 35;
    }
  }
}

enum TimeBlock { morning, afternoon, evening }

class Habit {
  Habit({
    required this.id,
    required this.name,
    required this.icon,
    required this.category,
    required this.difficulty,
    required this.reminderTime,
    required this.timeBlock,
    this.completedToday = false,
    this.streak = 0,
    List<DateTime>? history,
    this.notes = const [],
  }) : history = history ?? [];

  final String id;
  final String name;
  final String icon; // small flat-illustration emoji stand-in
  final HabitCategory category;
  final HabitDifficulty difficulty;
  final TimeOfDay reminderTime;
  final TimeBlock timeBlock;
  bool completedToday;
  int streak;
  final List<DateTime> history;
  final List<String> notes;

  Habit copyWith({bool? completedToday, int? streak}) {
    return Habit(
      id: id,
      name: name,
      icon: icon,
      category: category,
      difficulty: difficulty,
      reminderTime: reminderTime,
      timeBlock: timeBlock,
      completedToday: completedToday ?? this.completedToday,
      streak: streak ?? this.streak,
      history: history,
      notes: notes,
    );
  }
}
