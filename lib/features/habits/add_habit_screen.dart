import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/pill_button.dart';
import '../../data/models/habit.dart';
import '../../data/providers/app_state.dart';

/// Section 5 — Custom Habits: freeform creation with name, icon/category,
/// difficulty and a reminder time.
class AddHabitScreen extends ConsumerStatefulWidget {
  const AddHabitScreen({super.key});

  @override
  ConsumerState<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends ConsumerState<AddHabitScreen> {
  final _nameController = TextEditingController();
  HabitCategory _category = HabitCategory.health;
  HabitDifficulty _difficulty = HabitDifficulty.easy;
  TimeBlock _timeBlock = TimeBlock.morning;
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);

  static const _categoryIcons = {
    HabitCategory.health: '💧',
    HabitCategory.study: '📖',
    HabitCategory.mindfulness: '🧘',
    HabitCategory.work: '🗒️',
    HabitCategory.creativity: '🎨',
    HabitCategory.social: '☕',
    HabitCategory.finance: '💰',
    HabitCategory.custom: '🌟',
  };

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  void _save() {
    if (_nameController.text.trim().isEmpty) return;
    ref.read(appStateProvider.notifier).addHabit(
          Habit(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            name: _nameController.text.trim(),
            icon: _categoryIcons[_category]!,
            category: _category,
            difficulty: _difficulty,
            reminderTime: _time,
            timeBlock: _timeBlock,
          ),
        );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plant a new habit')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Habit name', hintText: 'e.g. Drink water'),
          ),
          const SizedBox(height: 18),
          Text('Category', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in HabitCategory.values)
                ChoiceChip(
                  label: Text('${_categoryIcons[c]} ${c.label}'),
                  selected: _category == c,
                  onSelected: (_) => setState(() => _category = c),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text('Difficulty', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final d in HabitDifficulty.values) ...[
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _difficulty = d),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _difficulty == d ? AppColors.pink : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Text(d.label, style: Theme.of(context).textTheme.bodyMedium),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 18),
          Text('Time of day', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final b in TimeBlock.values) ...[
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _timeBlock = b),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _timeBlock == b ? AppColors.lavender : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Text(b.name[0].toUpperCase() + b.name.substring(1), style: Theme.of(context).textTheme.bodyMedium),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 18),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('Reminder time', style: Theme.of(context).textTheme.titleMedium),
            trailing: TextButton(onPressed: _pickTime, child: Text(_time.format(context))),
          ),
          const SizedBox(height: 24),
          PillButton(label: 'Plant this habit', onTap: _save),
        ],
      ),
    );
  }
}
