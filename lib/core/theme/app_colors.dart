import 'package:flutter/material.dart';

/// Design tokens from the Bloom design system (Section 1.1 of the design doc).
class AppColors {
  AppColors._();

  // Light — "Daytime Garden"
  static const pink = Color(0xFFF8C8DC);
  static const pinkDeep = Color(0xFFF3A9C7);
  static const lavender = Color(0xFFDCC6F5);
  static const sage = Color(0xFFBFD8C1);
  static const cream = Color(0xFFFFF8F2);
  static const card = Color(0xFFFFFDFA);
  static const textBrown = Color(0xFF5D4037);
  static const textSoft = Color(0xFF8A6F62);
  static const success = Color(0xFF9CCB9E);
  static const warning = Color(0xFFF3C98B);
  static const error = Color(0xFFE8A798);

  // Dark — "Night Garden"
  static const nightBg = Color(0xFF2B2320);
  static const nightCard = Color(0xFF362D28);
  static const nightText = Color(0xFFF5EDE6);
  static const nightPink = Color(0xFFE3AFC6);
  static const nightLavender = Color(0xFFC3AEE0);
  static const nightSage = Color(0xFFA9C7AC);

  /// Maps a habit category to its plant-family accent color (Section 4).
  static Color forCategory(String category) {
    switch (category) {
      case 'Health':
        return sage;
      case 'Study':
        return warning;
      case 'Mindfulness':
        return lavender;
      case 'Work':
        return pinkDeep;
      case 'Creativity':
        return const Color(0xFFF3B8D6);
      case 'Social':
        return const Color(0xFFB9DDE0);
      case 'Finance':
        return const Color(0xFFD9C79E);
      default:
        return pink;
    }
  }
}
