import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bloom_card.dart';
import '../../core/widgets/progress_ring.dart';
import '../../core/widgets/habit_tile.dart';
import '../../data/providers/app_state.dart';
import '../habits/habit_details_screen.dart';

/// Section 2.3 — Home Dashboard: the emotional center of the app.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _moods = ['😊', '😌', '😔', '😤', '🥱'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final notifier = ref.read(appStateProvider.notifier);
    final today = DateFormat('EEEE, MMMM d').format(DateTime.now());

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Text('Good morning, Ayesha 🌤️', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 21)),
          const SizedBox(height: 2),
          Text(today, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
          const SizedBox(height: 14),

          // Daily motivational quote — dismissible in a full build.
          BloomCard(
            color: AppColors.lavender.withValues(alpha: 0.35),
            child: Text(
              '"Small roots hold the biggest blooms."',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
            ),
          ),
          const SizedBox(height: 12),

          // Streak + XP chips.
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/streak'),
                  child: BloomCard(
                    color: AppColors.pink,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${state.stage.emoji} ${state.streakDays}', style: Theme.of(context).textTheme.headlineMedium),
                        Text('Day streak · ${state.stage.label} stage', style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: BloomCard(
                  color: AppColors.lavender,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Lvl ${state.level}', style: Theme.of(context).textTheme.headlineMedium),
                      Text('${state.xp} XP · ${state.coins} coins', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Garden preview strip.
          GestureDetector(
            onTap: () {}, // handled via bottom nav's Garden tab in the full shell
            child: Container(
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFEAF6EC), Color(0xFFDCEFE0)],
                ),
              ),
              alignment: Alignment.center,
              child: Text('🌷 🌼 🌸  your garden preview  🦋', style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              ProgressRing(progress: state.todayProgress),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${state.completedTodayCount} of ${state.habits.length} habits bloomed today',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 13)),
                    Text('Keep watering today', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSoft)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          GestureDetector(
            onTap: () => Navigator.of(context).pushNamed('/daily-habits'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's habits", style: Theme.of(context).textTheme.titleMedium),
                Text('See all', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.pinkDeep)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (state.habits.isEmpty)
            _EmptyGardenBed(onAdd: () => Navigator.of(context).pushNamed('/add-habit'))
          else
            for (final h in state.habits) ...[
              HabitTile(
                habit: h,
                onToggle: () => notifier.toggleHabit(h.id),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => HabitDetailsScreen(habit: h)),
                ),
              ),
              const SizedBox(height: 8),
            ],

          const SizedBox(height: 8),
          Text('How are you feeling?', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final m in _moods)
                GestureDetector(
                  onTap: () => notifier.setMood(m),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: state.todayMood == m ? AppColors.pink : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(m, style: const TextStyle(fontSize: 22)),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyGardenBed extends StatelessWidget {
  const _EmptyGardenBed({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return BloomCard(
      onTap: onAdd,
      child: Column(
        children: [
          const Text('🌰', style: TextStyle(fontSize: 32)),
          const SizedBox(height: 8),
          Text('Plant your first habit', style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
