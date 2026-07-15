import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../data/providers/app_state.dart';

/// Section 2.11 — Settings: grouped list, kept minimal so it doesn't dilute
/// the cozy brand. Theme toggle drives Light / Dark / Auto "Night Garden".
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appStateProvider.select((s) => s.themeMode));
    final notifier = ref.read(appStateProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _SectionHeader('Appearance'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                for (final entry in const {
                  ThemeMode.light: 'Light',
                  ThemeMode.dark: 'Night Garden',
                  ThemeMode.system: 'Auto',
                }.entries) ...[
                  Expanded(
                    child: GestureDetector(
                      onTap: () => notifier.setThemeMode(entry.key),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: themeMode == entry.key ? AppColors.pink : Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        alignment: Alignment.center,
                        child: Text(entry.value, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 32),
          _SectionHeader('Notifications'),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Habit reminders'),
            subtitle: const Text('Gentle "watering can" nudges'),
          ),
          const Divider(height: 32),
          _SectionHeader('Garden Preferences'),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Real local weather'),
            subtitle: const Text('Reflect today\'s weather in your garden'),
          ),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Seasonal changes'),
            subtitle: const Text('Let the garden shift with real-world seasons'),
          ),
          const Divider(height: 32),
          _SectionHeader('Data & Privacy'),
          const ListTile(title: Text('Export my data')),
          const ListTile(title: Text('Delete account')),
          const Divider(height: 32),
          _SectionHeader('Support'),
          const ListTile(title: Text('Help center')),
          const ListTile(title: Text('About Bloom')),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textSoft, letterSpacing: 1)),
    );
  }
}
