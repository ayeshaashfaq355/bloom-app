import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bloom_card.dart';
import '../../data/models/habit.dart';
import '../../data/providers/app_state.dart';

/// Section 2.5 — Habit Details: streak stat, growth heatmap (styled as
/// blooming cells rather than GitHub-style squares), history log.
class HabitDetailsScreen extends ConsumerWidget {
  const HabitDetailsScreen({super.key, required this.habit});
  final Habit habit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = AppColors.forCategory(habit.category.label);

    return Scaffold(
      appBar: AppBar(title: Text(habit.name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: accent.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(16)),
                alignment: Alignment.center,
                child: Text(habit.icon, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(habit.name, style: Theme.of(context).textTheme.headlineMedium),
                    Text('${habit.category.label} · grows a ${habit.category.plant}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(child: _StatCard(label: 'Current streak', value: '${habit.streak} days', emoji: '🌱')),
              const SizedBox(width: 10),
              Expanded(
                  child: _StatCard(
                      label: 'Reminder',
                      value: DateFormat.jm().format(DateTime(0, 0, 0, habit.reminderTime.hour, habit.reminderTime.minute)),
                      emoji: '⏰')),
            ],
          ),
          const SizedBox(height: 18),
          Text('Growth history', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('Your growth story starts today.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
          const SizedBox(height: 10),
          BloomCard(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(28, (i) {
                final bloomed = i < habit.streak;
                return Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: bloomed ? AppColors.success.withValues(alpha: 0.8) : AppColors.sage.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: bloomed ? const Text('🌸', style: TextStyle(fontSize: 10)) : null,
                );
              }),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(onPressed: () {}, child: const Text('Skip today')),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(onPressed: () {}, child: const Text('Edit habit')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.emoji});
  final String label, value, emoji;

  @override
  Widget build(BuildContext context) {
    return BloomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
          Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
        ],
      ),
    );
  }
}
