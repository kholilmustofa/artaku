import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:artaku/core/constants/app_text_styles.dart';
import 'package:artaku/core/constants/app_spacing.dart';
import 'package:artaku/core/constants/app_constants.dart';
import 'package:artaku/core/extensions/theme_extension.dart';
import 'package:artaku/presentation/providers/auth_provider.dart';
import 'package:artaku/presentation/providers/transaction_provider.dart';
import 'package:artaku/core/utils/category_name_helper.dart';
import 'package:intl/intl.dart';

/// Dashboard Home Screen - Beranda Tab
class DashboardHomeScreen extends StatelessWidget {
  final Function(int)? onSwitchTab;

  const DashboardHomeScreen({super.key, this.onSwitchTab});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final userName = authProvider.currentUser?.name ?? 'User';
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false, // Align left
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getGreeting(),
              style: AppTextStyles.bodySmall.copyWith(
                color: context.textSecondary,
              ),
            ),
            Text(
              'Halo, $userName',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: GestureDetector(
              onTap: () {
                // Navigate to settings (tab 3)
                onSwitchTab?.call(3);
              },
              child: CircleAvatar(
                radius: 18,
                backgroundColor: context.primaryColor.withValues(alpha: 0.1),
                backgroundImage: user?.profilePicturePath != null
                    ? FileImage(File(user!.profilePicturePath!))
                    : null,
                child: user?.profilePicturePath == null
                    ? Icon(Icons.person, size: 18, color: context.primaryColor)
                    : null,
              ),
            ),
          ),
        ],
      ),
      body: transactionProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Balance Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          context.primaryColor,
                          context.primaryColor.withValues(alpha: 0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadiusXLarge,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: context.primaryColor.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Saldo',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Rp ${NumberFormat('#,###', 'id_ID').format(transactionProvider.balance)}',
                          style: AppTextStyles.headlineLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Monthly Summary
                  Row(
                    children: [
                      Expanded(
                        child: _buildSummaryCard(
                          'Pemasukan',
                          'Rp ${NumberFormat('#,###', 'id_ID').format(transactionProvider.totalIncome)}',
                          context.incomeColor,
                          Icons.trending_up,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _buildSummaryCard(
                          'Pengeluaran',
                          'Rp ${NumberFormat('#,###', 'id_ID').format(transactionProvider.totalExpense)}',
                          context.expenseColor,
                          Icons.trending_down,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Recent Transactions Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Transaksi Terbaru',
                        style: AppTextStyles.titleMedium,
                      ),
                      TextButton(
                        onPressed: () {
                          // Switch to transaction history tab (index 1)
                          onSwitchTab?.call(1);
                        },
                        child: Text(
                          'Lihat Semua',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: context.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  // Recent Transactions or Empty State
                  transactionProvider.recentTransactions.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.xl),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.receipt_long_outlined,
                                  size: 80,
                                  color: context.textSecondary.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  'Belum ada transaksi',
                                  style: AppTextStyles.titleMedium.copyWith(
                                    color: context.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Text(
                                  'Mulai catat keuangan Anda',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: context.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              transactionProvider.recentTransactions.length,
                          itemBuilder: (context, index) {
                            final transaction =
                                transactionProvider.recentTransactions[index];
                            final isIncome = transaction.isIncome;
                            final color = isIncome
                                ? context.incomeColor
                                : context.expenseColor;

                            return Card(
                              margin: const EdgeInsets.only(
                                bottom: AppSpacing.sm,
                              ),
                              child: ListTile(
                                leading: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: color.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    isIncome
                                        ? Icons.trending_up
                                        : Icons.trending_down,
                                    color: color,
                                    size: 24,
                                  ),
                                ),
                                title: Text(
                                  CategoryNameHelper.getIndonesianName(
                                    transaction.categoryId,
                                  ),
                                  style: AppTextStyles.titleSmall,
                                ),
                                subtitle: Text(
                                  DateFormat(
                                    'dd MMM yyyy',
                                    'id_ID',
                                  ).format(transaction.date),
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: context.textSecondary,
                                  ),
                                ),
                                trailing: Text(
                                  '${isIncome ? '+' : '-'} Rp ${NumberFormat('#,###', 'id_ID').format(transaction.amount)}',
                                  style: AppTextStyles.titleSmall.copyWith(
                                    color: color,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String amount,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: AppSpacing.xs),
              Text(
                title,
                style: AppTextStyles.bodySmall.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            amount,
            style: AppTextStyles.titleMedium.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 4 && hour < 12) {
      return 'Good Morning ☀️';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon 🌤️';
    } else {
      return 'Good Evening 🌙';
    }
  }
}
