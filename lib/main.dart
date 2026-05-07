import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:artaku/core/theme/light_theme.dart';
import 'package:artaku/core/theme/dark_theme.dart';
import 'package:artaku/core/constants/app_constants.dart';
import 'package:artaku/data/services/database_service.dart';
import 'package:artaku/data/services/secure_storage_service.dart';
import 'package:artaku/data/repositories/auth_repository.dart';
import 'package:artaku/data/repositories/transaction_repository.dart';
import 'package:artaku/presentation/providers/auth_provider.dart';
import 'package:artaku/presentation/providers/transaction_provider.dart';
import 'package:artaku/presentation/providers/theme_provider.dart';
import 'package:artaku/presentation/screens/splash/splash_screen.dart';
import 'package:artaku/presentation/screens/auth/login_screen.dart';
import 'package:artaku/presentation/screens/auth/register_screen.dart';
import 'package:artaku/presentation/screens/auth/forgot_password_screen.dart';
import 'package:artaku/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:artaku/presentation/screens/transaction/add_transaction_screen.dart';
import 'package:artaku/presentation/screens/transaction/transaction_history_screen.dart';
import 'package:artaku/presentation/screens/summary/monthly_summary_screen.dart';
import 'package:artaku/presentation/screens/profile/edit_profile_screen.dart';
import 'package:artaku/presentation/screens/legal/terms_screen.dart';
import 'package:artaku/presentation/screens/legal/privacy_policy_screen.dart';
import 'package:artaku/presentation/screens/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize date formatting for Indonesian locale
  await initializeDateFormatting('id_ID', null);

  // Initialize services
  final databaseService = DatabaseService();
  final secureStorageService = SecureStorageService();

  // Initialize database
  await databaseService.database;

  // Initialize repositories
  final authRepository = AuthRepository(
    databaseService: databaseService,
    secureStorage: secureStorageService,
  );

  final transactionRepository = TransactionRepository(
    databaseService: databaseService,
  );

  // Initialize theme provider
  final themeProvider = ThemeProvider();
  await themeProvider.loadThemePreference();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authRepository: authRepository),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              TransactionProvider(transactionRepository: transactionRepository),
        ),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: const ArtakuApp(),
    ),
  );
}

class ArtakuApp extends StatelessWidget {
  const ArtakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      // Themes
      theme: LightTheme.theme,
      darkTheme: DarkTheme.theme,
      themeMode: themeProvider.themeMode,

      // Routes
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/add-transaction': (context) => const AddTransactionScreen(),
        '/transaction-history': (context) => const TransactionHistoryScreen(),
        '/monthly-summary': (context) => const MonthlySummaryScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/terms': (context) => const TermsScreen(),
        '/privacy-policy': (context) => const PrivacyPolicyScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
