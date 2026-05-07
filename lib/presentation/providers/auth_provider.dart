import 'package:flutter/foundation.dart';
import 'package:artaku/domain/entities/user.dart';
import 'package:artaku/data/repositories/auth_repository.dart';

/// Authentication State
enum AuthState { initial, loading, authenticated, unauthenticated, error }

/// Auth Provider - Manages authentication state
class AuthProvider extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthProvider({required AuthRepository authRepository})
    : _authRepository = authRepository;

  AuthState _state = AuthState.initial;
  User? _currentUser;
  String? _errorMessage;

  // Getters
  AuthState get state => _state;
  User? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _state == AuthState.authenticated;
  bool get isLoading => _state == AuthState.loading;

  /// Check authentication status on app start
  Future<void> checkAuthStatus() async {
    try {
      _state = AuthState.loading;
      notifyListeners();

      final isAuth = await _authRepository.isAuthenticated();

      if (isAuth) {
        _currentUser = await _authRepository.getCurrentUser();
        if (_currentUser != null) {
          _state = AuthState.authenticated;
        } else {
          _state = AuthState.unauthenticated;
        }
      } else {
        _state = AuthState.unauthenticated;
      }
    } catch (e) {
      _state = AuthState.unauthenticated;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  /// Register new user
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _state = AuthState.loading;
      _errorMessage = null;
      notifyListeners();

      _currentUser = await _authRepository.register(
        name: name,
        email: email,
        password: password,
      );

      _state = AuthState.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  /// Login user
  Future<bool> login({required String email, required String password}) async {
    try {
      _state = AuthState.loading;
      _errorMessage = null;
      notifyListeners();

      _currentUser = await _authRepository.login(
        email: email,
        password: password,
      );

      _state = AuthState.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _authRepository.logout();
      _currentUser = null;
      _state = AuthState.unauthenticated;
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Update user profile
  Future<bool> updateProfile({
    required String name,
    required String email,
    String? profilePicturePath,
  }) async {
    try {
      if (_currentUser == null) return false;

      _state = AuthState.loading;
      _errorMessage = null;
      notifyListeners();

      // Update user in repository
      final updatedUser = await _authRepository.updateUser(
        userId: _currentUser!.id,
        name: name,
        email: email,
        profilePicturePath: profilePicturePath,
        updateProfilePicture:
            true, // Always update profile picture state from this method
      );

      if (updatedUser != null) {
        _currentUser = updatedUser;
        _state = AuthState.authenticated;
        notifyListeners();
        return true;
      }

      _state = AuthState.error;
      _errorMessage = 'Gagal memperbarui profile';
      notifyListeners();
      return false;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
