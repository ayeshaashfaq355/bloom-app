import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Two-theme system per Section 1.9 — Light ("Daytime Garden") and
/// Dark ("Night Garden"). Fraunces for display/hero moments, Quicksand for
/// headings, Inter for body copy (Section 1.2).
class AppTheme {
  AppTheme._();

  static TextTheme _textTheme(Color base) {
    return TextTheme(
      displayLarge: GoogleFonts.fraunces(
          fontSize: 32, height: 1.25, fontWeight: FontWeight.w600, color: base),
      headlineLarge: GoogleFonts.quicksand(
          fontSize: 26, height: 1.23, fontWeight: FontWeight.w700, color: base),
      headlineMedium: GoogleFonts.quicksand(
          fontSize: 20, height: 1.3, fontWeight: FontWeight.w700, color: base),
      titleMedium: GoogleFonts.quicksand(
          fontSize: 17, height: 1.3, fontWeight: FontWeight.w600, color: base),
      bodyLarge: GoogleFonts.inter(
          fontSize: 17, height: 1.4, fontWeight: FontWeight.w400, color: base),
      bodyMedium: GoogleFonts.inter(
          fontSize: 15, height: 1.4, fontWeight: FontWeight.w400, color: base),
      bodySmall: GoogleFonts.inter(
          fontSize: 13, height: 1.35, fontWeight: FontWeight.w400, color: base),
      labelSmall: GoogleFonts.quicksand(
          fontSize: 11, height: 1.2, fontWeight: FontWeight.w600, color: base),
    );
  }

  static ThemeData get light {
    const base = AppColors.textBrown;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: const ColorScheme.light(
        primary: AppColors.pink,
        secondary: AppColors.lavender,
        tertiary: AppColors.sage,
        surface: AppColors.card,
        error: AppColors.error,
        onPrimary: base,
        onSurface: base,
      ),
      textTheme: _textTheme(base),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 0,
        shadowColor: AppColors.textBrown.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.pink,
          foregroundColor: base,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          textStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.card,
        selectedColor: AppColors.pink,
        labelStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w600, fontSize: 12, color: base),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        side: BorderSide.none,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.cream,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: base,
        titleTextStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 17, color: base),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.card,
        selectedItemColor: AppColors.pinkDeep,
        unselectedItemColor: Color(0xFFCBB9AE),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected) ? AppColors.sage : const Color(0xFFE7DCD3)),
        thumbColor: const WidgetStatePropertyAll(Colors.white),
      ),
    );
  }

  static ThemeData get dark {
    const base = AppColors.nightText;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.nightBg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.nightPink,
        secondary: AppColors.nightLavender,
        tertiary: AppColors.nightSage,
        surface: AppColors.nightCard,
        error: AppColors.error,
        onPrimary: AppColors.nightBg,
        onSurface: base,
      ),
      textTheme: _textTheme(base),
      cardTheme: CardThemeData(
        color: AppColors.nightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.nightPink,
          foregroundColor: AppColors.nightBg,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          textStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.nightBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: base,
        titleTextStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 17, color: base),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.nightCard,
        selectedItemColor: AppColors.nightPink,
        unselectedItemColor: Color(0xFF7A6D64),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
