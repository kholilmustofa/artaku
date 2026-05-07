import 'package:artaku/domain/entities/transaction.dart';
import 'package:artaku/domain/entities/category.dart';
import 'package:artaku/data/services/database_service.dart';
import 'package:artaku/core/constants/app_constants.dart';
import 'package:uuid/uuid.dart';

/// Transaction Repository
class TransactionRepository {
  final DatabaseService _databaseService;

  TransactionRepository({required DatabaseService databaseService})
    : _databaseService = databaseService;

  /// Create new transaction
  Future<Transaction> createTransaction({
    required String userId,
    required TransactionType type,
    required double amount,
    required String categoryId,
    required DateTime date,
    String? notes,
  }) async {
    final db = await _databaseService.database;

    final transactionId = const Uuid().v4();
    final now = DateTime.now().millisecondsSinceEpoch;

    final transactionData = {
      'id': transactionId,
      'user_id': userId,
      'type': type.name,
      'amount': amount,
      'category_id': categoryId,
      'date': date.millisecondsSinceEpoch,
      'notes': notes,
      'created_at': now,
    };

    await db.insert(AppConstants.transactionsTable, transactionData);

    return Transaction(
      id: transactionId,
      userId: userId,
      type: type,
      amount: amount,
      categoryId: categoryId,
      date: date,
      notes: notes,
      createdAt: DateTime.fromMillisecondsSinceEpoch(now),
    );
  }

  /// Get all transactions for user
  Future<List<Transaction>> getTransactions({
    required String userId,
    TransactionType? type,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await _databaseService.database;

    String whereClause = 'user_id = ?';
    List<dynamic> whereArgs = [userId];

    if (type != null) {
      whereClause += ' AND type = ?';
      whereArgs.add(type.name);
    }

    if (startDate != null) {
      whereClause += ' AND date >= ?';
      whereArgs.add(startDate.millisecondsSinceEpoch);
    }

    if (endDate != null) {
      whereClause += ' AND date <= ?';
      whereArgs.add(endDate.millisecondsSinceEpoch);
    }

    final results = await db.query(
      AppConstants.transactionsTable,
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'date DESC',
    );

    return results.map((data) => Transaction.fromJson(data)).toList();
  }

  /// Get transaction by ID
  Future<Transaction?> getTransactionById(String id) async {
    final db = await _databaseService.database;

    final results = await db.query(
      AppConstants.transactionsTable,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isEmpty) return null;

    return Transaction.fromJson(results.first);
  }

  /// Update transaction
  Future<void> updateTransaction({
    required String id,
    TransactionType? type,
    double? amount,
    String? categoryId,
    DateTime? date,
    String? notes,
  }) async {
    final db = await _databaseService.database;

    final updateData = <String, dynamic>{};

    if (type != null) updateData['type'] = type.name;
    if (amount != null) updateData['amount'] = amount;
    if (categoryId != null) updateData['category_id'] = categoryId;
    if (date != null) updateData['date'] = date.millisecondsSinceEpoch;
    if (notes != null) updateData['notes'] = notes;

    if (updateData.isEmpty) return;

    await db.update(
      AppConstants.transactionsTable,
      updateData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Delete transaction
  Future<void> deleteTransaction(String id) async {
    final db = await _databaseService.database;

    await db.delete(
      AppConstants.transactionsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Get total income for user
  Future<double> getTotalIncome({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final transactions = await getTransactions(
      userId: userId,
      type: TransactionType.income,
      startDate: startDate,
      endDate: endDate,
    );

    return transactions.fold<double>(
      0.0,
      (double sum, transaction) => sum + transaction.amount,
    );
  }

  /// Get total expense for user
  Future<double> getTotalExpense({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final transactions = await getTransactions(
      userId: userId,
      type: TransactionType.expense,
      startDate: startDate,
      endDate: endDate,
    );

    return transactions.fold<double>(
      0.0,
      (double sum, transaction) => sum + transaction.amount,
    );
  }

  /// Get balance for user
  Future<double> getBalance({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final income = await getTotalIncome(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );

    final expense = await getTotalExpense(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );

    return income - expense;
  }

  /// Get all categories
  Future<List<Category>> getCategories({TransactionType? type}) async {
    final db = await _databaseService.database;

    final results = await db.query(
      AppConstants.categoriesTable,
      where: type != null ? 'type = ?' : null,
      whereArgs: type != null ? [type.name] : null,
      orderBy: 'name ASC',
    );

    return results.map((data) => Category.fromJson(data)).toList();
  }

  /// Get category by ID
  Future<Category?> getCategoryById(String id) async {
    final db = await _databaseService.database;

    final results = await db.query(
      AppConstants.categoriesTable,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (results.isEmpty) return null;

    return Category.fromJson(results.first);
  }
}
