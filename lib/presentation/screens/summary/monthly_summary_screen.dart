import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:artaku/core/constants/app_text_styles.dart';
import 'package:artaku/core/constants/app_spacing.dart';
import 'package:artaku/core/extensions/theme_extension.dart';
import 'package:artaku/domain/entities/transaction.dart';
import 'package:artaku/presentation/providers/auth_provider.dart';
import 'package:artaku/presentation/providers/transaction_provider.dart';
import 'package:artaku/core/utils/category_name_helper.dart';
import 'package:intl/intl.dart';

/// Monthly Summary Screen
class MonthlySummaryScreen extends StatefulWidget {
  const MonthlySummaryScreen({super.key});

  @override
  State<MonthlySummaryScreen> createState() => _MonthlySummaryScreenState();
}

class _MonthlySummaryScreenState extends State<MonthlySummaryScreen> {
  DateTime _selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final transactionProvider = Provider.of<TransactionProvider>(
      context,
      listen: false,
    );

    if (authProvider.currentUser != null) {
      // Get first and last day of selected month
      final firstDay = DateTime(_selectedMonth.year, _selectedMonth.month, 1);
      final lastDay = DateTime(
        _selectedMonth.year,
        _selectedMonth.month + 1,
        0,
      );

      await transactionProvider.loadTransactions(
        authProvider.currentUser!.id,
        startDate: firstDay,
        endDate: lastDay,
      );
    }
  }

  void _changeMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(
        _selectedMonth.year,
        _selectedMonth.month + delta,
      );
    });
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan Bulanan')),
      body: transactionProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Month Selector
                  _buildMonthSelector(),

                  const SizedBox(height: AppSpacing.lg),

                  // Summary Cards
                  _buildSummaryCards(transactionProvider),

                  const SizedBox(height: AppSpacing.xl),

                  // Pie Chart - Expense by Category
                  if (transactionProvider.totalExpense > 0) ...[
                    Text(
                      'Pengeluaran per Kategori',
                      style: AppTextStyles.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildExpensePieChart(transactionProvider),
                    const SizedBox(height: AppSpacing.xl),
                  ],

                  // Category Breakdown
                  Text('Detail Kategori', style: AppTextStyles.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  _buildCategoryBreakdown(transactionProvider),
                ],
              ),
            ),
    );
  }

  Widget _buildMonthSelector() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => _changeMonth(-1),
            ),
            Text(
              DateFormat('MMMM yyyy', 'id_ID').format(_selectedMonth),
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed:
                  _selectedMonth.month == DateTime.now().month &&
                      _selectedMonth.year == DateTime.now().year
                  ? null
                  : () => _changeMonth(1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards(TransactionProvider provider) {
    return Column(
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
                provider.balance >= 0
                    ? context.incomeColor
                    : context.legacyError,
                provider.balance >= 0
                    ? context.incomeColor.withValues(alpha: 0.7)
                    : context.legacyError.withValues(alpha: 0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                'Saldo Bulan Ini',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Rp ${NumberFormat('#,###', 'id_ID').format(provider.balance)}',
                style: AppTextStyles.displaySmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Income & Expense Cards
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Pemasukan',
                provider.totalIncome,
                context.incomeColor,
                Icons.arrow_downward,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _buildStatCard(
                'Pengeluaran',
                provider.totalExpense,
                context.expenseColor,
                Icons.arrow_upward,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    double amount,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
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
                style: AppTextStyles.bodyMedium.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Rp ${NumberFormat('#,###', 'id_ID').format(amount)}',
            style: AppTextStyles.titleLarge.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpensePieChart(TransactionProvider provider) {
    // Group expenses by category
    final categoryExpenses = <String, double>{};

    for (final transaction in provider.getTransactionsByType(
      TransactionType.expense,
    )) {
      categoryExpenses[transaction.categoryId] =
          (categoryExpenses[transaction.categoryId] ?? 0) + transaction.amount;
    }

    if (categoryExpenses.isEmpty) {
      return const SizedBox.shrink();
    }

    // Sort by amount
    final sortedEntries = categoryExpenses.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    // Take top 5 categories
    final topCategories = sortedEntries.take(5).toList();
    final otherAmount = sortedEntries
        .skip(5)
        .fold(0.0, (sum, entry) => sum + entry.value);

    if (otherAmount > 0) {
      topCategories.add(MapEntry('Lainnya', otherAmount));
    }

    // Generate colors
    final colors = [
      context.primaryColor,
      context.secondaryColor,
      context.incomeColor,
      context.expenseColor,
      context.legacyWarning,
      context.textSecondary,
    ];

    return SizedBox(
      height: 400, // Increased height for legend
      child: Column(
        children: [
          Expanded(
            child: PieChart(
              PieChartData(
                sections: topCategories.asMap().entries.map((entry) {
                  final index = entry.key;
                  final category = entry.value;
                  final percentage =
                      (category.value / provider.totalExpense) * 100;
                  final isTouched =
                      index == -1; // Placeholder for touch interaction logic

                  return PieChartSectionData(
                    value: category.value,
                    title: '${percentage.toStringAsFixed(1)}%',
                    color: colors[index % colors.length],
                    radius: isTouched ? 110 : 100,
                    titleStyle: AppTextStyles.labelMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList(),
                sectionsSpace: 2,
                centerSpaceRadius: 0,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // Legend
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: topCategories.asMap().entries.map((entry) {
              final index = entry.key;
              final categoryId = entry.value.key;
              final categoryName = CategoryNameHelper.getIndonesianName(
                categoryId,
              );
              final color = colors[index % colors.length];

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    categoryName,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: context.textSecondary,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBreakdown(TransactionProvider provider) {
    // Group all transactions by category
    final categoryTotals = <String, Map<String, dynamic>>{};

    for (final transaction in provider.transactions) {
      if (!categoryTotals.containsKey(transaction.categoryId)) {
        categoryTotals[transaction.categoryId] = {
          'income': 0.0,
          'expense': 0.0,
          'count': 0,
        };
      }

      if (transaction.isIncome) {
        categoryTotals[transaction.categoryId]!['income'] += transaction.amount;
      } else {
        categoryTotals[transaction.categoryId]!['expense'] +=
            transaction.amount;
      }
      categoryTotals[transaction.categoryId]!['count']++;
    }

    if (categoryTotals.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            children: [
              Icon(
                Icons.pie_chart_outline,
                size: 80,
                color: context.textSecondary.withValues(alpha: 0.5),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Belum ada transaksi bulan ini',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: context.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Sort by total amount
    final sortedCategories = categoryTotals.entries.toList()
      ..sort((a, b) {
        final totalA = a.value['income'] + a.value['expense'];
        final totalB = b.value['income'] + b.value['expense'];
        return totalB.compareTo(totalA);
      });

    return Column(
      children: sortedCategories.map((entry) {
        final categoryId = entry.key;
        final data = entry.value;
        final income = data['income'] as double;
        final expense = data['expense'] as double;
        final count = data['count'] as int;
        final total = income + expense;

        return Card(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      CategoryNameHelper.getIndonesianName(categoryId),
                      style: AppTextStyles.titleMedium,
                    ),
                    Text(
                      '$count transaksi',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: context.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                if (income > 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pemasukan',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: context.incomeColor,
                        ),
                      ),
                      Text(
                        'Rp ${NumberFormat('#,###', 'id_ID').format(income)}',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: context.incomeColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                if (expense > 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pengeluaran',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: context.expenseColor,
                        ),
                      ),
                      Text(
                        'Rp ${NumberFormat('#,###', 'id_ID').format(expense)}',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: context.expenseColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                const Divider(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: AppTextStyles.titleSmall),
                    Text(
                      'Rp ${NumberFormat('#,###', 'id_ID').format(total)}',
                      style: AppTextStyles.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
