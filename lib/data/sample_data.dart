import 'package:flutter/material.dart';
import 'models/habit.dart';
import 'models/achievement.dart';

/// Starter content so the app has something to show on first run.
/// In a production build this would come from local persistence instead.
List<Habit> seedHabits() {
  return [
    Habit(
      id: 'h1',
      name: 'Drink water',
      icon: '💧',
      category: HabitCategory.health,
      difficulty: HabitDifficulty.easy,
      reminderTime: const TimeOfDay(hour: 7, minute: 30),
      timeBlock: TimeBlock.morning,
      completedToday: true,
      streak: 12,
    ),
    Habit(
      id: 'h2',
      name: '5 min meditation',
      icon: '🧘',
      category: HabitCategory.mindfulness,
      difficulty: HabitDifficulty.easy,
      reminderTime: const TimeOfDay(hour: 8, minute: 0),
      timeBlock: TimeBlock.morning,
      streak: 4,
    ),
    Habit(
      id: 'h3',
      name: 'Read 10 pages',
      icon: '📖',
      category: HabitCategory.study,
      difficulty: HabitDifficulty.medium,
      reminderTime: const TimeOfDay(hour: 21, minute: 0),
      timeBlock: TimeBlock.evening,
      streak: 9,
    ),
    Habit(
      id: 'h4',
      name: 'Stretch routine',
      icon: '🏋️',
      category: HabitCategory.health,
      difficulty: HabitDifficulty.medium,
      reminderTime: const TimeOfDay(hour: 21, minute: 30),
      timeBlock: TimeBlock.evening,
      streak: 2,
    ),
    Habit(
      id: 'h5',
      name: 'Plan tomorrow',
      icon: '🗒️',
      category: HabitCategory.work,
      difficulty: HabitDifficulty.hard,
      reminderTime: const TimeOfDay(hour: 18, minute: 0),
      timeBlock: TimeBlock.afternoon,
      streak: 0,
    ),
  ];
}

List<Achievement> seedAchievements() {
  return const [
    Achievement(
      id: 'a1',
      title: 'First Bloom',
      description: 'Complete your first habit',
      icon: '🌸',
      tier: AchievementTier.beginner,
      unlocked: true,
    ),
    Achievement(
      id: 'a2',
      title: 'Seed Planted',
      description: 'Create your first custom habit',
      icon: '🌱',
      tier: AchievementTier.beginner,
      unlocked: true,
    ),
    Achievement(
      id: 'a3',
      title: 'Morning Dew',
      description: 'Complete a habit before 8am',
      icon: '☀️',
      tier: AchievementTier.beginner,
      unlocked: true,
    ),
    Achievement(
      id: 'a4',
      title: 'First Week',
      description: 'Reach a 7-day streak',
      icon: '📅',
      tier: AchievementTier.beginner,
      unlocked: false,
      progress: 0.8,
    ),
    Achievement(
      id: 'a5',
      title: 'Butterfly Effect',
      description: 'Unlock your first butterfly',
      icon: '🦋',
      tier: AchievementTier.intermediate,
      unlocked: false,
      progress: 0.3,
    ),
    Achievement(
      id: 'a6',
      title: 'Night Bloomer',
      description: 'Complete an evening habit 10 times',
      icon: '🌙',
      tier: AchievementTier.intermediate,
      unlocked: false,
      progress: 0.5,
    ),
    Achievement(
      id: 'a7',
      title: 'Centurion',
      description: 'Complete 100 total habits',
      icon: '🏆',
      tier: AchievementTier.advanced,
      unlocked: false,
      progress: 0.15,
    ),
  ];
}
