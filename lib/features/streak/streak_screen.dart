import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bloom_card.dart';
import '../../data/providers/app_state.dart';

/// Section 2.7 / Section 3 — the Bloom Journey: streak visualized as a
/// vertical path through six growth stages, not a bare counter.
class StreakScreen extends ConsumerWidget {
  const StreakScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final stages = BloomStage.stages.reversed.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Your Bloom Journey')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            '${state.stage.emoji}  ${state.stage.label} — Day ${state.streakDays}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(state.stage.feeling, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSoft)),
          const SizedBox(height: 24),
          for (final s in stages)
            _JourneyNode(
              stage: s,
              isCurrent: s.label == state.stage.label,
              isDone: state.streakDays > s.maxDays && s.maxDays != -1,
            ),
          const SizedBox(height: 8),
          BloomCard(
            child: Row(
              children: [
                const Text('💧', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Morning dew freeze', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 13)),
                      Text('${state.freezeTokens} available · protects one missed day',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: state.freezeTokens > 0 ? () => ref.read(appStateProvider.notifier).useFreezeToken() : null,
                  child: const Text('Use'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Your garden is resting, not gone. Life happens — a break just means it\'s time to water it today.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}

class _JourneyNode extends StatelessWidget {
  const _JourneyNode({required this.stage, required this.isCurrent, required this.isDone});
  final BloomStage stage;
  final bool isCurrent, isDone;

  @override
  Widget build(BuildContext context) {
    final bg = isCurrent ? AppColors.pink : (isDone ? AppColors.sage : const Color(0xFFEDE7E2));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Container(
            width: isCurrent ? 48 : 36,
            height: isCurrent ? 48 : 36,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              boxShadow: isCurrent ? [BoxShadow(color: AppColors.pink.withValues(alpha: 0.5), blurRadius: 16, spreadRadius: 2)] : null,
            ),
            alignment: Alignment.center,
            child: Text(stage.emoji, style: TextStyle(fontSize: isCurrent ? 20 : 15)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${stage.label}${isDone ? " · done" : ""}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 13,
                        color: isCurrent || isDone ? Theme.of(context).colorScheme.onSurface : AppColors.textSoft,
                      ),
                ),
                Text(
                  stage.maxDays == -1 ? '${stage.minDays}+ days' : '${stage.minDays}–${stage.maxDays} days',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft, fontSize: 10.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
