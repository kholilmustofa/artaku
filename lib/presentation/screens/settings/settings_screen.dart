import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:artaku/core/constants/app_text_styles.dart';
import 'package:artaku/core/constants/app_spacing.dart';
import 'package:artaku/core/constants/app_constants.dart';
import 'package:artaku/core/extensions/theme_extension.dart';
import 'package:artaku/presentation/providers/auth_provider.dart';
import 'package:artaku/presentation/providers/theme_provider.dart';

/// Settings Screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          // Profile Section
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: context.primaryColor.withValues(alpha: 0.1),
                  backgroundImage: user?.profilePicturePath != null
                      ? FileImage(File(user!.profilePicturePath!))
                      : null,
                  child: user?.profilePicturePath == null
                      ? Icon(
                          Icons.person,
                          size: 32,
                          color: context.primaryColor,
                        )
                      : null,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name ?? 'Nama User',
                        style: AppTextStyles.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        user?.email ?? 'email@example.com',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: context.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/edit-profile');
                  },
                ),
              ],
            ),
          ),

          const Divider(),

          // Preferences Section
          _buildSectionHeader('Preferensi'),

          _buildListTile(
            icon: Icons.palette_outlined,
            title: 'Tema',
            subtitle: _getThemeName(themeProvider.themeModeString),
            onTap: () => _showThemePicker(themeProvider),
          ),

          const Divider(),

          // About Section
          _buildSectionHeader('Tentang'),

          _buildListTile(
            icon: Icons.info_outlined,
            title: 'Versi Aplikasi',
            subtitle: AppConstants.appVersion,
            onTap: null,
          ),

          _buildListTile(
            icon: Icons.description_outlined,
            title: 'Syarat & Ketentuan',
            onTap: () {
              Navigator.of(context).pushNamed('/terms');
            },
          ),

          _buildListTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Kebijakan Privasi',
            onTap: () {
              Navigator.of(context).pushNamed('/privacy-policy');
            },
          ),

          const Divider(),

          // Account Actions
          _buildSectionHeader('Akun'),

          _buildListTile(
            icon: Icons.logout,
            title: 'Keluar',
            titleColor: context.legacyError,
            onTap: () => _showLogoutDialog(),
          ),

          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Text(
        title,
        style: AppTextStyles.titleSmall.copyWith(
          color: context.primaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? titleColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: titleColor ?? context.textPrimary),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(color: titleColor),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.textSecondary,
              ),
            )
          : null,
      trailing: onTap != null ? const Icon(Icons.chevron_right) : null,
      onTap: onTap,
    );
  }

  String _getThemeName(String theme) {
    const themes = {
      'light': 'Terang',
      'dark': 'Gelap',
      'system': 'Ikuti Sistem',
    };
    return themes[theme] ?? theme;
  }

  void _showThemePicker(ThemeProvider themeProvider) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        // Store navigator before async operations
        final navigator = Navigator.of(context);

        return ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text(
                'Pilih Tema',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ...['light', 'dark', 'system'].map((theme) {
              final isSelected = theme == themeProvider.themeModeString;

              return ListTile(
                title: Text(_getThemeName(theme)),
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected ? context.primaryColor : null,
                ),
                onTap: () async {
                  await themeProvider.setThemeMode(theme);
                  if (!mounted) return;
                  navigator.pop();
                },
              );
            }),
          ],
        );
      },
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        // Store navigator before async operations
        final navigator = Navigator.of(context);

        return AlertDialog(
          title: const Text('Keluar'),
          content: const Text('Apakah Anda yakin ingin keluar?'),
          actions: [
            TextButton(
              onPressed: () => navigator.pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                final authProvider = Provider.of<AuthProvider>(
                  context,
                  listen: false,
                );

                await authProvider.logout();

                if (!mounted) return;

                navigator.pop(); // Close dialog
                navigator.pushNamedAndRemoveUntil('/login', (route) => false);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.legacyError,
              ),
              child: const Text('Keluar'),
            ),
          ],
        );
      },
    );
  }
}
