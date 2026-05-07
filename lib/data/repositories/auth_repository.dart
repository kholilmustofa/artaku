import 'package:artaku/domain/entities/user.dart';
import 'package:artaku/data/services/database_service.dart';
import 'package:artaku/data/services/secure_storage_service.dart';
import 'package:artaku/core/constants/app_constants.dart';
import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';
import 'dart:convert';

/// Authentication Repository
class AuthRepository {
  final DatabaseService _databaseService;
  final SecureStorageService _secureStorage;

  AuthRepository({
    required DatabaseService databaseService,
    required SecureStorageService secureStorage,
  }) : _databaseService = databaseService,
       _secureStorage = secureStorage;

  /// Hash password using SHA256
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Register new user
  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final db = await _databaseService.database;

    // Check if email already exists
    final existingUsers = await db.query(
      AppConstants.usersTable,
      where: 'email = ?',
      whereArgs: [email.toLowerCase()],
    );

    if (existingUsers.isNotEmpty) {
      throw Exception('Email sudah terdaftar');
    }

    // Create new user
    final userId = const Uuid().v4();
    final passwordHash = _hashPassword(password);
    final now = DateTime.now().millisecondsSinceEpoch;

    final userData = {
      'id': userId,
      'name': name.trim(),
      'email': email.toLowerCase().trim(),
      'password_hash': passwordHash,
      'created_at': now,
    };

    await db.insert(AppConstants.usersTable, userData);

    // Create default preferences for user
    await db.insert(AppConstants.preferencesTable, {
      'user_id': userId,
      'currency': AppConstants.defaultCurrency,
      'theme_mode': AppConstants.defaultThemeMode,
      'locale': AppConstants.defaultLocale,
    });

    // Save auth token
    await _secureStorage.write(AppConstants.authTokenKey, userId);
    await _secureStorage.write(AppConstants.userIdKey, userId);
    await _secureStorage.write(AppConstants.userEmailKey, email.toLowerCase());

    return User(
      id: userId,
      name: name.trim(),
      email: email.toLowerCase().trim(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(now),
    );
  }

  /// Login user
  Future<User> login({required String email, required String password}) async {
    final db = await _databaseService.database;

    // Find user by email
    final users = await db.query(
      AppConstants.usersTable,
      where: 'email = ?',
      whereArgs: [email.toLowerCase()],
    );

    if (users.isEmpty) {
      throw Exception('Email atau password salah');
    }

    final userData = users.first;
    final passwordHash = _hashPassword(password);

    // Verify password
    if (userData['password_hash'] != passwordHash) {
      throw Exception('Email atau password salah');
    }

    // Save auth token
    final userId = userData['id'] as String;
    await _secureStorage.write(AppConstants.authTokenKey, userId);
    await _secureStorage.write(AppConstants.userIdKey, userId);
    await _secureStorage.write(AppConstants.userEmailKey, email.toLowerCase());

    return User.fromJson(userData);
  }

  /// Logout user
  Future<void> logout() async {
    await _secureStorage.delete(AppConstants.authTokenKey);
    await _secureStorage.delete(AppConstants.userIdKey);
    await _secureStorage.delete(AppConstants.userEmailKey);
  }

  /// Get current user
  Future<User?> getCurrentUser() async {
    final userId = await _secureStorage.read(AppConstants.userIdKey);

    if (userId == null) {
      return null;
    }

    final db = await _databaseService.database;
    final users = await db.query(
      AppConstants.usersTable,
      where: 'id = ?',
      whereArgs: [userId],
    );

    if (users.isEmpty) {
      await logout();
      return null;
    }

    return User.fromJson(users.first);
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await _secureStorage.read(AppConstants.authTokenKey);
    return token != null;
  }

  /// Update user profile
  Future<User?> updateUser({
    required String userId,
    required String name,
    required String email,
    String? profilePicturePath,
    bool updateProfilePicture =
        false, // Add flag to explicitly update/delete picture
  }) async {
    try {
      final db = await _databaseService.database;

      // Check if email is already used by another user
      final existingUsers = await db.query(
        AppConstants.usersTable,
        where: 'email = ? AND id != ?',
        whereArgs: [email.toLowerCase(), userId],
      );

      if (existingUsers.isNotEmpty) {
        throw Exception('Email sudah digunakan oleh user lain');
      }

      // Prepare update data
      final Map<String, Object?> updateData = {
        'name': name.trim(),
        'email': email.toLowerCase().trim(),
      };

      // Update profile picture only if explicitly requested
      if (updateProfilePicture) {
        updateData['profile_picture_path'] = profilePicturePath;
      }

      // Update user data
      await db.update(
        AppConstants.usersTable,
        updateData,
        where: 'id = ?',
        whereArgs: [userId],
      );

      // Update secure storage
      await _secureStorage.write(
        AppConstants.userEmailKey,
        email.toLowerCase(),
      );

      // Get updated user
      final users = await db.query(
        AppConstants.usersTable,
        where: 'id = ?',
        whereArgs: [userId],
      );

      if (users.isEmpty) {
        return null;
      }

      return User.fromJson(users.first);
    } catch (e) {
      throw Exception('Gagal memperbarui profile: ${e.toString()}');
    }
  }

  /// Get user ID
  Future<String?> getUserId() async {
    return await _secureStorage.read(AppConstants.userIdKey);
  }
}
