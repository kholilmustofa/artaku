/// App Constants - Artaku
class AppConstants {
  // App Info
  static const String appName = 'Artaku';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Personal Finance Management';

  // Database
  static const String databaseName = 'artaku.db';
  static const int databaseVersion = 1;

  // Table Names
  static const String usersTable = 'users';
  static const String transactionsTable = 'transactions';
  static const String categoriesTable = 'categories';
  static const String preferencesTable = 'user_preferences';

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  static const String currencyKey = 'currency';
  static const String themeModeKey = 'theme_mode';
  static const String localeKey = 'locale';

  // Default Values
  static const String defaultCurrency = 'IDR';
  static const String defaultLocale = 'id';
  static const String defaultThemeMode = 'system';

  // Validation
  static const int minPasswordLength = 6;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int maxNotesLength = 500;

  // UI
  static const int recentTransactionsLimit = 5;
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 12.0;
  static const double borderRadiusXLarge = 16.0;
  static const double borderRadiusRound = 24.0;

  // Animation Durations (milliseconds)
  static const int animationFast = 100;
  static const int animationNormal = 200;
  static const int animationMedium = 300;
  static const int animationSlow = 400;

  // Currency Symbols
  static const Map<String, String> currencySymbols = {
    'IDR': 'Rp',
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'CNY': '¥',
    'INR': '₹',
  };
}
