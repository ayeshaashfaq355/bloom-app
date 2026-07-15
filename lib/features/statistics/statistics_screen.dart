import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bloom_card.dart';
import '../../core/widgets/progress_ring.dart';
import '../../data/providers/app_state.dart';
import '../../data/models/habit.dart';

/// Section 2.9 — Statistics: the analytical payoff, kept in the cozy tone
/// (a growing "vine" trend line rather than a stock-chart line).
class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});

  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen> {
  int _range = 0; // 0 week, 1 month, 2 year

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);
    final byCategory = <String, int>{};
    for (final h in state.habits) {
      byCategory[h.category.label] = (byCategory[h.category.label] ?? 0) + (h.streak > 0 ? 1 : 0);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              for (var i = 0; i < 3; i++) ...[
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _range = i),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _range == i ? AppColors.pink : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      alignment: Alignment.center,
                      child: Text(['Week', 'Month', 'Year'][i], style: Theme.of(context).textTheme.bodySmall),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 20),
          BloomCard(
            child: Row(
              children: [
                ProgressRing(progress: state.todayProgress, size: 64, centerEmoji: '🌸'),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${(state.todayProgress * 100).round()}% completion rate',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
                    Text('Longest streak: ${state.longestStreak} days',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('By category', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          BloomCard(
            child: Column(
              children: [
                for (final entry in byCategory.entries)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        SizedBox(width: 76, child: Text(entry.key, style: Theme.of(context).textTheme.bodySmall)),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: state.habits.isEmpty ? 0 : entry.value / state.habits.length,
                              minHeight: 10,
                              backgroundColor: AppColors.forCategory(entry.key).withValues(alpha: 0.15),
                              valueColor: AlwaysStoppedAnimation(AppColors.forCategory(entry.key)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          BloomCard(
            child: Text(
              "You're most consistent in the mornings — keep that momentum going.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
