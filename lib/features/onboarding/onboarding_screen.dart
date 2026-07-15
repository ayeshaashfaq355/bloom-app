import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/pill_button.dart';
import '../../data/providers/app_state.dart';

/// Section 2.2 — 5 full-bleed slides: concept intro, core-loop explainer,
/// focus-area picker, companion pick, notification permission ask.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  final Set<String> _focusAreas = {};
  String? _companion;

  static const _slides = [
    (emoji: '🌷', title: 'Welcome to Bloom', body: 'A calm space where your daily habits grow into a garden only you tend.'),
    (emoji: '🌼', title: 'Every habit grows a flower', body: 'Complete a habit, and something in your garden blooms — a little proof of the day you had.'),
  ];

  static const _areas = ['Health', 'Study', 'Mindfulness', 'Work', 'Creativity'];
  static const _companions = [('🐦', 'A small bird'), ('🦋', 'A butterfly'), ('🌰', 'A seed sprite')];

  void _next() {
    if (_page < 4) {
      _controller.nextPage(duration: const Duration(milliseconds: 320), curve: Curves.easeOut);
    } else {
      ref.read(appStateProvider.notifier).completeOnboarding(_focusAreas.toList());
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  void _skip() {
    ref.read(appStateProvider.notifier).completeOnboarding(_focusAreas.toList());
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextButton(onPressed: _skip, child: const Text('Skip')),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  for (final s in _slides) _IntroSlide(emoji: s.emoji, title: s.title, body: s.body),
                  _FocusAreaSlide(selected: _focusAreas, options: _areas, onToggle: (a) {
                    setState(() => _focusAreas.contains(a) ? _focusAreas.remove(a) : _focusAreas.add(a));
                  }),
                  _CompanionSlide(
                    selected: _companion,
                    options: _companions,
                    onSelect: (c) => setState(() => _companion = c),
                  ),
                  const _IntroSlide(
                    emoji: '🔔',
                    title: 'Let Bloom remind you\nto water your garden',
                    body: 'A gentle nudge at the times you choose — never more than that.',
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) {
                      final active = i == _page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: active ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: active ? AppColors.pinkDeep : AppColors.pink.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  PillButton(label: _page == 4 ? 'Start growing' : 'Next', onTap: _next),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroSlide extends StatelessWidget {
  const _IntroSlide({required this.emoji, required this.title, required this.body});
  final String emoji, title, body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 72)),
          const SizedBox(height: 28),
          Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 12),
          Text(body, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSoft)),
        ],
      ),
    );
  }
}

class _FocusAreaSlide extends StatelessWidget {
  const _FocusAreaSlide({required this.selected, required this.options, required this.onToggle});
  final Set<String> selected;
  final List<String> options;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('What do you want to grow?', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 8),
          Text('Pick as many as you like.', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSoft)),
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              for (final a in options)
                ChoiceChip(
                  label: Text(a),
                  selected: selected.contains(a),
                  onSelected: (_) => onToggle(a),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompanionSlide extends StatelessWidget {
  const _CompanionSlide({required this.selected, required this.options, required this.onSelect});
  final String? selected;
  final List<(String, String)> options;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Choose your companion', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final o in options)
                GestureDetector(
                  onTap: () => onSelect(o.$1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: selected == o.$1 ? AppColors.pink : AppColors.card,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Text(o.$1, style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 6),
                        Text(o.$2, style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
