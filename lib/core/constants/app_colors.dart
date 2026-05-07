import 'package:flutter/material.dart';

class AppColors {
  // ===========================================================================
  // 🎨 ELEGANT NAVY & CORAL PALETTE
  // ===========================================================================

  // 🔵 Primary Colors (Deep Navy Blue)
  static const Color primaryBlue = Color(0xFF001F3D); // Navy Blue
  static const Color primaryBlueLight = Color(0xFF003D6B); // Lighter Navy
  static const Color primaryBlueDark = Color(0xFF001020); // Darker Navy

  // � Secondary Colors (Warm Coral/Orange)
  static const Color secondaryPurple = Color(0xFFED985F); // Coral Orange
  static const Color secondaryPurpleLight = Color(0xFFF7B980); // Light Peach

  // 🍑 Accent Colors (Soft Peach)
  static const Color accentOrange = Color(0xFFF7B980); // Peach
  static const Color accentOrangeLight = Color(0xFFFDD5B1); // Very Light Peach

  // 🔴 Semantic Colors (Soft & Modern)
  static const Color error = Color(0xFFEF4444); // Red 500
  static const Color success = Color(0xFF10B981); // Emerald 500
  static const Color warning = Color(0xFFF59E0B); // Amber 500
  static const Color info = Color(0xFF3B82F6); // Blue 500

  // 🟢 Financial Specific
  static const Color income = Color(0xFF10B981); // Emerald 500
  static const Color expense = Color(0xFFEF4444); // Red 500

  // ===========================================================================
  // ☀️ LIGHT THEME PALETTE
  // ===========================================================================
  static const Color lightBackground = Color(0xFFFAFAFA); // Very Light Gray
  static const Color lightSurface = Color(0xFFFFFFFF); // White
  static const Color lightCard = Color(0xFFFFFFFF); // White

  // Text
  static const Color lightTextPrimary = Color(
    0xFF001F3D,
  ); // Navy (matches primary)
  static const Color lightTextSecondary = Color(0xFF64748B); // Slate 500
  static const Color lightTextTertiary = Color(0xFF94A3B8); // Slate 400

  // Borders
  static const Color lightBorder = Color(0xFFE6E6E6); // Light Gray from palette

  // ===========================================================================
  // 🌙 DARK THEME PALETTE (Deep Navy)
  // ===========================================================================
  static const Color darkBackground = Color(0xFF001020); // Very Dark Navy
  static const Color darkSurface = Color(0xFF001F3D); // Navy Blue
  static const Color darkCard = Color(0xFF003D6B); // Lighter Navy

  // Text
  static const Color darkTextPrimary = Color(0xFFFAFAFA); // Off White
  static const Color darkTextSecondary = Color(0xFFE6E6E6); // Light Gray
  static const Color darkTextTertiary = Color(0xFF94A3B8); // Slate 400

  // Borders
  static const Color darkBorder = Color(0xFF003D6B); // Lighter Navy

  // ===========================================================================
  // 🎨 CATEGORY COLORS (Warm & Inviting)
  // ===========================================================================
  static const Color catFood = Color(0xFFED985F); // Coral (from palette)
  static const Color catTransport = Color(0xFF3B82F6); // Blue
  static const Color catShopping = Color(0xFFF7B980); // Peach (from palette)
  static const Color catEntertainment = Color(0xFF8B5CF6); // Violet
  static const Color catBills = Color(0xFFEF4444); // Red
  static const Color catHealth = Color(0xFF10B981); // Emerald
  static const Color catEducation = Color(0xFF0EA5E9); // Sky
  static const Color catOther = Color(0xFF64748B); // Slate

  // ===========================================================================
  // ⚠️ LEGACY & HELPER COMPATIBILITY
  // ===========================================================================

  static const Color legacyPrimary = primaryBlue;
  static const Color legacySecondary = secondaryPurple;

  static const Color legacyIncome = income;
  static const Color legacyExpense = expense;
  static const Color legacyError = error;
  static const Color legacySuccess = success;
  static const Color legacyWarning = warning;
  static const Color legacyInfo = info;

  // Legacy text colors mapping
  static const Color legacyTextPrimaryLight = lightTextPrimary;
  static const Color legacyTextSecondaryLight = lightTextSecondary;

  // Helpers for extension
  static Color background(bool isDark) =>
      isDark ? darkBackground : lightBackground;
  static Color surface(bool isDark) => isDark ? darkSurface : lightSurface;
  static Color card(bool isDark) => isDark ? darkCard : lightCard;

  static Color primary(bool isDark) => isDark ? primaryBlueLight : primaryBlue;
  static Color secondary(bool isDark) =>
      isDark ? secondaryPurpleLight : secondaryPurple;

  static Color textPrimary(bool isDark) =>
      isDark ? darkTextPrimary : lightTextPrimary;
  static Color textSecondary(bool isDark) =>
      isDark ? darkTextSecondary : lightTextSecondary;

  // Income/Expense Helpers
  static Color incomeColor(bool isDark) => income;
  static Color expenseColor(bool isDark) => expense;

  // Shadows
  static List<BoxShadow> cardShadow(bool isDark) => [
    BoxShadow(
      color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];

  // Gradients
  static LinearGradient primaryGradient(bool isDark) => LinearGradient(
    colors: [primaryBlue, primaryBlueLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient accentGradient(bool isDark) => LinearGradient(
    colors: [secondaryPurple, accentOrange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
