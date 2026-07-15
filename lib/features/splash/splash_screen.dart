import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../data/providers/app_state.dart';

/// Section 2.1 — the sprout micro-animation IS the loading state;
/// no separate spinner is shown.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      final onboarded = ref.read(appStateProvider).onboardingComplete;
      Navigator.of(context).pushReplacementNamed(onboarded ? '/home' : '/onboarding');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final grow = Curves.easeOutBack.transform(_controller.value);
                return Column(
                  children: [
                    Text('🌱', style: TextStyle(fontSize: 40 + grow * 20)),
                  ],
                );
              },
            ),
            const SizedBox(height: 18),
            FadeTransition(
              opacity: _controller,
              child: Text('Bloom', style: Theme.of(context).textTheme.displayLarge),
            ),
            const SizedBox(height: 6),
            FadeTransition(
              opacity: _controller,
              child: Text(
                'Grow a little every day.',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSoft,
                  fontFamily: Theme.of(context).textTheme.displayLarge?.fontFamily,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
