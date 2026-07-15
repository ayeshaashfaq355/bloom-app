# 🌸 Bloom — Grow a little every day.

A Flutter habit tracker built from the Bloom product design doc: every
completed habit grows a flower, and streaks are visualized as a six-stage
"Bloom Journey" instead of a bare number.

## Run it

```bash
flutter pub get
flutter run
```

Requires Flutter 3.x (Dart >=3.3). No backend — all state lives in memory
via Riverpod for this deliverable; wire up local persistence (e.g. Isar or
Hive) in `data/providers/app_state.dart` before shipping.

## Structure

Feature-first, per Section 8 of the design doc:

```
lib/
  core/
    theme/        design tokens — colors, light + "Night Garden" dark theme
    widgets/       PillButton, BloomCard, ProgressRing, HabitTile
  data/
    models/        Habit, Achievement
    providers/      AppState (Riverpod StateNotifier) — habits, XP, streak,
                    coins, freeze tokens, Bloom Journey stage
    sample_data.dart
  features/
    splash/         seed → sprout loading screen
    onboarding/      5-slide intro, focus areas, companion pick
    shell/          bottom nav host (Home / Garden / Add / Stats / Profile)
    home/            dashboard — streak, XP, garden preview, today's habits
    habits/          Daily Habits list, Habit Details, Add Habit form
    garden/          CustomPainter garden canvas, pan/zoom
    streak/          Bloom Journey vertical path
    achievements/    tiered badge grid
    statistics/      completion rate, category breakdown
    profile/         identity snapshot, badges strip
    settings/        theme toggle, notification/garden preferences
```

## What's implemented vs. what's a stub

- **Implemented:** navigation between all 11 screens, habit
  complete/undo with live XP/coin/streak updates, Bloom Journey stage
  calculation, category → plant color mapping, light/dark ("Night Garden")
  theme switch, add-habit form that writes into shared state.
- **Stubbed for a first pass:** local persistence, real push notifications,
  weather API integration, decoration drag-and-drop, seasonal events, and
  the achievement-unlock detection logic (badges are seeded, not yet
  event-driven). These are flagged with comments where they'd hook in.
