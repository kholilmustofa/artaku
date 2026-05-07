import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:artaku/core/constants/app_text_styles.dart';
import 'package:artaku/core/constants/app_spacing.dart';
import 'package:artaku/core/extensions/theme_extension.dart';
import 'package:artaku/core/utils/category_name_helper.dart';
import 'package:artaku/domain/entities/transaction.dart';
import 'package:artaku/presentation/providers/auth_provider.dart';
import 'package:artaku/presentation/providers/transaction_provider.dart';
import 'package:intl/intl.dart';

/// Transaction History Screen
class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final transactionProvider = Provider.of<TransactionProvider>(
      context,
      listen: false,
    );

    if (authProvider.currentUser != null) {
      await transactionProvider.loadTransactions(authProvider.currentUser!.id);
    }
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _searchQuery = '';
      }
    });
  }

  List<Transaction> _filterTransactions(List<Transaction> transactions) {
    if (_searchQuery.isEmpty) {
      return transactions;
    }

    final query = _searchQuery.toLowerCase();
    return transactions.where((transaction) {
      // Search by category name
      final categoryName = CategoryNameHelper.getIndonesianName(
        transaction.categoryId,
      ).toLowerCase();

      // Search by amount
      final amount = transaction.amount.toString();

      // Search by notes
      final notes = transaction.notes?.toLowerCase() ?? '';

      // Search by type
      final type = transaction.isIncome ? 'pemasukan' : 'pengeluaran';

      return categoryName.contains(query) ||
          amount.contains(query) ||
          notes.contains(query) ||
          type.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final filteredTransactions = _filterTransactions(
      transactionProvider.transactions,
    );

    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? Container(
                height: 40,
                decoration: BoxDecoration(
                  color: context.cardColor,
                  borderRadius: BorderRadius.circular(
                    20,
                  ), // More rounded to match new design
                  border: Border.all(color: context.surfaceColor),
                ),
                child: TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Cari transaksi...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    hintStyle: AppTextStyles.bodyMedium.copyWith(
                      color: context.textSecondary,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: context.textSecondary,
                      size: 20,
                    ),
                  ),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: context.textPrimary,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              )
            : const Text('Riwayat Transaksi'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: transactionProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : filteredTransactions.isEmpty
          ? _searchQuery.isNotEmpty
                ? _buildNoResultsState()
                : _buildEmptyState()
          : _buildTransactionList(filteredTransactions),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 100,
              color: context.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Belum ada transaksi',
              style: AppTextStyles.titleLarge.copyWith(
                color: context.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Transaksi yang Anda tambahkan\nakan muncul di sini',
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pushNamed('/add-transaction');
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Transaksi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoResultsState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 100,
              color: context.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Tidak ada hasil',
              style: AppTextStyles.titleLarge.copyWith(
                color: context.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Tidak ditemukan transaksi dengan\nkata kunci "$_searchQuery"',
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _searchController.clear();
                  _searchQuery = '';
                });
              },
              icon: const Icon(Icons.clear),
              label: const Text('Hapus Pencarian'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionList(List<Transaction> transactions) {
    // Group transactions by date
    final groupedTransactions = <String, List<Transaction>>{};

    for (final transaction in transactions) {
      final dateKey = DateFormat('yyyy-MM-dd').format(transaction.date);
      if (!groupedTransactions.containsKey(dateKey)) {
        groupedTransactions[dateKey] = [];
      }
      groupedTransactions[dateKey]!.add(transaction);
    }

    final sortedDates = groupedTransactions.keys.toList()
      ..sort((a, b) => b.compareTo(a)); // Newest first

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: sortedDates.length,
        itemBuilder: (context, index) {
          final dateKey = sortedDates[index];
          final dateTransactions = groupedTransactions[dateKey]!;
          final date = DateTime.parse(dateKey);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                  horizontal: AppSpacing.xs,
                ),
                child: Text(
                  _formatDateHeader(date),
                  style: AppTextStyles.titleSmall.copyWith(
                    color: context.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Transactions for this date
              ...dateTransactions.map((transaction) {
                return _buildTransactionCard(transaction);
              }),

              const SizedBox(height: AppSpacing.sm),
            ],
          );
        },
      ),
    );
  }

  String _formatDateHeader(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final transactionDate = DateTime(date.year, date.month, date.day);

    if (transactionDate == today) {
      return 'Hari Ini';
    } else if (transactionDate == yesterday) {
      return 'Kemarin';
    } else {
      return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(date);
    }
  }

  Widget _buildTransactionCard(Transaction transaction) {
    final isIncome = transaction.isIncome;
    final color = isIncome ? context.incomeColor : context.expenseColor;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Dismissible(
        key: Key(transaction.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: AppSpacing.md),
          decoration: BoxDecoration(
            color: context.legacyError,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        confirmDismiss: (direction) async {
          return await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Hapus Transaksi'),
              content: const Text(
                'Apakah Anda yakin ingin menghapus transaksi ini?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.legacyError,
                  ),
                  child: const Text('Hapus'),
                ),
              ],
            ),
          );
        },
        onDismissed: (direction) async {
          final transactionProvider = Provider.of<TransactionProvider>(
            context,
            listen: false,
          );

          final success = await transactionProvider.deleteTransaction(
            transaction.id,
          );

          if (!mounted) return;

          if (success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Transaksi berhasil dihapus'),
                backgroundColor: context.legacySuccess,
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  transactionProvider.errorMessage ??
                      'Gagal menghapus transaksi',
                ),
                backgroundColor: context.legacyError,
              ),
            );
          }
        },
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isIncome ? Icons.trending_up : Icons.trending_down,
              color: color,
              size: 24,
            ),
          ),
          title: Text(
            CategoryNameHelper.getIndonesianName(transaction.categoryId),
            style: AppTextStyles.titleMedium,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('HH:mm', 'id_ID').format(transaction.date),
                style: AppTextStyles.bodySmall.copyWith(
                  color: context.textSecondary,
                ),
              ),
              if (transaction.notes != null && transaction.notes!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    transaction.notes!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: context.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
          trailing: Text(
            '${isIncome ? '+' : '-'} Rp ${NumberFormat('#,###', 'id_ID').format(transaction.amount)}',
            style: AppTextStyles.titleMedium.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          onTap: () {
            _showTransactionDetails(transaction);
          },
        ),
      ),
    );
  }

  void _showTransactionDetails(Transaction transaction) {
    final isIncome = transaction.isIncome;
    final color = isIncome ? context.incomeColor : context.expenseColor;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Detail Transaksi', style: AppTextStyles.titleLarge),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              // Amount
              Center(
                child: Text(
                  '${isIncome ? '+' : '-'} Rp ${NumberFormat('#,###', 'id_ID').format(transaction.amount)}',
                  style: AppTextStyles.headlineLarge.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),
              const Divider(),
              const SizedBox(height: AppSpacing.md),

              // Details
              _buildDetailRow('Tipe', isIncome ? 'Pemasukan' : 'Pengeluaran'),
              _buildDetailRow(
                'Kategori',
                CategoryNameHelper.getIndonesianName(transaction.categoryId),
              ),
              _buildDetailRow(
                'Tanggal',
                DateFormat(
                  'EEEE, dd MMMM yyyy',
                  'id_ID',
                ).format(transaction.date),
              ),
              _buildDetailRow(
                'Waktu',
                DateFormat('HH:mm', 'id_ID').format(transaction.date),
              ),
              if (transaction.notes != null && transaction.notes!.isNotEmpty)
                _buildDetailRow('Catatan', transaction.notes!),

              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
