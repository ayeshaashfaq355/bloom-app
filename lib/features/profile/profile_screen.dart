import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bloom_card.dart';
import '../../data/providers/app_state.dart';

/// Section 2.10 / Section 7 — Profile: identity and legacy snapshot.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final unlocked = state.achievements.where((a) => a.unlocked).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => Navigator.of(context).pushNamed('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: AppColors.pink,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: AppColors.pink.withValues(alpha: 0.4), blurRadius: 20, spreadRadius: 2)],
                  ),
                  alignment: Alignment.center,
                  child: const Text('🌷', style: TextStyle(fontSize: 36)),
                ),
                const SizedBox(height: 12),
                Text('Ayesha', style: Theme.of(context).textTheme.headlineLarge),
                Text('Consistency Gardener', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: SizedBox(
                    width: 180,
                    child: LinearProgressIndicator(
                      value: state.levelProgress,
                      minHeight: 8,
                      backgroundColor: AppColors.pink.withValues(alpha: 0.15),
                      valueColor: const AlwaysStoppedAnimation(AppColors.pinkDeep),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text('Level ${state.level} · ${state.xp} XP', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _StatChip(label: 'Current streak', value: '${state.streakDays}')),
              const SizedBox(width: 10),
              Expanded(child: _StatChip(label: 'Longest streak', value: '${state.longestStreak}')),
              const SizedBox(width: 10),
              Expanded(child: _StatChip(label: 'Coins', value: '${state.coins}')),
            ],
          ),
          const SizedBox(height: 20),
          Text('Badges', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SizedBox(
            height: 74,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: unlocked.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) => Container(
                width: 64,
                decoration: BoxDecoration(color: AppColors.pink.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(16)),
                alignment: Alignment.center,
                child: Text(unlocked[i].icon, style: const TextStyle(fontSize: 24)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.of(context).pushNamed('/achievements'), child: const Text('View all achievements')),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    return BloomCard(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Column(
        children: [
          Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 17)),
          Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textSoft, fontSize: 9)),
        ],
      ),
    );
  }
}
