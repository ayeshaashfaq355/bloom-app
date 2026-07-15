import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/habit.dart';
import '../../data/providers/app_state.dart';

/// Section 2.6 — Garden: the core reward space. Every habit with a streak
/// renders as a flower on the canvas; category decides the plant color.
class GardenScreen extends ConsumerWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final grownHabits = state.habits.where((h) => h.streak > 0).toList();

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFCFEADD), Color(0xFFE8F4E4), Color(0xFFF3E9D4)],
              ),
            ),
          ),
          SafeArea(
            child: InteractiveViewer(
              minScale: 0.8,
              maxScale: 2.5,
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: CustomPaint(
                  painter: _GardenPainter(habits: grownHabits),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: SafeArea(
              bottom: false,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.card.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Stat(label: 'Garden level', value: 'Lvl ${state.level}'),
                    _Stat(label: 'Flowers grown', value: '${grownHabits.length}'),
                    _Stat(label: 'Streak', value: '${state.stage.emoji} ${state.streakDays}d'),
                  ],
                ),
              ),
            ),
          ),
          if (grownHabits.isEmpty)
            const Positioned.fill(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'Complete your first habit to plant a seed.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSoft, fontStyle: FontStyle.italic),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
        Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textSoft, fontSize: 9)),
      ],
    );
  }
}

class _GardenPainter extends CustomPainter {
  _GardenPainter({required this.habits});
  final List<Habit> habits;

  @override
  void paint(Canvas canvas, Size size) {
    final groundPaint = Paint()..color = const Color(0xFFDCBD85);
    final groundRect = Rect.fromLTWH(0, size.height * 0.62, size.width, size.height * 0.38);
    canvas.drawRRect(
      RRect.fromRectAndCorners(groundRect, topLeft: const Radius.circular(120), topRight: const Radius.circular(120)),
      groundPaint,
    );

    if (habits.isEmpty) return;

    final slotWidth = size.width / (habits.length + 1);
    for (var i = 0; i < habits.length; i++) {
      final h = habits[i];
      final cx = slotWidth * (i + 1);
      final stemHeight = (20 + h.streak * 4).clamp(20, 90).toDouble();
      final baseY = size.height * 0.62;
      final topY = baseY - stemHeight;

      final stemPaint = Paint()
        ..color = const Color(0xFF8BA98D)
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(Offset(cx, baseY), Offset(cx, topY), stemPaint);

      final flowerPaint = Paint()..color = AppColors.forCategory(h.category.label);
      final radius = (10 + h.streak * 0.6).clamp(10, 22).toDouble();
      canvas.drawCircle(Offset(cx, topY), radius, flowerPaint);
      canvas.drawCircle(Offset(cx, topY), radius * 0.35, Paint()..color = const Color(0xFFF6DE9C));
    }
  }

  @override
  bool shouldRepaint(covariant _GardenPainter oldDelegate) => oldDelegate.habits != habits;
}
