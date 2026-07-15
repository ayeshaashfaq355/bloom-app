import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';
import '../../data/models/habit.dart';
import 'bloom_card.dart';

/// Section 5 — Completion Animation: tap → checkmark morph → small bloom
/// burst. Implemented here as a simple scale + color animation on toggle.
class HabitTile extends StatefulWidget {
  const HabitTile({super.key, required this.habit, required this.onToggle, this.onTap});

  final Habit habit;
  final VoidCallback onToggle;
  final VoidCallback? onTap;

  @override
  State<HabitTile> createState() => _HabitTileState();
}

class _HabitTileState extends State<HabitTile> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 220), lowerBound: 0.9, upperBound: 1.0)
        ..value = 1.0;

  void _handleTap() {
    widget.onToggle();
    _controller.forward(from: 0.9);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.habit;
    final accent = AppColors.forCategory(h.category.label);

    return ScaleTransition(
      scale: _controller,
      child: BloomCard(
        onTap: widget.onTap,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: accent.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              child: Text(h.icon, style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(h.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 13)),
                  const SizedBox(height: 2),
                  Text(
                    '${DateFormat.jm().format(DateTime(0, 0, 0, h.reminderTime.hour, h.reminderTime.minute))} · 🌱 ${h.streak}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: _handleTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: h.completedToday ? AppColors.success : Colors.transparent,
                  border: Border.all(color: h.completedToday ? AppColors.success : AppColors.sage, width: 2),
                ),
                child: h.completedToday ? const Icon(Icons.check, size: 15, color: Colors.white) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
