import 'package:flutter/material.dart';
import 'package:artaku/core/constants/app_colors.dart';

/// Theme Helper Extension - Easy access to theme-aware colors
extension ThemeHelper on BuildContext {
  /// Check if current theme is dark
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Get theme-aware background color
  Color get backgroundColor => AppColors.background(isDark);

  /// Get theme-aware surface color
  Color get surfaceColor => AppColors.surface(isDark);

  /// Get theme-aware card color
  Color get cardColor => AppColors.card(isDark);

  /// Get theme-aware primary color
  Color get primaryColor => AppColors.primary(isDark);

  /// Get theme-aware secondary color
  Color get secondaryColor => AppColors.secondary(isDark);

  /// Get theme-aware text primary color
  Color get textPrimary => AppColors.textPrimary(isDark);

  /// Get theme-aware text secondary color
  Color get textSecondary => AppColors.textSecondary(isDark);

  /// Get theme-aware income color
  Color get incomeColor => AppColors.incomeColor(isDark);

  /// Get theme-aware expense color
  Color get expenseColor => AppColors.expenseColor(isDark);

  /// Get theme-aware card shadow
  List<BoxShadow> get cardShadow => AppColors.cardShadow(isDark);

  /// Get theme-aware primary gradient
  LinearGradient get primaryGradient => AppColors.primaryGradient(isDark);

  /// Get theme-aware accent gradient
  LinearGradient get accentGradient => AppColors.accentGradient(isDark);

  // Legacy color compatibility
  Color get legacyPrimary => AppColors.legacyPrimary;
  Color get legacySecondary => AppColors.legacySecondary;
  Color get legacyIncome => AppColors.legacyIncome;
  Color get legacyExpense => AppColors.legacyExpense;
  Color get legacyError => AppColors.legacyError;
  Color get legacySuccess => AppColors.legacySuccess;
  Color get legacyWarning => AppColors.legacyWarning;
  Color get legacyInfo => AppColors.legacyInfo;
  Color get legacyTextPrimaryLight => AppColors.legacyTextPrimaryLight;
  Color get legacyTextSecondaryLight => AppColors.legacyTextSecondaryLight;
}
