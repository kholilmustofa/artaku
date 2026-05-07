import 'package:flutter/foundation.dart' hide Category;
import 'package:artaku/domain/entities/transaction.dart';
import 'package:artaku/domain/entities/category.dart';
import 'package:artaku/data/repositories/transaction_repository.dart';

/// Transaction Provider - Manages transaction state
class TransactionProvider extends ChangeNotifier {
  final TransactionRepository _transactionRepository;

  TransactionProvider({required TransactionRepository transactionRepository})
    : _transactionRepository = transactionRepository;

  List<Transaction> _transactions = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;

  double _totalIncome = 0.0;
  double _totalExpense = 0.0;
  double _balance = 0.0;

  // Getters
  List<Transaction> get transactions => _transactions;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  double get balance => _balance;

  /// Load all transactions for user
  Future<void> loadTransactions(
    String userId, {
    TransactionType? type,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _transactions = await _transactionRepository.getTransactions(
        userId: userId,
        type: type,
        startDate: startDate,
        endDate: endDate,
      );

      // Load totals
      await _loadTotals(userId, startDate: startDate, endDate: endDate);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Load categories
  Future<void> loadCategories({TransactionType? type}) async {
    try {
      _categories = await _transactionRepository.getCategories(type: type);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Load totals (income, expense, balance)
  Future<void> _loadTotals(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    _totalIncome = await _transactionRepository.getTotalIncome(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );

    _totalExpense = await _transactionRepository.getTotalExpense(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );

    _balance = await _transactionRepository.getBalance(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );
  }

  /// Create new transaction
  Future<bool> createTransaction({
    required String userId,
    required TransactionType type,
    required double amount,
    required String categoryId,
    required DateTime date,
    String? notes,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final transaction = await _transactionRepository.createTransaction(
        userId: userId,
        type: type,
        amount: amount,
        categoryId: categoryId,
        date: date,
        notes: notes,
      );

      // Add to local list
      _transactions.insert(0, transaction);

      // Update totals
      if (type == TransactionType.income) {
        _totalIncome += amount;
        _balance += amount;
      } else {
        _totalExpense += amount;
        _balance -= amount;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Update transaction
  Future<bool> updateTransaction({
    required String id,
    TransactionType? type,
    double? amount,
    String? categoryId,
    DateTime? date,
    String? notes,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _transactionRepository.updateTransaction(
        id: id,
        type: type,
        amount: amount,
        categoryId: categoryId,
        date: date,
        notes: notes,
      );

      // Reload transactions to reflect changes
      final index = _transactions.indexWhere((t) => t.id == id);
      if (index != -1) {
        final updated = await _transactionRepository.getTransactionById(id);
        if (updated != null) {
          _transactions[index] = updated;
        }
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Delete transaction
  Future<bool> deleteTransaction(String id) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Find transaction to update totals
      final transaction = _transactions.firstWhere((t) => t.id == id);

      await _transactionRepository.deleteTransaction(id);

      // Remove from local list
      _transactions.removeWhere((t) => t.id == id);

      // Update totals
      if (transaction.type == TransactionType.income) {
        _totalIncome -= transaction.amount;
        _balance -= transaction.amount;
      } else {
        _totalExpense -= transaction.amount;
        _balance += transaction.amount;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Get category by ID
  Future<Category?> getCategoryById(String id) async {
    try {
      return await _transactionRepository.getCategoryById(id);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Get recent transactions (limit 5)
  List<Transaction> get recentTransactions {
    return _transactions.take(5).toList();
  }

  /// Get transactions by type
  List<Transaction> getTransactionsByType(TransactionType type) {
    return _transactions.where((t) => t.type == type).toList();
  }
}
