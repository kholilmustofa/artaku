# Artaku - Data Models & Interface Contracts

## Overview

This document defines all data models, entities, and interface contracts used throughout the Artaku application. These serve as the contract between different layers of the application.

---

## 1. Core Entities

### 1.1 User Entity

**Purpose:** Represents a user account in the system

```dart
class User {
  final String id;              // Unique identifier (UUID)
  final String name;            // User's full name
  final String email;           // User's email (unique)
  final DateTime createdAt;     // Account creation timestamp
  final DateTime? updatedAt;    // Last update timestamp

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
    this.updatedAt,
  });

  // Factory constructor from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at'] as int),
      updatedAt: json['updated_at'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(json['updated_at'] as int)
          : null,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'created_at': createdAt.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
    };
  }

  // Copy with method for immutability
  User copyWith({
    String? id,
    String? name,
    String? email,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
```

**Validation Rules:**
- `id`: Required, non-empty, valid UUID format
- `name`: Required, 2-50 characters
- `email`: Required, valid email format, unique
- `createdAt`: Required, not in future
- `updatedAt`: Optional, must be after createdAt if present

---

### 1.2 Transaction Entity

**Purpose:** Represents a financial transaction (income or expense)

```dart
enum TransactionType {
  income,
  expense;

  String get displayName {
    switch (this) {
      case TransactionType.income:
        return 'Income';
      case TransactionType.expense:
        return 'Expense';
    }
  }
}

class Transaction {
  final String id;                    // Unique identifier (UUID)
  final String userId;                // Owner user ID
  final TransactionType type;         // Income or Expense
  final double amount;                // Transaction amount (positive)
  final String categoryId;            // Category reference
  final DateTime date;                // Transaction date
  final String? notes;                // Optional notes
  final DateTime createdAt;           // Creation timestamp

  Transaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.date,
    this.notes,
    required this.createdAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: TransactionType.values.firstWhere(
        (e) => e.name == json['type'],
      ),
      amount: (json['amount'] as num).toDouble(),
      categoryId: json['category_id'] as String,
      date: DateTime.fromMillisecondsSinceEpoch(json['date'] as int),
      notes: json['notes'] as String?,
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at'] as int),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type.name,
      'amount': amount,
      'category_id': categoryId,
      'date': date.millisecondsSinceEpoch,
      'notes': notes,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  Transaction copyWith({
    String? id,
    String? userId,
    TransactionType? type,
    double? amount,
    String? categoryId,
    DateTime? date,
    String? notes,
    DateTime? createdAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Helper methods
  bool get isIncome => type == TransactionType.income;
  bool get isExpense => type == TransactionType.expense;
}
```

**Validation Rules:**
- `id`: Required, non-empty, valid UUID
- `userId`: Required, must exist in users table
- `type`: Required, must be 'income' or 'expense'
- `amount`: Required, must be > 0
- `categoryId`: Required, must exist in categories table
- `date`: Required, not in future
- `notes`: Optional, max 500 characters
- `createdAt`: Required

---

### 1.3 Category Entity

**Purpose:** Represents a transaction category

```dart
class Category {
  final String id;                    // Unique identifier (UUID)
  final String name;                  // Category name
  final String iconName;              // Material icon name
  final String colorHex;              // Hex color code
  final TransactionType type;         // Income or Expense category
  final bool isDefault;               // System vs user-created

  Category({
    required this.id,
    required this.name,
    required this.iconName,
    required this.colorHex,
    required this.type,
    this.isDefault = false,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      iconName: json['icon_name'] as String,
      colorHex: json['color_hex'] as String,
      type: TransactionType.values.firstWhere(
        (e) => e.name == json['type'],
      ),
      isDefault: (json['is_default'] as int) == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon_name': iconName,
      'color_hex': colorHex,
      'type': type.name,
      'is_default': isDefault ? 1 : 0,
    };
  }

  Category copyWith({
    String? id,
    String? name,
    String? iconName,
    String? colorHex,
    TransactionType? type,
    bool? isDefault,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      type: type ?? this.type,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  // Helper to get Color object
  Color get color => Color(int.parse(colorHex.replaceFirst('#', '0xFF')));
}
```

