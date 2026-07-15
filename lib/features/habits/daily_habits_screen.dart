import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/habit_tile.dart';
import '../../data/models/habit.dart';
import '../../data/providers/app_state.dart';
import 'habit_details_screen.dart';

/// Section 2.4 — Daily Habits: the full task-management view, grouped by
/// time block, with a week date strip up top.
class DailyHabitsScreen extends ConsumerStatefulWidget {
  const DailyHabitsScreen({super.key});

  @override
  ConsumerState<DailyHabitsScreen> createState() => _DailyHabitsScreenState();
}

class _DailyHabitsScreenState extends ConsumerState<DailyHabitsScreen> {
  TimeBlock? _filter;
  int _selectedDay = DateTime.now().weekday - 1;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);
    final notifier = ref.read(appStateProvider.notifier);
    final weekStart = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1));

    final grouped = <TimeBlock, List<Habit>>{
      for (final b in TimeBlock.values) b: state.habits.where((h) => h.timeBlock == b).toList(),
    };

    return Scaffold(
      appBar: AppBar(title: const Text("Today's Habits")),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Row(
            children: List.generate(7, (i) {
              final d = weekStart.add(Duration(days: i));
              final active = i == _selectedDay;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedDay = i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: active ? AppColors.pink : Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Text(DateFormat.E().format(d).toUpperCase().substring(0, 3),
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 8.5, color: AppColors.textSoft)),
                        const SizedBox(height: 3),
                        Text('${d.day}', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(label: const Text('All'), selected: _filter == null, onSelected: (_) => setState(() => _filter = null)),
              for (final b in TimeBlock.values)
                ChoiceChip(
                  label: Text(b.name[0].toUpperCase() + b.name.substring(1)),
                  selected: _filter == b,
                  onSelected: (_) => setState(() => _filter = b),
                ),
            ],
          ),
          for (final block in TimeBlock.values)
            if ((_filter == null || _filter == block) && grouped[block]!.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.only(top: 18, bottom: 8, left: 2),
                child: Text(
                  block == TimeBlock.morning ? '☀️ Morning' : block == TimeBlock.afternoon ? '🌤️ Afternoon' : '🌙 Evening',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 12, color: AppColors.textSoft),
                ),
              ),
              for (final h in grouped[block]!) ...[
                HabitTile(
                  habit: h,
                  onToggle: () => notifier.toggleHabit(h.id),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HabitDetailsScreen(habit: h))),
                ),
                const SizedBox(height: 8),
              ],
            ],
        ],
      ),
    );
  }
}
