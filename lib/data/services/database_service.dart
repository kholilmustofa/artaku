import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:artaku/core/constants/app_constants.dart';

/// Database Service for Artaku
class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, AppConstants.databaseName);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create users table
    await db.execute('''
      CREATE TABLE ${AppConstants.usersTable} (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password_hash TEXT NOT NULL,
        profile_picture_path TEXT,
        created_at INTEGER NOT NULL,
        updated_at INTEGER
      )
    ''');

    // Create categories table
    await db.execute('''
      CREATE TABLE ${AppConstants.categoriesTable} (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        icon_name TEXT NOT NULL,
        color_hex TEXT NOT NULL,
        type TEXT NOT NULL CHECK(type IN ('income', 'expense')),
        is_default INTEGER NOT NULL DEFAULT 1
      )
    ''');

    // Create transactions table
    await db.execute('''
      CREATE TABLE ${AppConstants.transactionsTable} (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        type TEXT NOT NULL CHECK(type IN ('income', 'expense')),
        amount REAL NOT NULL,
        category_id TEXT NOT NULL,
        date INTEGER NOT NULL,
        notes TEXT,
        created_at INTEGER NOT NULL,
        FOREIGN KEY (user_id) REFERENCES ${AppConstants.usersTable}(id) ON DELETE CASCADE,
        FOREIGN KEY (category_id) REFERENCES ${AppConstants.categoriesTable}(id)
      )
    ''');

    // Create user preferences table
    await db.execute('''
      CREATE TABLE ${AppConstants.preferencesTable} (
        user_id TEXT PRIMARY KEY,
        currency TEXT NOT NULL DEFAULT 'IDR',
        theme_mode TEXT NOT NULL DEFAULT 'system',
        locale TEXT NOT NULL DEFAULT 'id',
        FOREIGN KEY (user_id) REFERENCES ${AppConstants.usersTable}(id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better performance
    await db.execute('''
      CREATE INDEX idx_transactions_user_id ON ${AppConstants.transactionsTable}(user_id)
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_date ON ${AppConstants.transactionsTable}(date)
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_category_id ON ${AppConstants.transactionsTable}(category_id)
    ''');

    // Insert default categories
    await _insertDefaultCategories(db);
  }

  Future<void> _insertDefaultCategories(Database db) async {
    // Income categories
    final incomeCategories = [
      {
        'id': 'income_salary',
        'name': 'Gaji',
        'icon_name': 'work',
        'color_hex': '#4A90E2',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_bonus',
        'name': 'Bonus',
        'icon_name': 'star',
        'color_hex': '#F39C12',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_freelance',
        'name': 'Freelance',
        'icon_name': 'laptop_mac',
        'color_hex': '#9B59B6',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_business',
        'name': 'Bisnis',
        'icon_name': 'business',
        'color_hex': '#16A085',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_investment',
        'name': 'Investasi',
        'icon_name': 'trending_up',
        'color_hex': '#27AE60',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_dividend',
        'name': 'Dividen',
        'icon_name': 'account_balance',
        'color_hex': '#2980B9',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_interest',
        'name': 'Bunga',
        'icon_name': 'savings',
        'color_hex': '#8E44AD',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_commission',
        'name': 'Komisi',
        'icon_name': 'percent',
        'color_hex': '#D35400',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_rental',
        'name': 'Sewa',
        'icon_name': 'home',
        'color_hex': '#C0392B',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_refund',
        'name': 'Pengembalian',
        'icon_name': 'replay',
        'color_hex': '#7F8C8D',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_gift',
        'name': 'Hadiah',
        'icon_name': 'card_giftcard',
        'color_hex': '#E74C3C',
        'type': 'income',
        'is_default': 1,
      },
      {
        'id': 'income_other',
        'name': 'Lainnya',
        'icon_name': 'attach_money',
        'color_hex': '#95A5A6',
        'type': 'income',
        'is_default': 1,
      },
    ];

    // Expense categories
    final expenseCategories = [
      {
        'id': 'expense_food',
        'name': 'Makanan & Minuman',
        'icon_name': 'restaurant',
        'color_hex': '#E67E22',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_transport',
        'name': 'Transportasi',
        'icon_name': 'directions_car',
        'color_hex': '#3498DB',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_shopping',
        'name': 'Belanja',
        'icon_name': 'shopping_bag',
        'color_hex': '#E74C3C',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_entertainment',
        'name': 'Hiburan',
        'icon_name': 'movie',
        'color_hex': '#9B59B6',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_bills',
        'name': 'Tagihan & Utilitas',
        'icon_name': 'receipt_long',
        'color_hex': '#F39C12',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_healthcare',
        'name': 'Kesehatan',
        'icon_name': 'local_hospital',
        'color_hex': '#1ABC9C',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_education',
        'name': 'Pendidikan',
        'icon_name': 'school',
        'color_hex': '#2ECC71',
        'type': 'expense',
        'is_default': 1,
      },
      {
        'id': 'expense_other',
        'name': 'Lainnya',
        'icon_name': 'more_horiz',
        'color_hex': '#95A5A6',
        'type': 'expense',
        'is_default': 1,
      },
    ];

    // Insert all categories
    for (var category in [...incomeCategories, ...expenseCategories]) {
      await db.insert(AppConstants.categoriesTable, category);
    }
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
