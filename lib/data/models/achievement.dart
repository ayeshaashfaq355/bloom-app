enum AchievementTier { beginner, intermediate, advanced, legendary, hidden, seasonal }

extension AchievementTierX on AchievementTier {
  String get label {
    switch (this) {
      case AchievementTier.beginner:
        return 'Beginner';
      case AchievementTier.intermediate:
        return 'Intermediate';
      case AchievementTier.advanced:
        return 'Advanced';
      case AchievementTier.legendary:
        return 'Legendary';
      case AchievementTier.hidden:
        return 'Hidden';
      case AchievementTier.seasonal:
        return 'Seasonal';
    }
  }
}

class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.tier,
    this.unlocked = false,
    this.progress = 0,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final AchievementTier tier;
  final bool unlocked;
  final double progress; // 0..1, for partially-completed badges

  Achievement copyWith({bool? unlocked, double? progress}) => Achievement(
        id: id,
        title: title,
        description: description,
        icon: icon,
        tier: tier,
        unlocked: unlocked ?? this.unlocked,
        progress: progress ?? this.progress,
      );
}