**Validation Rules:**
- `id`: Required, non-empty, valid UUID
- `name`: Required, 2-30 characters
- `iconName`: Required, valid Material icon name
- `colorHex`: Required, valid hex color format (#RRGGBB)
- `type`: Required, must be 'income' or 'expense'
- `isDefault`: Required, boolean

---

### 1.4 User Preferences Entity

**Purpose:** Stores user-specific application preferences

```dart
enum ThemeMode {
  light,
  dark,
  system;

  String get displayName {
    switch (this) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }
}

class UserPreferences {
  final String userId;                // User reference
  final String currency;              // Currency code (USD, EUR, INR, etc.)
  final ThemeMode themeMode;          // Theme preference
  final String locale;                // Locale code (en, es, etc.)

  UserPreferences({
    required this.userId,
    this.currency = 'USD',
    this.themeMode = ThemeMode.system,
    this.locale = 'en',
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      userId: json['user_id'] as String,
      currency: json['currency'] as String,
      themeMode: ThemeMode.values.firstWhere(
        (e) => e.name == json['theme_mode'],
        orElse: () => ThemeMode.system,
      ),
      locale: json['locale'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'currency': currency,
      'theme_mode': themeMode.name,
      'locale': locale,
    };
  }

  UserPreferences copyWith({
    String? userId,
    String? currency,
    ThemeMode? themeMode,
    String? locale,
  }) {
    return UserPreferences(
      userId: userId ?? this.userId,
      currency: currency ?? this.currency,
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }
}
```

**Validation Rules:**
- `userId`: Required, must exist in users table
- `currency`: Required, valid ISO 4217 currency code
- `themeMode`: Required, must be 'light', 'dark', or 'system'
- `locale`: Required, valid locale code

---

## 2. Data Transfer Objects (DTOs)

### 2.1 Login Request

```dart
class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}
```

### 2.2 Register Request

```dart
class RegisterRequest {
  final String name;
  final String email;
  final String password;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
    };
  }
}
```

### 2.3 Create Transaction Request

```dart
class CreateTransactionRequest {
  final TransactionType type;
  final double amount;
  final String categoryId;
  final DateTime date;
  final String? notes;

  CreateTransactionRequest({
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.date,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'amount': amount,
      'category_id': categoryId,
      'date': date.millisecondsSinceEpoch,
      'notes': notes,
    };
  }
}
```

---

## 3. Response Models

### 3.1 Auth Response

```dart
class AuthResponse {
  final User user;
  final String token;

  AuthResponse({
    required this.user,
    required this.token,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );
  }
}
```

### 3.2 Transaction with Category

```dart
class TransactionWithCategory {
  final Transaction transaction;
  final Category category;

  TransactionWithCategory({
    required this.transaction,
    required this.category,
  });

  // Helper getters
  String get id => transaction.id;
  String get categoryName => category.name;
  String get iconName => category.iconName;
  Color get categoryColor => category.color;
  double get amount => transaction.amount;
  DateTime get date => transaction.date;
  TransactionType get type => transaction.type;
  String? get notes => transaction.notes;
}
```

### 3.3 Monthly Summary

```dart
class MonthlySummary {
  final int year;
  final int month;
  final double totalIncome;
  final double totalExpense;
  final double balance;
  final List<CategorySummary> categoryBreakdown;

  MonthlySummary({
    required this.year,
    required this.month,
    required this.totalIncome,
    required this.totalExpense,
    required this.categoryBreakdown,
  }) : balance = totalIncome - totalExpense;

  // Helper getters
  String get monthName {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  String get displayPeriod => '$monthName $year';
}

class CategorySummary {
  final Category category;
  final double amount;
  final int transactionCount;
  final double percentage;

  CategorySummary({
    required this.category,
    required this.amount,
    required this.transactionCount,
    required this.percentage,
  });

  String get categoryName => category.name;
  Color get categoryColor => category.color;
  String get iconName => category.iconName;
}
```

### 3.4 Dashboard Summary

```dart
class DashboardSummary {
  final double totalBalance;
  final double monthlyIncome;
  final double monthlyExpense;
  final List<TransactionWithCategory> recentTransactions;

  DashboardSummary({
    required this.totalBalance,
    required this.monthlyIncome,
    required this.monthlyExpense,
    required this.recentTransactions,
  });

  double get monthlyBalance => monthlyIncome - monthlyExpense;
}
```

---

## 4. Repository Interfaces

### 4.1 Auth Repository

```dart
abstract class AuthRepository {
  /// Register a new user
  /// Returns [User] on success
  /// Throws [AuthException] on failure
  Future<User> register(RegisterRequest request);

  /// Login with email and password
  /// Returns [AuthResponse] with user and token
  /// Throws [AuthException] on failure
  Future<AuthResponse> login(LoginRequest request);

  /// Logout current user
  /// Clears stored credentials
  Future<void> logout();

  /// Get currently authenticated user
  /// Returns [User] if authenticated, null otherwise
  Future<User?> getCurrentUser();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();
}
```

### 4.2 Transaction Repository

```dart
abstract class TransactionRepository {
  /// Create a new transaction
  /// Returns created [Transaction]
  Future<Transaction> createTransaction(
    String userId,
    CreateTransactionRequest request,
  );

  /// Get all transactions for a user
  /// Optional filters: type, categoryId, dateRange
  Future<List<TransactionWithCategory>> getTransactions({
    required String userId,
    TransactionType? type,
    String? categoryId,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get transaction by ID
  /// Returns [Transaction] or null if not found
  Future<Transaction?> getTransactionById(String id);

  /// Update a transaction
  /// Returns updated [Transaction]
  Future<Transaction> updateTransaction(Transaction transaction);

  /// Delete a transaction
  /// Returns true if deleted successfully
  Future<bool> deleteTransaction(String id);

  /// Get monthly summary
  Future<MonthlySummary> getMonthlySummary({
    required String userId,
    required int year,
    required int month,
  });

  /// Get dashboard summary
  Future<DashboardSummary> getDashboardSummary(String userId);

  /// Calculate total balance
  Future<double> getTotalBalance(String userId);
}
```

### 4.3 Category Repository

```dart
abstract class CategoryRepository {
  /// Get all categories
  /// Optional filter by type
  Future<List<Category>> getCategories({TransactionType? type});

  /// Get category by ID
  Future<Category?> getCategoryById(String id);

  /// Create a new category (user-created)
  Future<Category> createCategory(Category category);

  /// Update a category (only user-created)
  Future<Category> updateCategory(Category category);

  /// Delete a category (only user-created)
  Future<bool> deleteCategory(String id);

  /// Initialize default categories
  Future<void> initializeDefaultCategories();
}
```

### 4.4 User Preferences Repository

```dart
abstract class UserPreferencesRepository {
  /// Get user preferences
  /// Creates default preferences if not found
  Future<UserPreferences> getPreferences(String userId);

  /// Update user preferences
  Future<UserPreferences> updatePreferences(UserPreferences preferences);

  /// Update currency
  Future<void> updateCurrency(String userId, String currency);

  /// Update theme mode
  Future<void> updateThemeMode(String userId, ThemeMode themeMode);

  /// Update locale
  Future<void> updateLocale(String userId, String locale);
}
```

---

## 5. Service Interfaces

### 5.1 Database Service

```dart
abstract class DatabaseService {
  /// Initialize database
  /// Creates tables if they don't exist
  Future<void> initialize();

  /// Execute a raw query
  Future<List<Map<String, dynamic>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<dynamic>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  });

  /// Insert a record
  Future<int> insert(String table, Map<String, dynamic> values);

  /// Update records
  Future<int> update(
    String table,
    Map<String, dynamic> values, {
    String? where,
    List<dynamic>? whereArgs,
  });

  /// Delete records
  Future<int> delete(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
  });

  /// Execute raw SQL
  Future<void> execute(String sql);

  /// Close database connection
  Future<void> close();
}
```

### 5.2 Secure Storage Service

```dart
abstract class SecureStorageService {
  /// Store a secure value
  Future<void> write(String key, String value);

  /// Read a secure value
  Future<String?> read(String key);

  /// Delete a secure value
  Future<void> delete(String key);

  /// Delete all secure values
  Future<void> deleteAll();

  /// Check if key exists
  Future<bool> containsKey(String key);
}
```

### 5.3 Local Storage Service

```dart
abstract class LocalStorageService {
  /// Store a string value
  Future<bool> setString(String key, String value);

  /// Get a string value
  Future<String?> getString(String key);

  /// Store an integer value
  Future<bool> setInt(String key, int value);

  /// Get an integer value
  Future<int?> getInt(String key);

  /// Store a boolean value
  Future<bool> setBool(String key, bool value);

  /// Get a boolean value
  Future<bool?> getBool(String key);

  /// Remove a value
  Future<bool> remove(String key);

  /// Clear all values
  Future<bool> clear();
}
```

---

## 6. Exception Classes

### 6.1 Auth Exception

```dart
class AuthException implements Exception {
  final String message;
  final AuthErrorCode code;

  AuthException(this.message, this.code);

  @override
  String toString() => message;
}

enum AuthErrorCode {
  invalidCredentials,
  emailAlreadyExists,
  weakPassword,
  invalidEmail,
  userNotFound,
  unknown,
}
```

### 6.2 Database Exception

```dart
class DatabaseException implements Exception {
  final String message;
  final DatabaseErrorCode code;

  DatabaseException(this.message, this.code);

  @override
  String toString() => message;
}

enum DatabaseErrorCode {
  notFound,
  insertFailed,
  updateFailed,
  deleteFailed,
  queryFailed,
  constraintViolation,
  unknown,
}
```

### 6.3 Validation Exception

```dart
class ValidationException implements Exception {
  final Map<String, String> errors;

  ValidationException(this.errors);

  @override
  String toString() => errors.toString();
}
```

---

## 7. Validation Rules

### 7.1 User Validation

```dart
class UserValidator {
  static ValidationException? validate(RegisterRequest request) {
    final errors = <String, String>{};

    // Name validation
    if (request.name.trim().isEmpty) {
      errors['name'] = 'Name is required';
    } else if (request.name.trim().length < 2) {
      errors['name'] = 'Name must be at least 2 characters';
    } else if (request.name.trim().length > 50) {
      errors['name'] = 'Name must not exceed 50 characters';
    }

    // Email validation
    if (request.email.trim().isEmpty) {
      errors['email'] = 'Email is required';
    } else if (!EmailValidator.validate(request.email)) {
      errors['email'] = 'Invalid email format';
    }

    // Password validation
    if (request.password.isEmpty) {
      errors['password'] = 'Password is required';
    } else if (request.password.length < 6) {
      errors['password'] = 'Password must be at least 6 characters';
    }

    return errors.isEmpty ? null : ValidationException(errors);
  }
}
```

### 7.2 Transaction Validation

```dart
class TransactionValidator {
  static ValidationException? validate(CreateTransactionRequest request) {
    final errors = <String, String>{};

    // Amount validation
    if (request.amount <= 0) {
      errors['amount'] = 'Amount must be greater than 0';
    }

    // Category validation
    if (request.categoryId.trim().isEmpty) {
      errors['category'] = 'Category is required';
    }

    // Date validation
    if (request.date.isAfter(DateTime.now())) {
      errors['date'] = 'Date cannot be in the future';
    }

    // Notes validation
    if (request.notes != null && request.notes!.length > 500) {
      errors['notes'] = 'Notes must not exceed 500 characters';
    }

    return errors.isEmpty ? null : ValidationException(errors);
  }
}
```

---

## 8. Constants

### 8.1 Storage Keys

```dart
class StorageKeys {
  static const String authToken = 'auth_token';
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String currency = 'currency';
  static const String themeMode = 'theme_mode';
  static const String locale = 'locale';
}
```

### 8.2 Database Constants

```dart
class DatabaseConstants {
  static const String databaseName = 'artaku.db';
  static const int databaseVersion = 1;

  // Table names
  static const String usersTable = 'users';
  static const String transactionsTable = 'transactions';
  static const String categoriesTable = 'categories';
  static const String preferencesTable = 'user_preferences';
}
```

---

## 9. Default Data

### 9.1 Default Categories

```dart
class DefaultCategories {
  static final List<Category> incomeCategories = [
    Category(
      id: 'income_salary',
      name: 'Salary',
      iconName: 'work',
      colorHex: '#4A90E2',
      type: TransactionType.income,
      isDefault: true,
    ),
    Category(
      id: 'income_freelance',
      name: 'Freelance',
      iconName: 'laptop_mac',
      colorHex: '#9B59B6',
      type: TransactionType.income,
      isDefault: true,
    ),
    Category(
      id: 'income_investment',
      name: 'Investment',
      iconName: 'trending_up',
      colorHex: '#27AE60',
      type: TransactionType.income,
      isDefault: true,
    ),
    Category(
      id: 'income_gift',
      name: 'Gift',
      iconName: 'card_giftcard',
      colorHex: '#E74C3C',
      type: TransactionType.income,
      isDefault: true,
    ),
    Category(
      id: 'income_other',
      name: 'Other Income',
      iconName: 'attach_money',
      colorHex: '#95A5A6',
      type: TransactionType.income,
      isDefault: true,
    ),
  ];

  static final List<Category> expenseCategories = [
    Category(
      id: 'expense_food',
      name: 'Food & Dining',
      iconName: 'restaurant',
      colorHex: '#E67E22',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_transport',
      name: 'Transportation',
      iconName: 'directions_car',
      colorHex: '#3498DB',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_shopping',
      name: 'Shopping',
      iconName: 'shopping_bag',
      colorHex: '#E74C3C',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_entertainment',
      name: 'Entertainment',
      iconName: 'movie',
      colorHex: '#9B59B6',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_bills',
      name: 'Bills & Utilities',
      iconName: 'receipt_long',
      colorHex: '#F39C12',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_healthcare',
      name: 'Healthcare',
      iconName: 'local_hospital',
      colorHex: '#1ABC9C',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_education',
      name: 'Education',
      iconName: 'school',
      colorHex: '#2ECC71',
      type: TransactionType.expense,
      isDefault: true,
    ),
    Category(
      id: 'expense_other',
      name: 'Other Expense',
      iconName: 'more_horiz',
      colorHex: '#95A5A6',
      type: TransactionType.expense,
      isDefault: true,
    ),
  ];

  static List<Category> get all => [...incomeCategories, ...expenseCategories];
}
```

---

**Document Version:** 1.0  
**Last Updated:** December 21, 2025  
**Status:** Complete
