import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/achievement.dart';
import '../../data/providers/app_state.dart';

/// Section 2.8 / Section 6 — Achievements: tiered badge grid, locked badges
/// shown as silhouettes with a progress hint.
class AchievementsScreen extends ConsumerStatefulWidget {
  const AchievementsScreen({super.key});

  @override
  ConsumerState<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends ConsumerState<AchievementsScreen> {
  AchievementTier? _filter;

  @override
  Widget build(BuildContext context) {
    final achievements = ref.watch(appStateProvider.select((s) => s.achievements));
    final filtered = _filter == null ? achievements : achievements.where((a) => a.tier == _filter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(label: const Text('All'), selected: _filter == null, onSelected: (_) => setState(() => _filter = null)),
              for (final t in AchievementTier.values)
                ChoiceChip(label: Text(t.label), selected: _filter == t, onSelected: (_) => setState(() => _filter = t)),
            ],
          ),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (context, i) => _BadgeTile(achievement: filtered[i]),
          ),
        ],
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({required this.achievement});
  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final locked = !achievement.unlocked;
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        backgroundColor: Theme.of(context).cardColor,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
        builder: (_) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(achievement.icon, style: TextStyle(fontSize: 40, color: locked ? AppColors.textSoft : null)),
              const SizedBox(height: 10),
              Text(achievement.title, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(achievement.description, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
              if (locked) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: achievement.progress,
                    minHeight: 6,
                    backgroundColor: AppColors.sage.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation(AppColors.success),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: locked ? AppColors.sage.withValues(alpha: 0.12) : AppColors.pink.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(achievement.icon, style: TextStyle(fontSize: 22, color: locked ? AppColors.textSoft.withValues(alpha: 0.4) : null)),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                locked ? 'Locked' : achievement.title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: locked ? AppColors.textSoft : AppColors.textBrown),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
